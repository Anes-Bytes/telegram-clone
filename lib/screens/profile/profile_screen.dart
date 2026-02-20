import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';
import '../../widgets/common/telegram_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.name,
    this.avatarUrl,
    this.avatarColor,
    this.isOnline = false,
  });

  final String name;
  final String? avatarUrl;
  final Color? avatarColor;
  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TelegramColors.bgPrimary,
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Column(
            children: [
              TelegramAvatar(
                name: name,
                imageUrl: avatarUrl,
                fallbackColor: avatarColor,
                size: 92,
                showOnline: isOnline,
                heroTag: null,
              ),
              const SizedBox(height: 12),
              Text(
                name,
                style: const TextStyle(
                  color: TelegramColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isOnline ? 'online' : 'last seen recently',
                style: const TextStyle(color: TelegramColors.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const _ProfileInfoTile(
            icon: Icons.call_outlined,
            title: 'Phone',
            value: '+1 202 555 0184',
          ),
          const _ProfileInfoTile(
            icon: Icons.alternate_email_rounded,
            title: 'Username',
            value: '@telegram_clone',
          ),
          const _ProfileInfoTile(
            icon: Icons.info_outline_rounded,
            title: 'Bio',
            value: 'Flutter, UI systems, and design details.',
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoTile extends StatelessWidget {
  const _ProfileInfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: TelegramColors.bgSecondary,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: TelegramColors.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: TelegramColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: TelegramColors.textPrimary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
