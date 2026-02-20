extension StringUiExtensions on String {
  String get initials {
    final parts = trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty);
    final list = parts.toList(growable: false);

    if (list.isEmpty) {
      return '?';
    }
    if (list.length == 1) {
      return list.first.substring(0, 1).toUpperCase();
    }
    final first = list.first.substring(0, 1);
    final last = list.last.substring(0, 1);
    return '$first$last'.toUpperCase();
  }

  bool get isEmojiOnly {
    final value = replaceAll(RegExp(r'\s+'), '');
    if (value.isEmpty) {
      return false;
    }
    final hasWordChars = RegExp(r'[A-Za-z0-9\u0600-\u06FF]').hasMatch(value);
    return !hasWordChars;
  }
}

extension DateTimeUiExtensions on DateTime {
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}
