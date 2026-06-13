import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';

class NotifyOverlay extends StatefulWidget {
  final OverlayEntry entry;
  final String text;
  final VoidCallback? onTap; // أضف هذا السطر
  const NotifyOverlay({
    super.key,
    required this.entry,
    required this.text,
    this.onTap,
  });

  @override
  State<NotifyOverlay> createState() => _StorePopupState();
}

class _StorePopupState extends State<NotifyOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, -1.5),
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void close() async {
    await _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 32,
      right: 16,
      left: 16,
      child: GestureDetector(
        onTap: widget.onTap,
        child: SlideTransition(
          position: _slide,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    ColorsPalette.primaryColor,
                    ColorsPalette.secondColor,
                  ],
                ),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 18,
                    ),
                    onPressed: () => widget.entry.remove(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
