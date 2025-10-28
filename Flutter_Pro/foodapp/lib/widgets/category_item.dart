import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryItem extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryItem({
    Key? key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,  // When tapped, do something

      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? category.color : Colors.grey[200],  // Color changes if selected
          borderRadius: BorderRadius.circular(12),  // Rounded corners
        ),
        padding: const EdgeInsets.all(16),  // Space inside the box

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              category.icon,  // Show the emoji icon
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 8),  // Space between icon and text
            Text(
              category.name,  // Show category name
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.black : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}