import 'package:flutter/material.dart';

class SushiItem {
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final IconData icon;
  final Color accentColor;
  final String category;
  final double rating;
  final List<String> ingredients;
  final String origin;
  final bool isFeatured;

  const SushiItem({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.icon,
    required this.accentColor,
    required this.category,
    required this.rating,
    required this.ingredients,
    required this.origin,
    required this.isFeatured,
  });
}
