import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleService {
  static const String _languagePreferenceKey = 'app_language';
  
  /// Maps device locale to app language code
  /// Returns: 'en', 'zh_CN', or 'zh_TW'
  static String mapLocaleToAppLanguage(ui.Locale locale) {
    final languageCode = locale.languageCode.toLowerCase();
    final countryCode = locale.countryCode?.toUpperCase();
    
    // Handle Chinese variants
    if (languageCode == 'zh') {
      // Check script code first (for zh_Hans, zh_Hant)
      if (locale.scriptCode != null) {
        final script = locale.scriptCode!.toLowerCase();
        if (script == 'hans') {
          return 'zh_CN';
        } else if (script == 'hant') {
          return 'zh_TW';
        }
      }
      
      // Check country code
      if (countryCode == 'CN') {
        return 'zh_CN';
      } else if (countryCode == 'TW' || countryCode == 'HK' || countryCode == 'MO') {
        return 'zh_TW';
      }
      
      // Default Chinese to Simplified if no other indicator
      return 'zh_CN';
    }
    
    // Default to English for all other languages
    return 'en';
  }
  
  /// Gets the device's system locale
  static ui.Locale getDeviceLocale() {
    return ui.PlatformDispatcher.instance.locale;
  }
  
  /// Detects language from device locale and maps to app language
  static String detectAppLanguage() {
    final deviceLocale = getDeviceLocale();
    final appLanguage = mapLocaleToAppLanguage(deviceLocale);
    debugPrint('Device locale: ${deviceLocale.toString()}, mapped to: $appLanguage');
    return appLanguage;
  }
  
  /// Gets saved language preference from SharedPreferences
  /// Returns null if no preference is saved
  static Future<String?> getSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_languagePreferenceKey);
    } catch (e) {
      debugPrint('Error loading saved language: $e');
      return null;
    }
  }
  
  /// Saves language preference to SharedPreferences
  static Future<void> saveLanguage(String languageCode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languagePreferenceKey, languageCode);
      debugPrint('Saved language preference: $languageCode');
    } catch (e) {
      debugPrint('Error saving language preference: $e');
    }
  }
  
  /// Gets the initial language to use:
  /// 1. Returns saved preference if exists
  /// 2. Otherwise detects from device locale and saves it
  static Future<String> getInitialLanguage() async {
    // Try to load saved preference
    final savedLanguage = await getSavedLanguage();
    
    if (savedLanguage != null && 
        (savedLanguage == 'en' || savedLanguage == 'zh_CN' || savedLanguage == 'zh_TW')) {
      debugPrint('Using saved language preference: $savedLanguage');
      return savedLanguage;
    }
    
    // No saved preference, detect from device locale
    final detectedLanguage = detectAppLanguage();
    await saveLanguage(detectedLanguage);
    debugPrint('Detected and saved language: $detectedLanguage');
    return detectedLanguage;
  }
}

