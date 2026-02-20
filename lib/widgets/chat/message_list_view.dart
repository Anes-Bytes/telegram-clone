import 'package:flutter/material.dart';

import '../../models/message.dart';
import '../../utils/extensions.dart';
import '../../utils/time_formatter.dart';
import 'date_chip.dart';
import 'message_bubble.dart';
import 'typing_indicator.dart';

class MessageListView extends StatelessWidget {
  const MessageListView({
    super.key,
    required this.messages,
    required this.controller,
    this.showTyping = false,
    this.newAnimatedMessageId,
  });

  final List<Message> messages;
  final ScrollController controller;
  final bool showTyping;
  final String? newAnimatedMessageId;

  @override
  Widget build(BuildContext context) {
    final extraTypingItem = showTyping ? 1 : 0;
    final itemCount = messages.length + extraTypingItem;

    return ListView.builder(
      controller: controller,
      reverse: true,
      padding: const EdgeInsets.fromLTRB(6, 12, 6, 8),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        if (showTyping && index == 0) {
          return const Padding(
            padding: EdgeInsets.only(left: 8, top: 8, bottom: 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TypingIndicator(),
            ),
          );
        }

        final visualIndex = index - extraTypingItem;
        final message = messages[messages.length - 1 - visualIndex];
        final olderIndex = messages.length - 2 - visualIndex;
        final showDateChip = olderIndex < 0 ||
            !message.sentAt.isSameDay(messages[olderIndex].sentAt);

        Widget bubble = MessageBubble(message: message);

        if (message.id == newAnimatedMessageId) {
          bubble = TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, (1 - value) * 18),
                  child: child,
                ),
              );
            },
            child: bubble,
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showDateChip)
              DateChip(
                label: TimeFormatter.formatDateChip(message.sentAt),
              ),
            bubble,
          ],
        );
      },
    );
  }
}
