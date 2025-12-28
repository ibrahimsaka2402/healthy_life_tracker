import 'dart:convert';
import 'package:flutter/material.dart';

class MealDetailScreen extends StatelessWidget {
  final Map<String, dynamic> meal;

  const MealDetailScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final foodName = (meal['foodName'] ?? 'Meal').toString();
    final calories = ((meal['calories'] ?? 0) as num).toDouble();
    final protein = (meal['protein'] as num?)?.toDouble() ?? 0;
    final carbs = (meal['carbs'] as num?)?.toDouble() ?? 0;
    final fat = (meal['fat'] as num?)?.toDouble() ?? 0;

    final analysisText = (meal['analysisText'] ?? '').toString();
    final base64Image = (meal['base64Image'] ?? '').toString();

    final imgBytes = base64Image.isNotEmpty ? base64Decode(base64Image) : null;

    return Scaffold(
      appBar: AppBar(title: Text(foodName)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            if (imgBytes != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.memory(
                  imgBytes,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 14),
            Text(
              '${calories.toStringAsFixed(0)} kcal',
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text('Protein: ${protein.toStringAsFixed(0)} g'),
            Text('Carbs: ${carbs.toStringAsFixed(0)} g'),
            Text('Fat: ${fat.toStringAsFixed(0)} g'),
            const SizedBox(height: 18),
            const Text(
              'Gemini Analysis',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              analysisText.isNotEmpty
                  ? analysisText
                  : 'No analysis text saved.',
            ),
          ],
        ),
      ),
    );
  }
}
