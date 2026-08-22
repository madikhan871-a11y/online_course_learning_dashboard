import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/course.dart';

class CourseCard extends StatelessWidget {
  final Course course;

  const CourseCard({
    super.key,
    required this.course,
  });

  Color _categoryColor() {
    switch (course.category) {
      case 'Development':
        return AppColors.blue;
      case 'Design':
        return AppColors.purple;
      case 'Business':
        return AppColors.orange;
      default:
        return AppColors.cyan;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor();

    return Container(
      width: 190,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            height: 105,
            width: double.infinity,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    course.emoji,
                    style:
                    const TextStyle(fontSize: 45),
                  ),
                ),
                Positioned(
                  top: 7,
                  left: 7,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius:
                      BorderRadius.circular(7),
                    ),
                    child: Text(
                      course.category,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 6,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Text(
            course.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 10,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            course.instructor,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 7,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: AppColors.orange,
                size: 13,
              ),
              const SizedBox(width: 2),
              Text(
                '${course.rating}',
                style: const TextStyle(
                  color: AppColors.navySoft,
                  fontSize: 7,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.schedule_outlined,
                color: AppColors.muted,
                size: 12,
              ),
              const SizedBox(width: 3),
              Text(
                course.duration,
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 7,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}