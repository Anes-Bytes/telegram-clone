import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../theme/telegram_theme.dart';
import '../../utils/avatar_color.dart';
import '../../utils/extensions.dart';
import 'online_dot.dart';

class TelegramAvatar extends StatelessWidget {
  const TelegramAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.fallbackColor,
    this.size = 52,
    this.showOnline = false,
    this.heroTag,
  });

  final String? imageUrl;
  final String name;
  final Color? fallbackColor;
  final double size;
  final bool showOnline;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      content = ClipOval(
        child: CachedNetworkImage(
          imageUrl: imageUrl!,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorWidget: (context, _, __) => _fallbackAvatar(),
        ),
      );
    } else {
      content = _fallbackAvatar();
    }

    if (heroTag != null) {
      content = Hero(tag: heroTag!, child: content);
    }

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: content),
          if (showOnline)
            const Positioned(
              right: -1,
              bottom: -1,
              child: OnlineDot(),
            ),
        ],
      ),
    );
  }

  Widget _fallbackAvatar() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: fallbackColor ?? avatarColorFromName(name),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        name.initials,
        style: TextStyle(
          color: TelegramColors.textPrimary,
          fontSize: size * 0.34,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
