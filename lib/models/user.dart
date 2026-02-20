class TelegramUser {
  const TelegramUser({
    required this.id,
    required this.name,
    required this.phone,
    this.bio = '',
    this.imageUrl,
    this.isOnline = false,
    this.lastSeen,
  });

  final String id;
  final String name;
  final String phone;
  final String bio;
  final String? imageUrl;
  final bool isOnline;
  final DateTime? lastSeen;
}
