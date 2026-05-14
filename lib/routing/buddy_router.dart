import 'package:flutter/material.dart';

/// A simple, one-line navigation system for Flutter Buddy.
class BuddyRouter {
  /// Navigates to a new page.
  static Future<T?> to<T>(BuildContext context, Widget page) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  /// Replaces the current page with a new one.
  static Future<T?> replace<T, TO>(BuildContext context, Widget page) {
    return Navigator.pushReplacement<T, TO>(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  /// Goes back to the previous page.
  static void back(BuildContext context, [dynamic result]) {
    Navigator.pop(context, result);
  }

  /// Removes all previous routes and navigates to a new page.
  static Future<T?> offAll<T>(BuildContext context, Widget page) {
    return Navigator.pushAndRemoveUntil<T>(
      context,
      MaterialPageRoute(builder: (context) => page),
      (route) => false,
    );
  }
}
