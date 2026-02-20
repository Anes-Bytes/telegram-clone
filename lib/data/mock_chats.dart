import 'package:flutter/material.dart';

import '../models/chat.dart';

List<Chat> getMockChats() {
  final now = DateTime.now();
  final chats = <Chat>[
    Chat(
      id: 'chat_anna',
      name: 'Anna Kovalenko',
      type: ChatType.direct,
      lastMessage: 'typing...',
      timestamp: now.subtract(const Duration(minutes: 1)),
      unreadCount: 2,
      isOnline: true,
      isPinned: true,
      isTyping: true,
      avatarColor: const Color(0xFF4E8FC7),
      avatarUrl:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
    ),
    Chat(
      id: 'chat_dev',
      name: 'Flutter Dev Hub',
      type: ChatType.group,
      lastMessage: 'Arman: Please review the PR before standup.',
      timestamp: now.subtract(const Duration(minutes: 15)),
      unreadCount: 14,
      isPinned: true,
      avatarColor: const Color(0xFF3D8F79),
      avatarUrl:
          'https://images.unsplash.com/photo-1517180102446-f3ece451e9d8?w=200',
    ),
    Chat(
      id: 'chat_news',
      name: 'Telegram News',
      type: ChatType.channel,
      lastMessage: 'New update rolling out for Android users.',
      timestamp: now.subtract(const Duration(hours: 1)),
      unreadCount: 0,
      isMuted: true,
      avatarColor: const Color(0xFF8B5FBF),
      avatarUrl:
          'https://images.unsplash.com/photo-1518779578993-ec3579fee39f?w=200',
    ),
    Chat(
      id: 'chat_mohsen',
      name: 'Mohsen',
      type: ChatType.direct,
      lastMessage: 'I sent you the UI references.',
      timestamp: now.subtract(const Duration(hours: 2, minutes: 18)),
      unreadCount: 1,
      isOnline: true,
      avatarColor: const Color(0xFFAD6A4B),
      avatarUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
    ),
    Chat(
      id: 'chat_family',
      name: 'Family Group',
      type: ChatType.group,
      lastMessage: 'Mom: Dinner at 8, don\'t be late 😊',
      timestamp: now.subtract(const Duration(hours: 5)),
      unreadCount: 5,
      isMuted: true,
      avatarColor: const Color(0xFF4E6EA6),
      avatarUrl:
          'https://images.unsplash.com/photo-1511895426328-dc8714191300?w=200',
    ),
    Chat(
      id: 'chat_flutter_channel',
      name: 'Flutter Releases',
      type: ChatType.channel,
      lastMessage: 'Stable release notes are now available.',
      timestamp: now.subtract(const Duration(days: 1, hours: 1)),
      unreadCount: 0,
      isMuted: true,
      avatarColor: const Color(0xFF9C5C8A),
    ),
    Chat(
      id: 'chat_sara',
      name: 'Sara',
      type: ChatType.direct,
      lastMessage: '😂😂😂',
      timestamp: now.subtract(const Duration(days: 1, hours: 2, minutes: 5)),
      unreadCount: 0,
      isOnline: false,
      avatarColor: const Color(0xFF2B8E9E),
      avatarUrl:
          'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=200',
    ),
    Chat(
      id: 'chat_music',
      name: 'Synthwave Room',
      type: ChatType.group,
      lastMessage: 'Nima: New playlist dropped.',
      timestamp: now.subtract(const Duration(days: 2, hours: 4)),
      unreadCount: 3,
      avatarColor: const Color(0xFF768C42),
      avatarUrl:
          'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=200',
    ),
    Chat(
      id: 'chat_travel',
      name: 'Backpacking Asia',
      type: ChatType.channel,
      lastMessage: 'Top 7 visa-free countries this spring.',
      timestamp: now.subtract(const Duration(days: 3, hours: 3)),
      unreadCount: 0,
      avatarColor: const Color(0xFF4E8FC7),
    ),
    Chat(
      id: 'chat_support',
      name: 'Design Support',
      type: ChatType.group,
      lastMessage: 'Ticket #482 resolved.',
      timestamp: now.subtract(const Duration(days: 4, hours: 1)),
      unreadCount: 0,
      isPinned: false,
      isMuted: true,
      avatarColor: const Color(0xFF3D8F79),
    ),
  ];

  chats.sort((a, b) {
    if (a.isPinned != b.isPinned) {
      return a.isPinned ? -1 : 1;
    }
    return b.timestamp.compareTo(a.timestamp);
  });

  return chats;
}
