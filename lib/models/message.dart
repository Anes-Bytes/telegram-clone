enum MessageContentType {
  text,
  image,
  file,
}

enum MessageDelivery {
  pending,
  sent,
  delivered,
  read,
}

class Message {
  const Message({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.sentAt,
    required this.isOutgoing,
    this.text,
    this.contentType = MessageContentType.text,
    this.imageUrl,
    this.fileName,
    this.fileSize,
    this.delivery = MessageDelivery.sent,
    this.replyPreview,
  });

  final String id;
  final String chatId;
  final String senderId;
  final DateTime sentAt;
  final bool isOutgoing;
  final String? text;
  final MessageContentType contentType;
  final String? imageUrl;
  final String? fileName;
  final String? fileSize;
  final MessageDelivery delivery;
  final String? replyPreview;
}
