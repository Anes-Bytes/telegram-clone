import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';

Future<void> showAttachmentBottomSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return const _AttachmentBottomSheet();
    },
  );
}

class _AttachmentBottomSheet extends StatelessWidget {
  const _AttachmentBottomSheet();

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.42,
      minChildSize: 0.3,
      maxChildSize: 0.75,
      builder: (context, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: TelegramColors.bgSecondary,
            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: TelegramColors.textSecondary.withOpacity(0.45),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.count(
                  controller: controller,
                  crossAxisCount: 3,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  children: const [
                    _AttachmentAction(
                      icon: Icons.image_outlined,
                      title: 'Gallery',
                    ),
                    _AttachmentAction(
                      icon: Icons.camera_alt_outlined,
                      title: 'Camera',
                    ),
                    _AttachmentAction(
                      icon: Icons.insert_drive_file_outlined,
                      title: 'File',
                    ),
                    _AttachmentAction(
                      icon: Icons.location_on_outlined,
                      title: 'Location',
                    ),
                    _AttachmentAction(
                      icon: Icons.person_outline,
                      title: 'Contact',
                    ),
                    _AttachmentAction(
                      icon: Icons.headset_mic_outlined,
                      title: 'Audio',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AttachmentAction extends StatelessWidget {
  const _AttachmentAction({
    required this.icon,
    required this.title,
  });

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.of(context).pop(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: TelegramColors.inputBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: TelegramColors.textPrimary),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: TelegramColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
