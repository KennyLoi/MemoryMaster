import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:memory_master/purchase_service.dart';

void main() {
  group('IAP product catalog', () {
    test('every product ID has a coin amount', () {
      expect(PurchaseService.productIds, isNotEmpty);
      expect(
        PurchaseService.productIds,
        equals(PurchaseService.productCoins.keys.toSet()),
      );
    });

    test('known coin packs map to the expected amounts', () {
      expect(PurchaseService.productCoins['coins_100'], 100);
      expect(PurchaseService.productCoins['coins_500'], 500);
      expect(PurchaseService.productCoins['coins_1000'], 1000);
      expect(PurchaseService.productCoins['coins_5000'], 5000);
    });

    test('unknown product IDs grant no coins', () {
      expect(PurchaseService.productCoins['not_a_product'], isNull);
    });
  });

  group('Play Billing error handling', () {
    test('user cancellation stays silent', () {
      expect(
        PurchaseService.shouldSuppressPurchaseError(
          errorCode: '1',
          errorMessage: 'Purchase failed',
        ),
        isTrue,
      );
      expect(
        PurchaseService.shouldSuppressPurchaseError(
          errorCode: 'USER_CANCELED',
          errorMessage: 'User canceled',
        ),
        isTrue,
      );
    });

    test('network errors stay silent', () {
      expect(
        PurchaseService.shouldSuppressPurchaseError(
          errorMessage: 'BillingResponse.networkError',
        ),
        isTrue,
      );
    });

    test('Play Billing 9 billingUnavailable stays silent', () {
      expect(
        PurchaseService.shouldSuppressPurchaseError(
          errorCode: 'BillingResponse.billingUnavailable',
          errorMessage: 'Play Store is blocked',
        ),
        isTrue,
      );
      expect(
        PurchaseService.shouldSuppressPurchaseError(
          errorMessage: 'BillingResponse.billingUnavailable',
        ),
        isTrue,
      );
    });

    test('genuine purchase failures still surface', () {
      expect(
        PurchaseService.shouldSuppressPurchaseError(
          errorCode: '6',
          errorMessage: 'Item already owned',
        ),
        isFalse,
      );
    });
  });

  group('Play Billing Library pin', () {
    test('pubspec.lock resolves in_app_purchase_android 0.5.5+', () {
      final lock = File('pubspec.lock').readAsStringSync();
      final match = RegExp(
        r'^  in_app_purchase_android:\n(?:.*\n)*?    version: "([^"]+)"',
        multiLine: true,
      ).firstMatch(lock);
      expect(
        match,
        isNotNull,
        reason: 'in_app_purchase_android must be in pubspec.lock',
      );

      final version = match!.group(1)!;
      expect(
        _isAtLeast(version, '0.5.5'),
        isTrue,
        reason:
            'in_app_purchase_android $version does not ship Play Billing Library 9.1.0',
      );
    });
  });
}

bool _isAtLeast(String version, String minimum) {
  List<int> parse(String value) {
    final core = value.split('+').first.split('-').first;
    return core.split('.').map(int.parse).toList();
  }

  final actual = parse(version);
  final required = parse(minimum);
  final length = actual.length > required.length ? actual.length : required.length;
  for (var i = 0; i < length; i++) {
    final a = i < actual.length ? actual[i] : 0;
    final b = i < required.length ? required[i] : 0;
    if (a > b) return true;
    if (a < b) return false;
  }
  return true;
}
