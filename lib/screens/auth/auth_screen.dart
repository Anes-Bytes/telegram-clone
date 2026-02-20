import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';
import 'otp_screen.dart';
import 'phone_input_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    required this.onAuthenticated,
  });

  final VoidCallback onAuthenticated;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  String? _phone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TelegramColors.bgPrimary,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: _phone == null
                    ? PhoneInputScreen(
                        key: const ValueKey('phone'),
                        onSubmitPhone: (phone) => setState(() => _phone = phone),
                      )
                    : OtpScreen(
                        key: const ValueKey('otp'),
                        phone: _phone!,
                        onVerified: widget.onAuthenticated,
                        onBack: () => setState(() => _phone = null),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
