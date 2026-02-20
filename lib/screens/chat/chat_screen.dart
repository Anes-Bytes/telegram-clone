import 'package:flutter/material.dart';

import '../../data/mock_messages.dart';
import '../../models/chat.dart';
import '../../models/message.dart';
import '../../theme/telegram_theme.dart';
import '../profile/profile_screen.dart';
import '../../widgets/chat/chat_app_bar.dart';
import '../../widgets/chat/message_input_bar.dart';
import '../../widgets/chat/message_list_view.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
    required this.chat,
  });

  final Chat chat;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final ScrollController _scrollController;
  late List<Message> _messages;
  String? _newAnimatedMessageId;
  bool _showScrollToBottom = false;
  bool _inputHasText = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_handleScroll);
    _messages = List.of(
      buildMockMessagesByChat()[widget.chat.id] ?? const <Message>[],
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  void _handleScroll() {
    final shouldShow = _scrollController.hasClients && _scrollController.offset > 180;
    if (shouldShow != _showScrollToBottom) {
      setState(() => _showScrollToBottom = shouldShow);
    }
  }

  void _scrollToBottom({bool animated = true}) {
    if (!_scrollController.hasClients) {
      return;
    }
    if (animated) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
      return;
    }
    _scrollController.jumpTo(0);
  }

  void _sendMessage(String text) {
    final id = 'local_${DateTime.now().microsecondsSinceEpoch}';
    final newMessage = Message(
      id: id,
      chatId: widget.chat.id,
      senderId: currentUserId,
      sentAt: DateTime.now(),
      isOutgoing: true,
      text: text,
      delivery: MessageDelivery.sent,
    );

    setState(() {
      _messages = [..._messages, newMessage];
      _newAnimatedMessageId = id;
    });

    Future<void>.delayed(const Duration(milliseconds: 360), () {
      if (!mounted) {
        return;
      }
      setState(() => _newAnimatedMessageId = null);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  Widget build(BuildContext context) {
    final showTyping = widget.chat.isTyping && !_inputHasText;

    return Scaffold(
      backgroundColor: TelegramColors.bgChat,
      appBar: ChatAppBar(
        chatId: widget.chat.id,
        chatName: widget.chat.name,
        avatarUrl: widget.chat.avatarUrl,
        avatarColor: widget.chat.avatarColor,
        isOnline: widget.chat.isOnline,
        isTyping: showTyping,
        onTapProfile: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ProfileScreen(
                name: widget.chat.name,
                avatarUrl: widget.chat.avatarUrl,
                avatarColor: widget.chat.avatarColor,
                isOnline: widget.chat.isOnline,
              ),
            ),
          );
        },
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                MessageListView(
                  messages: _messages,
                  controller: _scrollController,
                  showTyping: showTyping,
                  newAnimatedMessageId: _newAnimatedMessageId,
                ),
                Positioned(
                  right: 14,
                  bottom: 14,
                  child: IgnorePointer(
                    ignoring: !_showScrollToBottom,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: _showScrollToBottom ? 1 : 0,
                      child: FloatingActionButton.small(
                        heroTag: 'scroll_fab_${widget.chat.id}',
                        backgroundColor: TelegramColors.bgSecondary,
                        foregroundColor: TelegramColors.textPrimary,
                        onPressed: _scrollToBottom,
                        child: const Icon(Icons.arrow_downward_rounded),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          MessageInputBar(
            onSend: _sendMessage,
            onTypingChanged: (hasText) {
              if (_inputHasText != hasText) {
                setState(() => _inputHasText = hasText);
              }
            },
          ),
        ],
      ),
    );
  }
}
