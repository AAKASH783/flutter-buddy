import 'package:flutter/material.dart';

/// A premium Theme Engine for Flutter Buddy.
class BuddyTheme {
  /// Returns a sleek Dark Theme.
  static ThemeData dark({Color? primaryColor}) {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor ?? Colors.blue,
      scaffoldBackgroundColor: const Color(0xFF121212),
      cardTheme: CardTheme(
        color: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      useMaterial3: true,
    );
  }

  /// Returns a clean Light Theme.
  static ThemeData light({Color? primaryColor}) {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor ?? Colors.blue,
      scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      cardTheme: CardTheme(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      useMaterial3: true,
    );
  }
}

/// Extension for quick access to theme-related values.
extension BuddyThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  bool get isDarkMode => theme.brightness == Brightness.dark;
  Color get primaryColor => theme.primaryColor;
  TextTheme get textTheme => theme.textTheme;
}
