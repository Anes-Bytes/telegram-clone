import 'package:flutter/material.dart';

import '../../models/chat.dart';
import '../../theme/telegram_theme.dart';
import '../../utils/time_formatter.dart';
import '../common/telegram_avatar.dart';
import '../common/unread_badge.dart';

class ChatListTile extends StatelessWidget {
  const ChatListTile({
    super.key,
    required this.chat,
    required this.onTap,
  });

  final Chat chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final subtitle = chat.isTyping ? 'typing...' : chat.lastMessage;
    final subtitleColor =
        chat.isTyping ? TelegramColors.accent : TelegramColors.textSecondary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TelegramAvatar(
                name: chat.name,
                imageUrl: chat.avatarUrl,
                fallbackColor: chat.avatarColor,
                size: 52,
                showOnline: chat.isOnline,
                heroTag: 'avatar_${chat.id}',
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            chat.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: TelegramColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          TimeFormatter.formatChatTime(chat.timestamp),
                          style: const TextStyle(
                            color: TelegramColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: subtitleColor,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (chat.isMuted) ...[
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.volume_off_outlined,
                            color: TelegramColors.textSecondary,
                            size: 16,
                          ),
                        ],
                        if (chat.isPinned) ...[
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.push_pin_outlined,
                            color: TelegramColors.textSecondary,
                            size: 16,
                          ),
                        ],
                        if (chat.unreadCount > 0) ...[
                          const SizedBox(width: 8),
                          UnreadBadge(
                            count: chat.unreadCount,
                            isMuted: chat.isMuted,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
