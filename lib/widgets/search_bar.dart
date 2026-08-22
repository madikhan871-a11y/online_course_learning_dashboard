import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class CourseSearchBar extends StatelessWidget {
  const CourseSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.search_rounded,
            color: AppColors.muted,
            size: 20,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Search courses, topics or skills',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 9,
              ),
            ),
          ),
          Icon(
            Icons.tune_rounded,
            color: AppColors.blue,
            size: 19,
          ),
        ],
      ),
    );
  }
}