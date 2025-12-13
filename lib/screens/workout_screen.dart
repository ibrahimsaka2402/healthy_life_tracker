import 'package:flutter/material.dart';
import '../data/workout_data.dart';
import 'workout_category_screen.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workout')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: workoutCategories.length,
        itemBuilder: (context, index) {
          final cat = workoutCategories[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text(cat.emoji)),
              title: Text(cat.name),
              subtitle: Text('${cat.items.length} exercises'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => WorkoutCategoryScreen(category: cat))),
            ),
          );
        },
      ),
    );
  }
}
