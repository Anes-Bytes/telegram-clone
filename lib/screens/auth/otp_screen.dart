import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.phone,
    required this.onVerified,
    required this.onBack,
  });

  final String phone;
  final VoidCallback onVerified;
  final VoidCallback onBack;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen>
    with SingleTickerProviderStateMixin {
  static const int _length = 5;

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  late final AnimationController _shakeController;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_length, (_) => TextEditingController());
    _focusNodes = List.generate(_length, (_) => FocusNode());
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes.first.requestFocus();
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _focusNodes) {
      n.dispose();
    }
    _shakeController.dispose();
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  void _validate() {
    if (_otp == '12345') {
      widget.onVerified();
      return;
    }
    _shakeController
      ..reset()
      ..forward();
    for (final controller in _controllers) {
      controller.clear();
    }
    _focusNodes.first.requestFocus();
  }

  void _onChanged(int index, String value) {
    if (value.length > 1) {
      _controllers[index].text = value.substring(value.length - 1);
      _controllers[index].selection = const TextSelection.collapsed(offset: 1);
      value = _controllers[index].text;
    }
    if (value.isNotEmpty && index < _length - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    if (_otp.length == _length && !_otp.contains(RegExp(r'\s'))) {
      _validate();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.verified_user_outlined,
          color: TelegramColors.accent,
          size: 54,
        ),
        const SizedBox(height: 16),
        Text(
          'Enter code',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'We sent a code to ${widget.phone}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: TelegramColors.textSecondary),
        ),
        const SizedBox(height: 24),
        AnimatedBuilder(
          animation: _shakeController,
          builder: (context, child) {
            final offset = math.sin(_shakeController.value * math.pi * 8) *
                (1 - _shakeController.value) *
                14;
            return Transform.translate(offset: Offset(offset, 0), child: child);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_length, (index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: SizedBox(
                  width: 46,
                  child: TextField(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    style: const TextStyle(
                      fontSize: 22,
                      color: TelegramColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    decoration: InputDecoration(
                      counterText: '',
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.transparent),
                      ),
                    ),
                    onChanged: (value) => _onChanged(index, value),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(onPressed: widget.onBack, child: const Text('Edit Phone')),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _validate,
              style: FilledButton.styleFrom(
                backgroundColor: TelegramColors.accent,
                foregroundColor: Colors.white,
              ),
              child: const Text('Verify'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Mock OTP: 12345',
          style: TextStyle(color: TelegramColors.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
