import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/category.dart';
import '../models/course.dart';
import '../widgets/achievement_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/course_card.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/progress_card.dart';
import '../widgets/search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const categories = [
    CourseCategory(
      name: 'All',
      emoji: '✨',
    ),
    CourseCategory(
      name: 'Development',
      emoji: '💻',
    ),
    CourseCategory(
      name: 'Design',
      emoji: '🎨',
    ),
    CourseCategory(
      name: 'Business',
      emoji: '📈',
    ),
  ];

  static const courses = [
    Course(
      title: 'Complete Flutter App Development',
      instructor: 'Alex Morgan',
      category: 'Development',
      duration: '12h',
      progress: '68%',
      emoji: '📱',
      rating: 4.9,
    ),
    Course(
      title: 'UI/UX Design Masterclass',
      instructor: 'Sarah Wilson',
      category: 'Design',
      duration: '8h',
      progress: '32%',
      emoji: '🎨',
      rating: 4.8,
    ),
    Course(
      title: 'Digital Business Strategy',
      instructor: 'James Carter',
      category: 'Business',
      duration: '6h',
      progress: '0%',
      emoji: '📊',
      rating: 4.7,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            18,
            18,
            18,
            30,
          ),
          children: [
            const DashboardHeader(),
            const SizedBox(height: 20),
            const CourseSearchBar(),
            const SizedBox(height: 20),
            const ProgressCard(),
            const SizedBox(height: 22),
            _sectionTitle(
              'Explore Categories',
              'View all',
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 39,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) =>
                const SizedBox(width: 7),
                itemBuilder: (context, index) {
                  return CategoryChip(
                    category: categories[index],
                    selected: index == 0,
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            _sectionTitle(
              'Popular Courses',
              'See all',
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 218,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: courses.length,
                separatorBuilder: (_, __) =>
                const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return CourseCard(
                    course: courses[index],
                  );
                },
              ),
            ),
            const SizedBox(height: 21),
            _sectionTitle(
              'Your Achievement',
              'View progress',
            ),
            const SizedBox(height: 10),
            const AchievementCard(),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(
      String title,
      String action,
      ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: AppColors.blue,
            fontSize: 8,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}