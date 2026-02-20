import 'package:flutter/material.dart';

const List<Color> _avatarPalette = [
  Color(0xFF4E6EA6),
  Color(0xFF3D8F79),
  Color(0xFF8B5FBF),
  Color(0xFFAD6A4B),
  Color(0xFF4E8FC7),
  Color(0xFF9C5C8A),
  Color(0xFF2B8E9E),
  Color(0xFF768C42),
];

Color avatarColorFromName(String name) {
  final value = name.trim().toLowerCase().hashCode.abs();
  return _avatarPalette[value % _avatarPalette.length];
}
