import 'package:flutter/material.dart';

enum ChatType {
  direct,
  group,
  channel,
}

class Chat {
  const Chat({
    required this.id,
    required this.name,
    required this.type,
    required this.lastMessage,
    required this.timestamp,
    required this.unreadCount,
    this.avatarUrl,
    this.avatarColor,
    this.isOnline = false,
    this.isPinned = false,
    this.isMuted = false,
    this.isTyping = false,
  });

  final String id;
  final String name;
  final ChatType type;
  final String lastMessage;
  final DateTime timestamp;
  final int unreadCount;
  final String? avatarUrl;
  final Color? avatarColor;
  final bool isOnline;
  final bool isPinned;
  final bool isMuted;
  final bool isTyping;
}
