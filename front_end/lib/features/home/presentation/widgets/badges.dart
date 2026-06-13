import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

class VisibilityAnimatedBadge extends StatefulWidget {
  final Widget child;
  const VisibilityAnimatedBadge({super.key, required this.child});

  @override
  State<VisibilityAnimatedBadge> createState() =>
      _VisibilityAnimatedBadgeState();
}

class _VisibilityAnimatedBadgeState extends State<VisibilityAnimatedBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    // منجهز الكونترولر بس ما بنشغله هلق
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.hashCode.toString()), // مفتاح فريد لكل شارة
      onVisibilityChanged: (info) {
        if (!mounted) return; // 🔥 هذا هو الحل المهم

        if (info.visibleFraction > 0.5) {
          if (!_isVisible) {
            _isVisible = true;
            if (!_controller.isAnimating) {
              _controller.repeat();
            }
          }
        } else {
          if (_isVisible) {
            _isVisible = false;
            if (_controller.isAnimating) {
              _controller.stop();
            }
          }
        }
      },
      child: widget.child
          .animate(controller: _controller, autoPlay: false) // التحكم يدوي
          .shimmer(duration: 1500.ms, delay: 1000.ms)
          .shake(hz: 2), // مثال لحركة هزة خفيفة
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
