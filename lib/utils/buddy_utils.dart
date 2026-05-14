import 'package:flutter/material.dart';
import 'dart:async';

/// A toolkit of daily utilities for Flutter Buddy.
class BuddyUtils {
  /// Formats a double value as Indian Currency (INR).
  static String formatIndianCurrency(double amount) {
    // Basic implementation without intl package
    String value = amount.toStringAsFixed(2);
    var parts = value.split('.');
    String whole = parts[0];
    String decimal = parts.length > 1 ? parts[1] : '00';
    
    if (whole.length <= 3) return '₹$whole.$decimal';
    
    String lastThree = whole.substring(whole.length - 3);
    String other = whole.substring(0, whole.length - 3);
    String result = '';
    
    int count = 0;
    for (int i = other.length - 1; i >= 0; i--) {
      result = other[i] + result;
      count++;
      if (count == 2 && i != 0) {
        result = ',' + result;
        count = 0;
      }
    }
    return '₹$result,$lastThree.$decimal';
  }

  /// Simple time ago logic.
  static String timeAgo(DateTime date) {
    final duration = DateTime.now().difference(date);
    if (duration.inDays > 365) return '${(duration.inDays / 365).floor()}y ago';
    if (duration.inDays > 30) return '${(duration.inDays / 30).floor()}mo ago';
    if (duration.inDays > 0) return '${duration.inDays}d ago';
    if (duration.inHours > 0) return '${duration.inHours}h ago';
    if (duration.inMinutes > 0) return '${duration.inMinutes}m ago';
    return 'just now';
  }
}

/// Helper for debouncing actions.
class BuddyDebouncer {
  final int milliseconds;
  Timer? _timer;

  BuddyDebouncer({this.milliseconds = 500});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void dispose() => _timer?.cancel();
}

/// Extension methods for String.
extension BuddyStringExtension on String {
  /// Capitalizes the first letter.
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Checks if the string is numeric.
  bool get isNumeric => double.tryParse(this) != null;

  /// Returns true if it's a valid hex color string.
  bool get isHexColor => RegExp(r'^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$').hasMatch(this);
}

/// Extension methods for Color.
extension BuddyColorExtension on String {
  /// Converts a hex string to a Color object.
  Color toColor() {
    var hex = replaceAll('#', '');
    if (hex.length == 6) hex = 'FF' + hex;
    return Color(int.parse(hex, radix: 16));
  }
}
