import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';
import 'attachment_bottom_sheet.dart';

class MessageInputBar extends StatefulWidget {
  const MessageInputBar({
    super.key,
    required this.onSend,
    this.onTypingChanged,
  });

  final ValueChanged<String> onSend;
  final ValueChanged<bool>? onTypingChanged;

  @override
  State<MessageInputBar> createState() => _MessageInputBarState();
}

class _MessageInputBarState extends State<MessageInputBar> {
  late final TextEditingController _controller;
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendIfNeeded() {
    final value = _controller.text.trim();
    if (value.isEmpty) {
      return;
    }
    widget.onSend(value);
    _controller.clear();
    _setTyping(false);
  }

  void _setTyping(bool value) {
    if (_isTyping == value) {
      return;
    }
    setState(() => _isTyping = value);
    widget.onTypingChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
        color: TelegramColors.bgChat,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.sentiment_satisfied_alt_outlined,
                color: TelegramColors.textSecondary,
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: TelegramColors.inputBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        minLines: 1,
                        maxLines: 5,
                        onChanged: (value) => _setTyping(value.trim().isNotEmpty),
                        onSubmitted: (_) => _sendIfNeeded(),
                        style: const TextStyle(
                          color: TelegramColors.textPrimary,
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Message',
                          border: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.fromLTRB(14, 10, 8, 10),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => showAttachmentBottomSheet(context),
                      icon: const Icon(
                        Icons.attach_file,
                        color: TelegramColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: _isTyping ? _sendIfNeeded : null,
              borderRadius: BorderRadius.circular(22),
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: TelegramColors.accent,
                  shape: BoxShape.circle,
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(scale: animation, child: child),
                    );
                  },
                  child: Icon(
                    _isTyping ? Icons.send_rounded : Icons.mic_none_rounded,
                    key: ValueKey(_isTyping),
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
