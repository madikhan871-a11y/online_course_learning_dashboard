import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AchievementCard extends StatelessWidget {
  const AchievementCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.orange.withValues(
                alpha: 0.12,
              ),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                '🏆',
                style: TextStyle(fontSize: 22),
              ),
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'Learning streak',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'You have studied for 7 days in a row!',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 7,
                  ),
                ),
              ],
            ),
          ),
          const Text(
            '7 DAYS',
            style: TextStyle(
              color: AppColors.orange,
              fontSize: 8,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}