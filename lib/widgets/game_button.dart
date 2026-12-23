import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GameButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color borderColor;
  final double borderRadius;
  final double depth;

  const GameButton({
    super.key,
    required this.child,
    this.onTap,
    this.borderColor = const Color(0xFFD6C09D),
    this.borderRadius = 16,
    this.depth = 6,
  });

  @override
  State<GameButton> createState() => _GameButtonState();
}

class _GameButtonState extends State<GameButton> {
  bool _pressed = false;

  Future<void> _handleTapUp() async {
    await Future.delayed(const Duration(milliseconds: 90));
    if (mounted) setState(() => _pressed = false);
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        HapticFeedback.lightImpact();
        setState(() => _pressed = true);
      },
      onTapUp: (_) => _handleTapUp(),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 70),
        margin: EdgeInsets.only(top: _pressed ? widget.depth : 0),
        padding: EdgeInsets.fromLTRB(2, 2, 2, _pressed ? 2 : widget.depth + 2),
        decoration: BoxDecoration(
          color: widget.borderColor,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
        child: widget.child,
      ),
    );
  }
}