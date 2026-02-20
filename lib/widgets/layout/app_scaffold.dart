import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
  });

  final Widget body;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TelegramColors.bgPrimary,
      body: body,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
