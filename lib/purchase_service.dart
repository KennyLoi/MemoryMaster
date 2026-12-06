import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// Service to handle in-app purchases
class PurchaseService {
  static final PurchaseService _instance = PurchaseService._internal();
  factory PurchaseService() => _instance;
  PurchaseService._internal();

  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  bool _isAvailable = false;
  bool _purchasePending = false;
  String? _queryProductError;
  Timer? _purchaseTimeoutTimer;
  final Set<String> _processedPurchaseIds =
      {}; // Track processed purchases to prevent duplicates

  // Product IDs - must match App Store Connect (iOS) and Google Play Console (Android)
  static const Set<String> _productIds = {
    'coins_100',
    'coins_500',
    'coins_1000',
    'coins_5000',
  };

  // Map of product ID to coin amount
  static const Map<String, int> _productCoins = {
    'coins_100': 100,
    'coins_500': 500,
    'coins_1000': 1000,
    'coins_5000': 5000,
  };

  List<ProductDetails> _products = [];
  Function(int coins, String productId)? onPurchaseSuccess;
  Function(String error)? onPurchaseError;

  // Notifier for purchase pending state changes
  final ValueNotifier<bool> purchasePendingNotifier = ValueNotifier<bool>(
    false,
  );

  /// Initialize the purchase service
  Future<void> initialize() async {
    debugPrint('PurchaseService: Initializing...');
    _isAvailable = await _inAppPurchase.isAvailable();
    debugPrint('PurchaseService: isAvailable = $_isAvailable');

    if (!_isAvailable) {
      debugPrint(
        'PurchaseService: In-app purchases not available. Possible causes:',
      );
      debugPrint('  - Running on simulator without StoreKit configuration');
      debugPrint(
        '  - App ID not configured for In-App Purchase in App Store Connect',
      );
      debugPrint('  - Paid Apps Agreement not signed in App Store Connect');
      debugPrint('  - Device restrictions or parental controls enabled');
      return;
    }

    // Listen to purchase updates
    _subscription = _inAppPurchase.purchaseStream.listen(
      _onPurchaseUpdate,
      onDone: () => _subscription.cancel(),
      onError: (error) =>
          debugPrint('PurchaseService: Purchase stream error: $error'),
    );

    // Load products
    await loadProducts();
  }

  /// Load available products from store
  Future<void> loadProducts() async {
    debugPrint('PurchaseService: Loading products...');
    debugPrint('PurchaseService: Requesting product IDs: $_productIds');

    if (!_isAvailable) {
      _queryProductError = 'In-app purchases not available';
      debugPrint('PurchaseService: Cannot load products - IAP not available');
      return;
    }

    try {
      final ProductDetailsResponse response = await _inAppPurchase
          .queryProductDetails(_productIds);

      if (response.error != null) {
        _queryProductError = response.error!.message;
        debugPrint(
          'PurchaseService: Error loading products: ${response.error!.message}',
        );
        debugPrint('PurchaseService: Error details: ${response.error}');
        return;
      }

      if (response.notFoundIDs.isNotEmpty) {
        debugPrint(
          'PurchaseService: Products NOT found in store: ${response.notFoundIDs}',
        );
        debugPrint(
          'PurchaseService: Make sure these product IDs exist in App Store Connect / Google Play Console',
        );
      }

      if (response.productDetails.isEmpty) {
        _queryProductError = 'No products found';
        debugPrint('PurchaseService: No products found.');
        debugPrint('PurchaseService: Checklist:');
        debugPrint(
          '  - Product IDs in code match exactly with App Store Connect / Google Play Console',
        );
        debugPrint(
          '  - Products are in "Ready to Submit" or "Approved" status',
        );
        debugPrint('  - Pricing is set for all products');
        debugPrint('  - Paid Apps Agreement is signed');
        debugPrint('  - For iOS: Using sandbox account or TestFlight build');
        return;
      }

      _products = response.productDetails;
      _queryProductError = null;
      debugPrint(
        'PurchaseService: Successfully loaded ${_products.length} products:',
      );
      for (final product in _products) {
        debugPrint('  - ${product.id}: ${product.title} @ ${product.price}');
      }
    } catch (e) {
      _queryProductError = 'Failed to load products: $e';
      debugPrint('PurchaseService: Exception querying products: $e');
    }
  }

