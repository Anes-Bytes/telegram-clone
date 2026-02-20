import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/message.dart';
import '../../theme/telegram_theme.dart';
import '../../utils/extensions.dart';
import '../../utils/time_formatter.dart';
import '../common/check_ticks.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
  });

  final Message message;

  @override
  Widget build(BuildContext context) {
    final isOutgoing = message.isOutgoing;
    final bgColor = isOutgoing ? TelegramColors.msgOut : TelegramColors.msgIn;

    final radius = BorderRadius.only(
      topLeft: const Radius.circular(16),
      topRight: const Radius.circular(16),
      bottomLeft: Radius.circular(isOutgoing ? 16 : 4),
      bottomRight: Radius.circular(isOutgoing ? 4 : 16),
    );

    return Align(
      alignment: isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 6),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: radius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (message.replyPreview != null && message.replyPreview!.isNotEmpty)
              _ReplyQuote(text: message.replyPreview!),
            if (message.contentType == MessageContentType.image &&
                message.imageUrl != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: message.imageUrl!,
                  fit: BoxFit.cover,
                  width: 220,
                  height: 150,
                ),
              ),
              if (message.text != null && message.text!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: _MessageText(text: message.text!),
                ),
            ] else if (message.contentType == MessageContentType.file) ...[
              _FileAttachment(
                fileName: message.fileName ?? 'Attachment',
                fileSize: message.fileSize ?? '',
              ),
              if (message.text != null && message.text!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: _MessageText(text: message.text!),
                ),
            ] else if (message.text != null && message.text!.isNotEmpty)
              _MessageText(text: message.text!),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  TimeFormatter.formatMessageTime(message.sentAt),
                  style: const TextStyle(
                    color: TelegramColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
                if (isOutgoing) ...[
                  const SizedBox(width: 4),
                  CheckTicks(delivery: message.delivery, size: 15),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageText extends StatelessWidget {
  const _MessageText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final isEmojiOnly = text.isEmojiOnly;
    return Text(
      text,
      style: TextStyle(
        color: TelegramColors.textPrimary,
        fontSize: isEmojiOnly ? 30 : 15,
        height: isEmojiOnly ? 1.1 : 1.28,
      ),
    );
  }
}

class _ReplyQuote extends StatelessWidget {
  const _ReplyQuote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.17),
        borderRadius: BorderRadius.circular(8),
        border: const Border(
          left: BorderSide(color: TelegramColors.accent, width: 3),
        ),
      ),
      child: Text(
        text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: TelegramColors.textSecondary,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _FileAttachment extends StatelessWidget {
  const _FileAttachment({
    required this.fileName,
    required this.fileSize,
  });

  final String fileName;
  final String fileSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.insert_drive_file_outlined,
            color: TelegramColors.textPrimary,
            size: 20,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: TelegramColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (fileSize.isNotEmpty)
                  Text(
                    fileSize,
                    style: const TextStyle(
                      color: TelegramColors.textSecondary,
                      fontSize: 12,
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
