import 'package:flutter/material.dart';

class Category {
  final int id;
  final String name;
  final String icon;
  final Color color;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

// Sample categories data
List<Category> getCategories() {
  return [
    Category(
      id: 1,
      name: 'Burgers',
      icon: '🍔',
      color: const Color(0xFFFED7AA),
    ),
Category(
      id: 2,
      name: 'Pizza',
      icon: '🍕',
      color: const Color(0xFFFECDD3),
    ),
    Category(
      id: 3,
      name: 'Sushi',
      icon: '🍣',
      color: const Color(0xFFFCE7F3),
    ),
    Category(
      id: 4,
      name: 'Asian',
      icon: '🍜',
      color: const Color(0xFFFEF3C7),
    ),
    Category(
      id: 5,
      name: 'Dessert',
      icon: '🍰',
      color: const Color(0xFFF3E8FF),
    ),
    Category(
      id: 6,
      name: 'Coffee',
      icon: '☕',
      color: const Color(0xFFFEF3C7),
    ),
  ];
}