  /// Get product details by ID
  ProductDetails? getProduct(String productId) {
    try {
      return _products.firstWhere((product) => product.id == productId);
    } catch (e) {
      debugPrint('Product not found: $productId');
      return null;
    }
  }

  /// Get all available products
  List<ProductDetails> get products => _products;

  /// Get coin amount for a product
  int getCoinsForProduct(String productId) {
    return _productCoins[productId] ?? 0;
  }

  /// Product IDs offered in the store. Public so tests can lock the catalog.
  static Set<String> get productIds => Set<String>.unmodifiable(_productIds);

  /// Coin amounts for each product ID. Public so tests can lock the catalog.
  static Map<String, int> get productCoins =>
      Map<String, int>.unmodifiable(_productCoins);

  /// Whether a Play Billing / store error should stay silent in the UI.
  ///
  /// Play Billing Library 9 reports `BillingResponse.billingUnavailable`
  /// (instead of `BillingResponse.error`) when the Play Store app is blocked.
  /// Network errors and user cancellations were already swallowed.
  static bool shouldSuppressPurchaseError({
    String? errorCode,
    String errorMessage = '',
  }) {
    final code = (errorCode ?? '').toLowerCase();
    final message = errorMessage.toLowerCase();
    return code == '1' ||
        code == 'user_canceled' ||
        code.contains('usercanceled') ||
        code.contains('billingunavailable') ||
        code.contains('networkerror') ||
        message.contains('cancel') ||
        message.contains('cancelled') ||
        message.contains('user') ||
        message.contains('networkerror') ||
        message.contains('billingresponse.networkerror') ||
        message.contains('network error') ||
        message.contains('billingunavailable') ||
        message.contains('billingresponse.billingunavailable');
  }

  /// Purchase a product
  Future<bool> buyProduct(String productId) async {
    if (!_isAvailable) {
      onPurchaseError?.call('In-app purchases not available');
      return false;
    }

    if (_purchasePending) {
      onPurchaseError?.call('Purchase already in progress');
      return false;
    }

    final ProductDetails? productDetails = getProduct(productId);
    if (productDetails == null) {
      onPurchaseError?.call('Product not found: $productId');
      return false;
    }

    _purchasePending = true;
    purchasePendingNotifier.value = true;

    // Set a shorter timeout to reset purchasePending if no update comes within 5 seconds
    // This handles cases where user cancels or navigates away without proper error callback
    _purchaseTimeoutTimer?.cancel();
    _purchaseTimeoutTimer = Timer(const Duration(seconds: 5), () {
      if (_purchasePending) {
        debugPrint(
          'Purchase timeout: Resetting purchasePending flag (no response after 5s)',
        );
        _purchasePending = false;
        purchasePendingNotifier.value = false;
        // Don't show error message for timeout as it might be a silent cancellation
        // The user can try again
      }
    });

    try {
      final PurchaseParam purchaseParam = PurchaseParam(
        productDetails: productDetails,
      );

      // Use buyConsumable for coins (can be purchased multiple times)
      final bool success = await _inAppPurchase.buyConsumable(
        purchaseParam: purchaseParam,
      );

      if (!success) {
        // Purchase dialog failed to open or was immediately cancelled
        _purchaseTimeoutTimer?.cancel();
        _purchasePending = false;
        purchasePendingNotifier.value = false;
        debugPrint('Purchase initiation failed or cancelled immediately');
        // Don't show error for immediate cancellation - user can try again
        return false;
      }

      // Purchase dialog opened successfully
      // The purchase stream will handle the result (success, error, or cancellation)
      return true;
    } catch (e) {
      _purchaseTimeoutTimer?.cancel();
      _purchasePending = false;
      purchasePendingNotifier.value = false;
      onPurchaseError?.call('Purchase error: $e');
      return false;
    }
  }

