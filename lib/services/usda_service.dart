import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../data/nutrition_data.dart';

const String _usdaKey = String.fromEnvironment('USDA_API_KEY');

class USDAService {
  static const _base = 'https://api.nal.usda.gov/fdc/v1';

  Future<List<FoodItem>> searchFoods(String query, {int pageSize = 10}) async {
    if (_usdaKey.isEmpty) throw Exception('USDA_API_KEY not provided');
    final uri = Uri.parse(
        '$_base/foods/search?api_key=$_usdaKey&query=${Uri.encodeQueryComponent(query)}&pageSize=$pageSize');
    final resp = await http.get(uri).timeout(const Duration(seconds: 15));
    if (resp.statusCode != 200)
      throw Exception('USDA search failed: ${resp.statusCode}');
    final json = jsonDecode(resp.body) as Map<String, dynamic>;
    final foods = <FoodItem>[];
    final list = json['foods'] as List<dynamic>? ?? [];
    for (final f in list) {
      final map = f as Map<String, dynamic>;
      final fdcId = map['fdcId'] as int?;
      final name = (map['description'] ??
          map['lowercaseDescription'] ??
          map['description'] ??
          '') as String;
      final foodCategory = (map['foodCategory'] ?? '') as String;
      foods.add(FoodItem(
        id: 'fdc_${fdcId ?? name.hashCode}',
        name: name,
        imageUrl: '',
        description: foodCategory,
        fdcId: fdcId,
      ));
    }
    return foods;
  }

  Future<FoodItem> getFoodDetails(int fdcId) async {
    if (_usdaKey.isEmpty) throw Exception('USDA_API_KEY not provided');
    final uri = Uri.parse('$_base/food/$fdcId?api_key=$_usdaKey');
    final resp = await http.get(uri).timeout(const Duration(seconds: 15));
    if (resp.statusCode != 200)
      throw Exception('USDA details failed: ${resp.statusCode}');
    final map = jsonDecode(resp.body) as Map<String, dynamic>;
    final name =
        (map['description'] ?? map['lowercaseDescription'] ?? '') as String;
    final foodCategory = (map['foodCategory'] ?? '') as String;
    double calories = 0, protein = 0, carbs = 0, fat = 0;
    final nutrients = map['foodNutrients'] as List<dynamic>? ??
        map['foodNutrients'] as List<dynamic>? ??
        [];
    for (final n in nutrients) {
      final nm = (n['nutrientName'] ?? '') as String;
      final val = (n['value'] is num)
          ? (n['value'] as num).toDouble()
          : double.tryParse('${n['value']}') ?? 0;
      final lower = nm.toLowerCase();
      if (lower.contains('energy')) calories = val;
      if (lower.contains('protein')) protein = val;
      if (lower.contains('total lipid') || lower.contains('fat')) fat = val;
      if (lower.contains('carbohydrate') ||
          lower.contains('carbohydrate, by difference')) carbs = val;
    }
    return FoodItem(
      id: 'fdc_$fdcId',
      name: name,
      imageUrl: '',
      description: foodCategory,
      fdcId: fdcId,
      nutrients: FoodNutrients(
        caloriesKcal: calories,
        proteinG: protein,
        carbsG: carbs,
        fatG: fat,
      ),
    );
  }
}
