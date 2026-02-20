import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';

class OnlineDot extends StatelessWidget {
  const OnlineDot({super.key, this.size = 11});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: TelegramColors.onlineDot,
        shape: BoxShape.circle,
        border: Border.all(
          color: TelegramColors.bgPrimary,
          width: 1.6,
        ),
      ),
    );
  }
}
