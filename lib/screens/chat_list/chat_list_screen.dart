import 'package:flutter/material.dart';

import '../../data/mock_chats.dart';
import '../../models/chat.dart';
import '../../theme/telegram_theme.dart';
import '../chat/chat_screen.dart';
import '../profile/profile_screen.dart';
import '../../widgets/chat_list/chat_list_tile.dart';
import '../../widgets/chat_list/chat_search_bar.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  late final TextEditingController _searchController;
  late final List<Chat> _chats;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _chats = getMockChats();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Chat> get _filteredChats {
    if (_query.trim().isEmpty) {
      return _chats;
    }
    final q = _query.trim().toLowerCase();
    return _chats
        .where((chat) =>
            chat.name.toLowerCase().contains(q) ||
            chat.lastMessage.toLowerCase().contains(q))
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final filteredChats = _filteredChats;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
            child: Row(
              children: [
                Text(
                  'Telegram',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const ProfileScreen(
                          name: 'Anes',
                          isOnline: true,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.account_circle_outlined),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: ChatSearchBar(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: filteredChats.isEmpty
                ? const Center(
                    child: Text(
                      'No chats found',
                      style: TextStyle(color: TelegramColors.textSecondary),
                    ),
                  )
                : ListView.separated(
                    itemCount: filteredChats.length,
                    separatorBuilder: (_, __) => const Divider(
                      height: 1,
                      indent: 78,
                    ),
                    itemBuilder: (context, index) {
                      final chat = filteredChats[index];
                      return ChatListTile(
                        chat: chat,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => ChatScreen(chat: chat),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
