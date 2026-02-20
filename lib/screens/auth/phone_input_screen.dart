import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';

class PhoneInputScreen extends StatefulWidget {
  const PhoneInputScreen({
    super.key,
    required this.onSubmitPhone,
  });

  final ValueChanged<String> onSubmitPhone;

  @override
  State<PhoneInputScreen> createState() => _PhoneInputScreenState();
}

class _PhoneInputScreenState extends State<PhoneInputScreen> {
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(text: '+1 ');
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    final phone = _phoneController.text.trim();
    if (phone.length < 5) {
      return;
    }
    widget.onSubmitPhone(phone);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.lock_outline_rounded,
          color: TelegramColors.accent,
          size: 54,
        ),
        const SizedBox(height: 16),
        Text(
          'Enter your phone number',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: TelegramColors.textPrimary,
              ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Telegram will send you a verification code.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: TelegramColors.textSecondary,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          style: const TextStyle(color: TelegramColors.textPrimary),
          decoration: const InputDecoration(
            hintText: 'Phone Number',
            prefixIcon: Icon(Icons.phone_outlined),
          ),
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: _submit,
            style: FilledButton.styleFrom(
              backgroundColor: TelegramColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Next'),
          ),
        ),
      ],
    );
  }
}
