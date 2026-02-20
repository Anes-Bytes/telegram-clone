import 'package:flutter/material.dart';

import '../../models/message.dart';
import '../../theme/telegram_theme.dart';

class CheckTicks extends StatelessWidget {
  const CheckTicks({
    super.key,
    required this.delivery,
    this.size = 16,
  });

  final MessageDelivery delivery;
  final double size;

  @override
  Widget build(BuildContext context) {
    switch (delivery) {
      case MessageDelivery.pending:
        return Icon(
          Icons.schedule,
          size: size - 2,
          color: TelegramColors.textSecondary,
        );
      case MessageDelivery.sent:
        return Icon(
          Icons.done,
          size: size,
          color: TelegramColors.textSecondary,
        );
      case MessageDelivery.delivered:
        return Icon(
          Icons.done_all,
          size: size,
          color: TelegramColors.textSecondary,
        );
      case MessageDelivery.read:
        return Icon(
          Icons.done_all,
          size: size,
          color: TelegramColors.accent,
        );
    }
  }
}
