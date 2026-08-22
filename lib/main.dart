import 'package:flutter/material.dart';

import 'constants/app_colors.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CourseLearningApp());
}

class CourseLearningApp extends StatelessWidget {
  const CourseLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Learning Dashboard',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor:
        AppColors.background,
      ),
      home: const HomeScreen(),
    );
  }
}