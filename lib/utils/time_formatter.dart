import 'package:intl/intl.dart';

class TimeFormatter {
  static String formatChatTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return DateFormat('HH:mm').format(dateTime);
    }

    if (date == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    }

    final diffDays = today.difference(date).inDays;
    if (diffDays < 7) {
      return DateFormat('EEE').format(dateTime);
    }

    return DateFormat('MM/dd/yy').format(dateTime);
  }

  static String formatMessageTime(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }

  static String formatDateChip(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return 'Today';
    }

    if (date == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    }

    return DateFormat('MMMM d').format(dateTime);
  }
}