  /// Handle purchase updates
  void _onPurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        debugPrint('Purchase pending: ${purchaseDetails.productID}');
        // Show loading indicator
      } else {
        // Cancel timeout timer since we received an update
        _purchaseTimeoutTimer?.cancel();

        // Create unique identifier for this purchase
        final String purchaseId =
            purchaseDetails.purchaseID ??
            '${purchaseDetails.productID}_${purchaseDetails.transactionDate}';

        if (purchaseDetails.status == PurchaseStatus.error) {
          // Always reset purchase pending flag for errors (including cancellations)
          _purchasePending = false;
          purchasePendingNotifier.value = false;

          final errorCode = purchaseDetails.error?.code;
          final errorMessage =
              purchaseDetails.error?.message ?? 'Purchase failed';

          if (shouldSuppressPurchaseError(
            errorCode: errorCode,
            errorMessage: errorMessage,
          )) {
            debugPrint(
              'Purchase cancelled or unavailable - resetting purchase pending flag',
            );
            // Reset the flag and don't show error for user cancellation,
            // network loss, or Play Billing unavailable (e.g. blocked Play Store).
            _handlePurchaseError(purchaseDetails);
          } else {
            // Only call error callback if not already processed
            if (!_processedPurchaseIds.contains('error_$purchaseId')) {
              _processedPurchaseIds.add('error_$purchaseId');
              onPurchaseError?.call(errorMessage);
            }
            _handlePurchaseError(purchaseDetails);
          }
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          _handlePurchaseSuccess(purchaseDetails);
        } else {
          // Handle any other status (shouldn't happen, but reset flag just in case)
          debugPrint(
            'Unexpected purchase status: ${purchaseDetails.status} - resetting flag',
          );
          _purchasePending = false;
          purchasePendingNotifier.value = false;
        }

        if (purchaseDetails.pendingCompletePurchase) {
          _inAppPurchase.completePurchase(purchaseDetails);
        }
      }
    }
  }

  /// Handle successful purchase
  void _handlePurchaseSuccess(PurchaseDetails purchaseDetails) {
    // Use purchase ID as unique identifier to prevent duplicate processing
    final String purchaseId =
        purchaseDetails.purchaseID ??
        '${purchaseDetails.productID}_${purchaseDetails.transactionDate}';

    // Check if this purchase has already been processed
    if (_processedPurchaseIds.contains(purchaseId)) {
      debugPrint('Purchase already processed, ignoring duplicate: $purchaseId');
      // Still complete the purchase if needed
      if (purchaseDetails.pendingCompletePurchase) {
        _inAppPurchase.completePurchase(purchaseDetails);
      }
      return;
    }

    // Mark as processed
    _processedPurchaseIds.add(purchaseId);

    _purchaseTimeoutTimer?.cancel();
    _purchasePending = false;
    purchasePendingNotifier.value = false;
    final String productId = purchaseDetails.productID;
    final int coins = getCoinsForProduct(productId);

    debugPrint(
      'Purchase successful: $productId, coins: $coins, purchaseId: $purchaseId',
    );

    // Complete the purchase
    if (purchaseDetails.pendingCompletePurchase) {
      _inAppPurchase.completePurchase(purchaseDetails);
    }

    // Notify success only once
    onPurchaseSuccess?.call(coins, productId);
  }

  /// Handle purchase error
  void _handlePurchaseError(PurchaseDetails purchaseDetails) {
    debugPrint('Purchase error: ${purchaseDetails.error?.message}');

    if (purchaseDetails.pendingCompletePurchase) {
      _inAppPurchase.completePurchase(purchaseDetails);
    }
  }

  /// Restore previous purchases (for iOS)
  Future<void> restorePurchases() async {
    if (!_isAvailable) {
      onPurchaseError?.call('In-app purchases not available');
      return;
    }

    try {
      await _inAppPurchase.restorePurchases();
    } catch (e) {
      onPurchaseError?.call('Failed to restore purchases: $e');
    }
  }

  /// Dispose resources
  void dispose() {
    _purchaseTimeoutTimer?.cancel();
    _subscription.cancel();
  }

  /// Reset purchase pending flag (useful for recovery)
  void resetPurchasePending() {
    _purchaseTimeoutTimer?.cancel();
    _purchasePending = false;
    purchasePendingNotifier.value = false;
  }

  /// Check if purchases are available
  bool get isAvailable => _isAvailable;

  /// Check if purchase is pending
  bool get purchasePending => _purchasePending;

  /// Get query error
  String? get queryError => _queryProductError;
}
