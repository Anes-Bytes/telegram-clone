import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/auth/auth_screen.dart';
import 'screens/chat_list/chat_list_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'theme/telegram_theme.dart';
import 'widgets/layout/app_scaffold.dart';
import 'widgets/layout/telegram_bottom_nav.dart';

class TelegramAppState extends ChangeNotifier {
  bool _isAuthenticated = false;
  int _currentIndex = 2;

  bool get isAuthenticated => _isAuthenticated;
  int get currentIndex => _currentIndex;

  void authenticate() {
    _isAuthenticated = true;
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    _currentIndex = 2;
    notifyListeners();
  }

  void setTab(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}

class TelegramCloneApp extends StatelessWidget {
  const TelegramCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TelegramAppState(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Telegram Clone',
        theme: TelegramTheme.darkTheme(),
        home: const _RootGate(),
      ),
    );
  }
}

class _RootGate extends StatelessWidget {
  const _RootGate();

  @override
  Widget build(BuildContext context) {
    return Consumer<TelegramAppState>(
      builder: (context, state, _) {
        if (!state.isAuthenticated) {
          return AuthScreen(
            onAuthenticated: context.read<TelegramAppState>().authenticate,
          );
        }
        return const _MainShell();
      },
    );
  }
}

class _MainShell extends StatelessWidget {
  const _MainShell();

  @override
  Widget build(BuildContext context) {
    return Consumer<TelegramAppState>(
      builder: (context, state, _) {
        return AppScaffold(
          body: IndexedStack(
            index: state.currentIndex,
            children: const [
              _PlaceholderTab(
                title: 'Contacts',
                icon: Icons.people_alt_outlined,
                subtitle: 'Your Telegram contacts will appear here',
              ),
              _PlaceholderTab(
                title: 'Calls',
                icon: Icons.call_outlined,
                subtitle: 'Recent and scheduled calls',
              ),
              ChatListScreen(),
              SettingsScreen(),
            ],
          ),
          bottomNavigationBar: TelegramBottomNav(
            currentIndex: state.currentIndex,
            onTap: context.read<TelegramAppState>().setTab,
          ),
        );
      },
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({
    required this.title,
    required this.icon,
    required this.subtitle,
  });

  final String title;
  final IconData icon;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 46, color: TelegramColors.textSecondary),
                  const SizedBox(height: 12),
                  Text(
                    subtitle,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: TelegramColors.textSecondary),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
