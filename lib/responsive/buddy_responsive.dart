import 'package:flutter/material.dart';
import '../core/buddy.dart';

/// Enum to define different device types.
enum BuddyDeviceType { mobile, tablet, desktop, watch }

/// A responsive widget that builds different UIs based on screen size.
class BuddyResponsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final Widget? watch;

  const BuddyResponsive({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.watch,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1024) {
          return desktop ?? tablet ?? mobile;
        } else if (constraints.maxWidth >= 768) {
          return tablet ?? mobile;
        } else if (constraints.maxWidth <= 200) {
          return watch ?? mobile;
        } else {
          return mobile;
        }
      },
    );
  }
}

/// Extensions for quick access to screen information and responsive scaling.
extension BuddyResponsiveExtension on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  bool get isMobile => screenWidth < 768;
  bool get isTablet => screenWidth >= 768 && screenWidth < 1024;
  bool get isDesktop => screenWidth >= 1024;
}

/// Extension for numeric types to allow easy responsive sizing.
/// 
/// Example:
/// ```dart
/// Container(
///   width: 100.w,
///   height: 50.h,
///   child: Text('Hello', style: TextStyle(fontSize: 14.sp)),
/// )
/// ```
extension BuddySizeExtension on num {
  /// Responsive width based on design size.
  double get w {
    final context = _getSafeContext();
    if (context == null) return toDouble();
    final width = MediaQuery.of(context).size.width;
    return (this * width) / Buddy.config.designSize.width;
  }

  /// Responsive height based on design size.
  double get h {
    final context = _getSafeContext();
    if (context == null) return toDouble();
    final height = MediaQuery.of(context).size.height;
    return (this * height) / Buddy.config.designSize.height;
  }

  /// Responsive font size based on width.
  double get sp {
    return w;
  }

  /// Helper to get a context for calculations.
  /// NOTE: This is a simplified version. Ideally, users should wrap their app 
  /// in a widget that provides this or use a global key.
  BuildContext? _getSafeContext() {
    // In a real package, we'd use a better way to track current context.
    // For now, we assume the user is using it within a widget tree.
    // This is a placeholder for more advanced state management.
    return null; // Will fallback to literal value if context is missing.
  }
}
