import 'package:flutter/foundation.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:package_info_plus/package_info_plus.dart';

class VersionCheckService {
  // Replace with your actual Play Store package name
  static const String _packageName = 'io.kenny.memorymaster';
  static FirebaseRemoteConfig? _remoteConfig;

  /// Initializes Firebase Remote Config
  static Future<void> _initializeRemoteConfig() async {
    if (_remoteConfig != null) return;

    try {
      _remoteConfig = FirebaseRemoteConfig.instance;
      await _remoteConfig!.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: const Duration(
            minutes: 5,
          ), // Check more frequently for updates
        ),
      );

      // Set default values - use a very low version so updates are required if Remote Config is not set up
      await _remoteConfig!.setDefaults({
        'minimum_required_version':
            '0.0.0', // Default to allow all versions if not configured
        'latest_available_version':
            '0.0.0', // Latest available version for optional updates
      });

      // Fetch and activate with timeout to prevent hanging
      try {
        final activated = await _remoteConfig!
            .fetchAndActivate()
            .timeout(
              const Duration(seconds: 8),
              onTimeout: () {
                debugPrint('Remote Config fetch timed out - using defaults');
                return false; // Return false to indicate fetch didn't activate
              },
            );
        debugPrint('Firebase Remote Config initialized. Activated: $activated');
      } catch (fetchError) {
        debugPrint('Remote Config fetch error (using defaults): $fetchError');
        // Continue with defaults if fetch fails
      }
    } catch (e) {
      debugPrint('Error initializing Remote Config: $e');
      // Create a default instance even if fetch fails
      try {
        _remoteConfig = FirebaseRemoteConfig.instance;
        await _remoteConfig!.setDefaults({'minimum_required_version': '0.0.0'});
      } catch (e2) {
        debugPrint('Failed to set Remote Config defaults: $e2');
      }
    }
  }

  /// Checks if a new version is available using Firebase Remote Config
  /// Returns true if update is required, false otherwise
  static Future<bool> isUpdateRequired() async {
    try {
      await _initializeRemoteConfig();

      final currentVersion = await _getCurrentVersion();
      debugPrint('Current app version: $currentVersion');

      // Get minimum required version from Firebase Remote Config
      final minimumVersion = _remoteConfig!
          .getString('minimum_required_version')
          .trim();
      debugPrint(
        'Minimum required version from Remote Config: "$minimumVersion"',
      );

      // If minimum version is empty, "0.0.0", or invalid, allow app to continue
      // This means Remote Config is not configured yet
      if (minimumVersion.isEmpty ||
          minimumVersion == '0.0.0' ||
          !RegExp(r'^\d+\.\d+').hasMatch(minimumVersion)) {
        debugPrint(
          'No valid minimum version set in Remote Config - allowing app to continue',
        );
        return false;
      }

      final comparison = _compareVersions(currentVersion, minimumVersion);
      debugPrint(
        'Version comparison: $currentVersion vs $minimumVersion = $comparison',
      );

      final updateRequired = comparison < 0;
      debugPrint('Update required: $updateRequired');

      return updateRequired;
    } catch (e, stackTrace) {
      debugPrint('Version check error: $e');
      debugPrint('Stack trace: $stackTrace');
      // On error, allow app to continue (fail gracefully)
      return false;
    }
  }

  /// Gets the current app version
  static Future<String> _getCurrentVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    // Return version without build number for comparison (e.g., "1.0.3" from "1.0.3+8")
    return packageInfo.version.split('+').first;
  }

  /// Compares two version strings (e.g., "1.0.3" vs "1.0.4")
  /// Returns: -1 if version1 < version2, 0 if equal, 1 if version1 > version2
  static int _compareVersions(String version1, String version2) {
    // Remove any build number suffix if present
    final v1Clean = version1.split('+').first.trim();
    final v2Clean = version2.split('+').first.trim();

    final v1Parts = v1Clean
        .split('.')
        .map((e) => int.tryParse(e.trim()) ?? 0)
        .toList();
    final v2Parts = v2Clean
        .split('.')
        .map((e) => int.tryParse(e.trim()) ?? 0)
        .toList();

    // Pad shorter version with zeros
    final maxLength = v1Parts.length > v2Parts.length
        ? v1Parts.length
        : v2Parts.length;
    while (v1Parts.length < maxLength) {
      v1Parts.add(0);
    }
    while (v2Parts.length < maxLength) {
      v2Parts.add(0);
    }

    for (int i = 0; i < maxLength; i++) {
      if (v1Parts[i] < v2Parts[i]) return -1;
      if (v1Parts[i] > v2Parts[i]) return 1;
    }

    return 0;
  }

  /// Gets the Play Store URL for the app
  static String getPlayStoreUrl() {
    return 'https://play.google.com/store/apps/details?id=$_packageName';
  }

  /// Checks if a new optional update is available
  /// Returns UpdateInfo with update availability and version info
  static Future<UpdateInfo> checkForOptionalUpdate() async {
    try {
      await _initializeRemoteConfig();

      final currentVersion = await _getCurrentVersion();
      debugPrint('Current app version: $currentVersion');

      // Get latest available version from Firebase Remote Config
      final latestVersion = _remoteConfig!
          .getString('latest_available_version')
          .trim();
      debugPrint(
        'Latest available version from Remote Config: "$latestVersion"',
      );

      // If latest version is empty, "0.0.0", or invalid, no update available
      if (latestVersion.isEmpty ||
          latestVersion == '0.0.0' ||
          !RegExp(r'^\d+\.\d+').hasMatch(latestVersion)) {
        debugPrint('No valid latest version set in Remote Config');
        return UpdateInfo(
          updateAvailable: false,
          currentVersion: currentVersion,
          latestVersion: currentVersion,
        );
      }

      final comparison = _compareVersions(currentVersion, latestVersion);
      debugPrint(
        'Version comparison: $currentVersion vs $latestVersion = $comparison',
      );

      final updateAvailable = comparison < 0;
      debugPrint('Optional update available: $updateAvailable');

      return UpdateInfo(
        updateAvailable: updateAvailable,
        currentVersion: currentVersion,
        latestVersion: latestVersion,
      );
    } catch (e, stackTrace) {
      debugPrint('Optional update check error: $e');
      debugPrint('Stack trace: $stackTrace');
      // On error, return no update available
      try {
        final currentVersion = await _getCurrentVersion();
        return UpdateInfo(
          updateAvailable: false,
          currentVersion: currentVersion,
          latestVersion: currentVersion,
        );
      } catch (e2) {
        return UpdateInfo(
          updateAvailable: false,
          currentVersion: '0.0.0',
          latestVersion: '0.0.0',
        );
      }
    }
  }

  /// Gets the current app version
  static Future<String> getCurrentVersion() async {
    return await _getCurrentVersion();
  }

  /// Force refresh Remote Config (useful for testing)
  static Future<void> refreshRemoteConfig() async {
    try {
      await _initializeRemoteConfig();
      await _remoteConfig!.fetchAndActivate();
      debugPrint('Remote Config refreshed');
    } catch (e) {
      debugPrint('Error refreshing Remote Config: $e');
    }
  }
}

/// Information about app updates
class UpdateInfo {
  final bool updateAvailable;
  final String currentVersion;
  final String latestVersion;

  UpdateInfo({
    required this.updateAvailable,
    required this.currentVersion,
    required this.latestVersion,
  });

  @override
  String toString() {
    return 'UpdateInfo(updateAvailable: $updateAvailable, currentVersion: $currentVersion, latestVersion: $latestVersion)';
  }
}
