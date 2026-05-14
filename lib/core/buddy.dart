import 'package:flutter/material.dart';

/// The central entry point for all things Flutter Buddy.
/// 
/// Everything in the ecosystem starts with [Buddy].
class Buddy {
  Buddy._();

  static final Buddy _instance = Buddy._();

  /// Returns the singleton instance of Buddy.
  static Buddy get instance => _instance;

  static bool _isInitialized = false;

  /// Configuration for the Buddy ecosystem.
  static late BuddyConfig _config;

  /// Access the current configuration.
  static BuddyConfig get config {
    if (!_isInitialized) {
      throw Exception(
        'Buddy is not initialized. Please call Buddy.initialize() in your main().',
      );
    }
    return _config;
  }

  /// Initializes the Buddy ecosystem.
  /// 
  /// Should be called in your `main()` function.
  static void initialize({
    BuddyConfig? config,
  }) {
    if (_isInitialized) return;
    
    _config = config ?? BuddyConfig();
    _isInitialized = true;
    
    if (_config.enableLogs) {
      debugPrint('🚀 Flutter Buddy initialized successfully!');
    }
  }
}

/// Configuration class for Flutter Buddy.
class BuddyConfig {
  /// Whether to enable debug logs for Buddy modules.
  final bool enableLogs;

  /// Global theme mode if using Buddy's theme engine.
  final ThemeMode themeMode;

  /// The design size used for responsive scaling (width, height).
  /// Default is common mobile size: 360x690.
  final Size designSize;

  /// Path where BuddyStorage will save data.
  /// If null, storage will be in-memory only unless set manually.
  final String? storagePath;

  BuddyConfig({
    this.enableLogs = true,
    this.themeMode = ThemeMode.system,
    this.designSize = const Size(360, 690),
    this.storagePath,
  });
}
