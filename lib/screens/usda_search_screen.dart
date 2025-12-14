import 'package:flutter/material.dart';

import '../data/nutrition_data.dart';
import '../services/usda_service.dart';
import '../services/category_mapper.dart';
import 'nutrition_item_screen.dart';

class UsdaSearchScreen extends StatefulWidget {
  const UsdaSearchScreen({super.key});

  @override
  State<UsdaSearchScreen> createState() => _UsdaSearchScreenState();
}

class _UsdaSearchScreenState extends State<UsdaSearchScreen> {
  final _ctrl = TextEditingController();
  final _service = USDAService();
  List<FoodItem> _results = [];
  bool _loading = false;

  Future<void> _search() async {
    final q = _ctrl.text.trim();
    if (q.isEmpty) return;
    setState(() => _loading = true);
    try {
      final res = await _service.searchFoods(q);
      setState(() => _results = res);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Search failed: $e')));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Food')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(children: [
              Expanded(
                  child: TextField(
                      controller: _ctrl,
                      decoration:
                          const InputDecoration(hintText: 'Search food'))),
              const SizedBox(width: 8),
              ElevatedButton(
                  onPressed: _loading ? null : _search,
                  child: const Text('Search'))
            ]),
            const SizedBox(height: 12),
            if (_loading) const LinearProgressIndicator(),
            Expanded(
              child: ListView.builder(
                itemCount: _results.length,
                itemBuilder: (context, i) {
                  final item = _results[i];
                  final cat = CategoryMapper.mapToCategory(item);
                  return ListTile(
                    title: Text(item.name),
                    leading: Text(cat.emoji),
                    subtitle: Text(cat.name),
                    onTap: () async {
                      if (item.fdcId == null) return;
                      try {
                        final details =
                            await _service.getFoodDetails(item.fdcId!);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    NutritionItemScreen(item: details)));
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Failed to load details: $e')));
                      }
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
