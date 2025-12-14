import 'package:flutter/material.dart';

import '../data/nutrition_data.dart';
import '../services/usda_service.dart';

class NutritionItemScreen extends StatefulWidget {
  final FoodItem item;
  const NutritionItemScreen({super.key, required this.item});

  @override
  State<NutritionItemScreen> createState() => _NutritionItemScreenState();
}

class _NutritionItemScreenState extends State<NutritionItemScreen> {
  bool _loading = false;
  FoodItem? _detailedItem;

  bool _hasNutrients(FoodNutrients n) =>
      n.caloriesKcal != 0 || n.proteinG != 0 || n.carbsG != 0 || n.fatG != 0;

  @override
  void initState() {
    super.initState();
    if (widget.item.fdcId != null) {
      _fetchDetails(widget.item.fdcId!);
    }
  }

  Future<void> _fetchDetails(int fdcId) async {
    setState(() => _loading = true);
    try {
      final details = await USDAService().getFoodDetails(fdcId);
      if (!mounted) return;
      setState(() => _detailedItem = details);
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to load nutrition details: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final display = _detailedItem ?? widget.item;

    return Scaffold(
      appBar: AppBar(title: Text(display.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (display.imageUrl.isNotEmpty)
              Image.network(display.imageUrl,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink()),
            const SizedBox(height: 12),
            Text(display.name,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (_loading)
              const Center(child: CircularProgressIndicator())
            else if (_hasNutrients(display.nutrients))
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _nutrientChip(
                      'Calories', '${display.nutrients.caloriesKcal} kcal'),
                  _nutrientChip('Protein', '${display.nutrients.proteinG} g'),
                  _nutrientChip('Carbs', '${display.nutrients.carbsG} g'),
                  _nutrientChip('Fat', '${display.nutrients.fatG} g'),
                ],
              )
            else
              const Text('Nutrition facts not loaded yet.'),
            const SizedBox(height: 12),
            Text(display.description.isEmpty
                ? 'No description yet.'
                : display.description),
          ],
        ),
      ),
    );
  }

  Widget _nutrientChip(String label, String value) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold))
        ],
      );
}
