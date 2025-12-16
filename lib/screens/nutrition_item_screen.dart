import 'package:flutter/material.dart';

import '../data/nutrition_data.dart';

class NutritionItemScreen extends StatefulWidget {
  final FoodItem item;
  const NutritionItemScreen({super.key, required this.item});

  @override
  State<NutritionItemScreen> createState() => _NutritionItemScreenState();
}

class _NutritionItemScreenState extends State<NutritionItemScreen> {
  FoodItem? _detailedItem;

  // nutrient helper removed — nutrition UI simplified

  // USDA detail fetch removed — detailed nutrition lookups are disabled in
  // this build. The screen will display the provided `FoodItem` as-is.

  @override
  Widget build(BuildContext context) {
    final display = _detailedItem ?? widget.item;

    // Simplified nutrition view — only description is shown below an empty photo.

    return Scaffold(
      appBar: AppBar(title: Text(display.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Empty photo placeholder (user requested blank photo area)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Center(child: SizedBox.shrink()),
              ),
            ),
            const SizedBox(height: 16),

            // Only show Description below the empty photo area
            _sectionCard(
              title: 'Description',
              icon: Icons.description_outlined,
              child: Text(
                display.description.isEmpty
                    ? 'No description available.'
                    : display.description,
                style: const TextStyle(height: 1.45),
              ),
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(
      {required String title, required IconData icon, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: Colors.red[50], shape: BoxShape.circle),
                child: Icon(icon, color: Colors.redAccent, size: 18),
              ),
              const SizedBox(width: 12),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          child
        ],
      ),
    );
  }

  // Removed unused nutrition helpers to simplify the screen.
  // If you want these features back, we can reintroduce them.
}
