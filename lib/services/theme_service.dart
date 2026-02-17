import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service for managing application theme mode.
///
/// Persists theme preference to SharedPreferences and provides
/// theme mode management functionality.
class ThemeService {
  /// Private constructor to prevent instantiation
  ThemeService._();

  static const String _themeModeKey = 'theme_mode';
  static SharedPreferences? _prefsInstance;
  static Future<SharedPreferences>? _initializationFuture;

  /// Gets or initializes the SharedPreferences instance.
  static Future<SharedPreferences> _getPrefs() async {
    if (_prefsInstance != null) {
      return _prefsInstance!;
    }

    _initializationFuture ??= SharedPreferences.getInstance();
    _prefsInstance = await _initializationFuture;
    return _prefsInstance!;
  }

  /// Gets the saved theme mode from SharedPreferences.
  ///
  /// Returns the saved theme mode or [ThemeMode.system] as default.
  static Future<ThemeMode> getSavedThemeMode() async {
    try {
      final prefs = await _getPrefs();
      final themeModeString = prefs.getString(_themeModeKey);

      if (themeModeString == null) {
        return ThemeMode.system;
      }

      return ThemeMode.values.firstWhere(
        (mode) => mode.toString() == themeModeString,
        orElse: () => ThemeMode.system,
      );
    } catch (e) {
      return ThemeMode.system;
    }
  }

  /// Saves the theme mode to SharedPreferences.
  static Future<void> setThemeMode(ThemeMode themeMode) async {
    try {
      final prefs = await _getPrefs();
      await prefs.setString(_themeModeKey, themeMode.toString());
    } catch (e) {
      throw Exception('Failed to save theme mode: $e');
    }
  }

  /// Toggles between light and dark theme.
  ///
  /// If current mode is [ThemeMode.light], switches to [ThemeMode.dark].
  /// If current mode is [ThemeMode.dark], switches to [ThemeMode.light].
  /// If current mode is [ThemeMode.system], switches to [ThemeMode.light].
  static ThemeMode toggleTheme(ThemeMode currentMode) {
    return currentMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}
