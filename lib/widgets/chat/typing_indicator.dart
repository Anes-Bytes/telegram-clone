import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';

class TypingIndicator extends StatefulWidget {
  const TypingIndicator({
    super.key,
    this.visible = true,
  });

  final bool visible;

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _dotOpacity(double phase) {
    final wave = math.sin(((_controller.value + phase) * 2 * math.pi));
    return 0.3 + ((wave + 1) / 2) * 0.7;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: widget.visible ? 1 : 0,
      duration: const Duration(milliseconds: 250),
      child: Container(
        width: 62,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: TelegramColors.msgIn,
          borderRadius: BorderRadius.circular(16),
        ),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dot(_dotOpacity(0)),
                const SizedBox(width: 4),
                _dot(_dotOpacity(0.2)),
                const SizedBox(width: 4),
                _dot(_dotOpacity(0.4)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _dot(double opacity) {
    return Opacity(
      opacity: opacity,
      child: const CircleAvatar(
        radius: 3,
        backgroundColor: TelegramColors.textSecondary,
      ),
    );
  }
}
