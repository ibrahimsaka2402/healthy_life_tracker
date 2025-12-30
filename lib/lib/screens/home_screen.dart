import 'package:flutter/material.dart';

import 'nutrition_category_screen.dart';
import 'workout_screen.dart';
import 'community_screen.dart';
import 'daily_progress_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _SectionCard(
              title: 'Nutrition',
              color: Colors.green.shade400,
              icon: Icons.restaurant,
              onTap: () => _open(context, const NutritionCategoryScreen()),
            ),
            _SectionCard(
              title: 'Workout',
              color: Colors.red.shade400,
              icon: Icons.fitness_center,
              onTap: () => _open(context, const WorkoutScreen()),
            ),
            _SectionCard(
              title: 'Community',
              color: Colors.blue.shade400,
              icon: Icons.people,
              onTap: () => _open(context, const CommunityScreen()),
            ),
            _SectionCard(
              title: 'Daily Progress',
              color: Colors.deepPurple.shade400,
              icon: Icons.show_chart,
              onTap: () => _open(context, const DailyProgressScreen()),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _SectionCard({
    required this.title,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 42, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
