import 'package:flutter/material.dart';

/// A premium Toast system for Flutter Buddy using Overlays.
/// 
/// No external dependencies required.
class BuddyToast {
  static OverlayEntry? _overlayEntry;
  static bool _isVisible = false;

  /// Shows a success toast.
  static void success(BuildContext context, {required String message, Duration? duration}) {
    _show(context, message, Colors.green, Icons.check_circle, duration);
  }

  /// Shows an error toast.
  static void error(BuildContext context, {required String message, Duration? duration}) {
    _show(context, message, Colors.red, Icons.error, duration);
  }

  /// Shows an info toast.
  static void info(BuildContext context, {required String message, Duration? duration}) {
    _show(context, message, Colors.blue, Icons.info, duration);
  }

  static void _show(
    BuildContext context, 
    String message, 
    Color color, 
    IconData icon,
    Duration? duration,
  ) {
    if (_isVisible) {
      _overlayEntry?.remove();
    }

    _isVisible = true;
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 50,
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: _ToastWidget(
            message: message,
            color: color,
            icon: icon,
            onDismiss: () {
              _overlayEntry?.remove();
              _isVisible = false;
            },
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);

    Future.delayed(duration ?? const Duration(seconds: 3), () {
      if (_isVisible) {
        _overlayEntry?.remove();
        _isVisible = false;
      }
    });
  }
}

class _ToastWidget extends StatelessWidget {
  final String message;
  final Color color;
  final IconData icon;
  final VoidCallback onDismiss;

  const _ToastWidget({
    required this.message,
    required this.color,
    required this.icon,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white54, size: 20),
            onPressed: onDismiss,
          ),
        ],
      ),
    );
  }
}
