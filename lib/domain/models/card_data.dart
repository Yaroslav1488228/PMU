import 'package:flutter/material.dart';

class CardData {
  final int id;
  final String text;
  final String descriptionText;
  final IconData icon;
  final String? imageUrl;

  const CardData({
    required this.id,
    required this.text,
    required this.descriptionText,
    this.icon = Icons.movie,
    this.imageUrl,
  });
}
