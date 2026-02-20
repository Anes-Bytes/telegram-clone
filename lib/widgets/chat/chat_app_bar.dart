import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';
import '../common/telegram_avatar.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({
    super.key,
    required this.chatId,
    required this.chatName,
    this.avatarUrl,
    this.avatarColor,
    this.isOnline = false,
    this.isTyping = false,
    this.onTapProfile,
  });

  final String chatId;
  final String chatName;
  final String? avatarUrl;
  final Color? avatarColor;
  final bool isOnline;
  final bool isTyping;
  final VoidCallback? onTapProfile;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final subtitle = isTyping
        ? 'typing...'
        : isOnline
            ? 'online'
            : 'last seen recently';

    final subtitleColor =
        isTyping ? TelegramColors.accent : TelegramColors.textSecondary;

    return AppBar(
      backgroundColor: TelegramColors.bgSecondary,
      titleSpacing: 0,
      title: InkWell(
        onTap: onTapProfile,
        borderRadius: BorderRadius.circular(14),
        child: Row(
          children: [
            TelegramAvatar(
              name: chatName,
              imageUrl: avatarUrl,
              fallbackColor: avatarColor,
              size: 36,
              showOnline: isOnline,
              heroTag: 'avatar_$chatId',
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    chatName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: TelegramColors.textPrimary,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: subtitleColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.call_outlined),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.videocam_outlined),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search),
        ),
      ],
    );
  }
}
