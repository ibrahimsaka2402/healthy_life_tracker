import 'package:flutter/material.dart';

import '../data/nutrition_data.dart';
import '../services/spoonacular_service.dart';
import '../services/nutrition_cache.dart';

class NutritionItemScreen extends StatefulWidget {
  final FoodItem item;
  const NutritionItemScreen({super.key, required this.item});

  @override
  State<NutritionItemScreen> createState() => _NutritionItemScreenState();
}

class _NutritionItemScreenState extends State<NutritionItemScreen> {
  late FoodItem uiItem;
  bool loading = false;
  String? errorText;

  static const String _placeholder =
      'https://via.placeholder.com/300x200.png?text=Food';

  @override
  void initState() {
    super.initState();
    uiItem = widget.item;
    _loadFromApi();
  }

  Future<void> _loadFromApi() async {
    setState(() {
      loading = true;
      errorText = null;
    });

    // ✅ 0) CACHE OKU (varsa API çağırma)
    final cached = await NutritionCache.read(uiItem.id);
    if (cached != null) {
      uiItem = uiItem.copyWith(
        nutrients: uiItem.nutrients.copyWith(
          caloriesKcal: cached.caloriesKcal,
          proteinG: cached.proteinG,
          carbsG: cached.carbsG,
          fatG: cached.fatG,
        ),
        imageUrl:
            cached.imageUrl.isNotEmpty ? cached.imageUrl : uiItem.imageUrl,
      );

      setState(() {
        loading = false;
      });
      return;
    }

    // ✅ 1) CACHE YOKSA API ÇAĞIR
    try {
      final service = SpoonacularService.fromEnv();

      // Nutrition (100g baz)
      final parseJson = await service.parseNutrition("100g ${uiItem.name}");
      final newNutrients =
          SpoonacularService.nutrientsFromParseResponse(parseJson);

      uiItem = uiItem.copyWith(nutrients: newNutrients);

      // Image: placeholder ise gerçek resim bul
      String finalImageUrl = uiItem.imageUrl;
      if (uiItem.imageUrl == _placeholder) {
        final results = await service.searchIngredient(uiItem.name);
        if (results.isNotEmpty &&
            results[0] is Map &&
            results[0]['image'] != null) {
          final imageName = results[0]['image'] as String;
          final newUrl = service.ingredientImageUrl(imageName);
          uiItem = uiItem.copyWith(imageUrl: newUrl);
          finalImageUrl = newUrl;
        }
      }

      // ✅ 2) CACHE’E YAZ (bir dahaki girişte API yok)
      await NutritionCache.write(
        uiItem.id,
        CachedNutritionEntry(
          caloriesKcal: uiItem.nutrients.caloriesKcal,
          proteinG: uiItem.nutrients.proteinG,
          carbsG: uiItem.nutrients.carbsG,
          fatG: uiItem.nutrients.fatG,
          imageUrl: finalImageUrl == _placeholder ? "" : finalImageUrl,
          savedAtMs: DateTime.now().millisecondsSinceEpoch,
        ),
      );

      setState(() {});
    } catch (e) {
      final msg = e.toString();
      setState(() {
        errorText = msg.contains("429")
            ? "Spoonacular limitine takıldık (429). Biraz sonra tekrar dene."
            : msg;
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(uiItem.name),
        actions: [
          // ✅ İsteğe bağlı: cache temizle + yeniden çek
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () async {
              await NutritionCache.clearOne(uiItem.id);
              _loadFromApi();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                  image: uiItem.imageUrl.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(uiItem.imageUrl),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: uiItem.imageUrl.isEmpty
                    ? const Center(child: SizedBox.shrink())
                    : null,
              ),
            ),
            const SizedBox(height: 16),

            if (loading) const Center(child: CircularProgressIndicator()),

            if (errorText != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'Error: $errorText',
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            _sectionCard(
              title: 'Description',
              icon: Icons.description_outlined,
              child: Text(
                uiItem.description.isEmpty
                    ? 'No description available.'
                    : uiItem.description,
                style: const TextStyle(height: 1.45),
              ),
            ),
            const SizedBox(height: 18),

            _sectionCard(
              title: 'Macros (per 100g)',
              icon: Icons.local_fire_department,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      'Calories: ${uiItem.nutrients.caloriesKcal.toStringAsFixed(0)} kcal'),
                  Text(
                      'Protein: ${uiItem.nutrients.proteinG.toStringAsFixed(1)} g'),
                  Text(
                      'Carbs: ${uiItem.nutrients.carbsG.toStringAsFixed(1)} g'),
                  Text('Fat: ${uiItem.nutrients.fatG.toStringAsFixed(1)} g'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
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
                  color: Colors.red[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.redAccent, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
