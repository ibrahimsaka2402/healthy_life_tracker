import 'dart:convert';
import 'package:flutter/material.dart';

import '../services/daily_progress_service.dart';
import 'meal_detail_screen.dart';

class DailyProgressScreen extends StatelessWidget {
  const DailyProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = DailyProgressService();
    final dayKey = DailyProgressService.todayKey();

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Progress')),
      body: Column(
        children: [
          StreamBuilder<double>(
            stream: service.totalCaloriesStream(dayKey),
            builder: (context, snapshot) {
              final total = snapshot.data ?? 0;
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  '🔥 Total Calories Today: ${total.toStringAsFixed(0)} kcal',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
          const Divider(),
          Expanded(
            child: StreamBuilder(
              stream: service.mealsStream(dayKey),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;
                if (docs.isEmpty) {
                  return const Center(child: Text('No meals added today.'));
                }

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, i) {
                    final m = docs[i].data();

                    final foodName = (m['foodName'] ?? 'Meal').toString();
                    final calories = ((m['calories'] ?? 0) as num).toDouble();
                    final protein = (m['protein'] as num?)?.toDouble() ?? 0;
                    final carbs = (m['carbs'] as num?)?.toDouble() ?? 0;
                    final fat = (m['fat'] as num?)?.toDouble() ?? 0;

                    final base64Image = (m['base64Image'] ?? '').toString();
                    final imgBytes = base64Image.isNotEmpty
                        ? base64Decode(base64Image)
                        : null;

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MealDetailScreen(meal: m),
                            ),
                          );
                        },
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: imgBytes != null
                              ? Image.memory(
                                  imgBytes,
                                  width: 56,
                                  height: 56,
                                  fit: BoxFit.cover,
                                )
                              : const SizedBox(
                                  width: 56,
                                  height: 56,
                                  child: Icon(Icons.image_not_supported),
                                ),
                        ),
                        title: Text(foodName),
                        subtitle: Text(
                          '${calories.toStringAsFixed(0)} kcal'
                          ' • P ${protein.toStringAsFixed(0)}g'
                          ' • C ${carbs.toStringAsFixed(0)}g'
                          ' • F ${fat.toStringAsFixed(0)}g',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
