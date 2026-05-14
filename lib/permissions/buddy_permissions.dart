import 'package:flutter/services.dart';

/// Unified Permission system for Flutter Buddy.
/// 
/// Note: Requires native platform implementation.
class BuddyPermission {
  static const MethodChannel _channel = MethodChannel('flutter_buddy/permissions');

  /// Types of permissions supported.
  static const String camera = 'camera';
  static const String location = 'location';
  static const String storage = 'storage';
  static const String notifications = 'notifications';

  /// Requests a specific permission.
  /// 
  /// Returns [true] if granted, [false] otherwise.
  static Future<bool> request(String permission) async {
    try {
      final bool granted = await _channel.invokeMethod('requestPermission', {'permission': permission});
      return granted;
    } catch (e) {
      return false;
    }
  }

  /// Checks the current status of a permission.
  static Future<bool> isGranted(String permission) async {
    try {
      final bool granted = await _channel.invokeMethod('checkPermission', {'permission': permission});
      return granted;
    } catch (e) {
      return false;
    }
  }
}
