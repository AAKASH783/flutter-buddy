import 'package:flutter/material.dart';

/// A collection of premium animations for Flutter Buddy.
class BuddyFadeIn extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;

  const BuddyFadeIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 500),
    this.delay = Duration.zero,
  });

  @override
  State<BuddyFadeIn> createState() => _BuddyFadeInState();
}

class _BuddyFadeInState extends State<BuddyFadeIn> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _animation, child: widget.child);
  }
}

/// A staggered column that animates its children one by one.
class BuddyStaggeredColumn extends StatelessWidget {
  final List<Widget> children;
  final Duration interval;

  const BuddyStaggeredColumn({
    super.key,
    required this.children,
    this.interval = const Duration(milliseconds: 100),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: children.asMap().entries.map((entry) {
        return BuddyFadeIn(
          delay: interval * entry.key,
          child: entry.value,
        );
      }).toList(),
    );
  }
}
