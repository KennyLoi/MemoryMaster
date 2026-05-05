import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Service to handle user consent for GDPR/CCPA compliance and Families Policy Requirements
/// Note: UMP SDK consent form is configured in AdMob Console
/// This service handles ad request personalization based on consent and configures
/// ads for Families Self-Certified Ads SDKs compliance
class ConsentService {
  static final ConsentService _instance = ConsentService._internal();
  factory ConsentService() => _instance;
  ConsentService._internal();

  bool _isInitialized = false;

  /// Initialize consent service and configure RequestConfiguration for Families Policy
  /// UMP SDK will automatically show consent form if required
  /// The form is configured in AdMob Console under Privacy & messaging
  Future<void> requestConsent() async {
    if (_isInitialized) {
      return;
    }

    try {
      _isInitialized = true;

      // Configure RequestConfiguration for Families Self-Certified Ads SDKs
      // This ensures compliance with Google Play Families Policy Requirements:
      // 1. Set max ad content rating to G (General Audiences)
      // 2. Tag for child-directed treatment
      // 3. This ensures only appropriate ads are shown to children
      final requestConfiguration = RequestConfiguration(
        maxAdContentRating: MaxAdContentRating.g,
        tagForChildDirectedTreatment: TagForChildDirectedTreatment.yes,
        tagForUnderAgeOfConsent: TagForUnderAgeOfConsent.yes,
      );

      MobileAds.instance.updateRequestConfiguration(requestConfiguration);

      // UMP SDK consent form is automatically shown by Google Mobile Ads SDK
      // when configured in AdMob Console. The form will appear before ads are shown.
      //
      // To configure:
      // 1. Go to AdMob Console → Apps → Your App → Privacy & messaging
      // 2. Create a privacy message
      // 3. The UMP SDK will automatically show it when needed

      debugPrint(
        'Consent service initialized with Families Policy configuration.',
      );
      debugPrint(
        'RequestConfiguration: MaxAdContentRating=G, ChildDirected=Yes, UnderAgeOfConsent=Yes',
      );
    } catch (e) {
      debugPrint('Error initializing consent service: $e');
      // Continue app execution even if consent initialization fails
    }
  }

  /// Get ad request with appropriate consent settings
  /// RequestConfiguration is already set globally, so this returns a standard AdRequest
  AdRequest getAdRequest() {
    // RequestConfiguration is set globally in requestConsent()
    // This ensures all ads comply with Families Policy Requirements
    return const AdRequest();
  }
}
