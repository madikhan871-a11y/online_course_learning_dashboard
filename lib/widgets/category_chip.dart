import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/category.dart';

class CategoryChip extends StatelessWidget {
  final CourseCategory category;
  final bool selected;

  const CategoryChip({
    super.key,
    required this.category,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.blue
            : AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected
              ? AppColors.blue
              : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Text(
            category.emoji,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(width: 5),
          Text(
            category.name,
            style: TextStyle(
              color: selected
                  ? AppColors.white
                  : AppColors.navySoft,
              fontSize: 8,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}