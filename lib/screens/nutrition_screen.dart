import 'package:flutter/material.dart';

import '../data/nutrition_data.dart';
import 'nutrition_category_screen.dart';

class NutritionScreen extends StatelessWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutrition'),
        // Search removed — USDA integration disabled.
        actions: [],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: nutritionCategories.length,
        itemBuilder: (context, index) {
          final cat = nutritionCategories[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text(cat.emoji)),
              title: Text(cat.name),
              subtitle: Text('${cat.items.length} items'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => NutritionCategoryScreen(category: cat))),
            ),
          );
        },
      ),
    );
  }
}
