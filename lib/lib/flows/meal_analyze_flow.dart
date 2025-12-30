import 'dart:convert';
import 'dart:io';

import '../models/gemini_meal_result.dart';
import '../services/daily_progress_service.dart';

class MealAnalyzeFlow {
  final DailyProgressService _service;

  MealAnalyzeFlow(this._service);

  Future<void> handle({
    required File imageFile,
    required GeminiMealResult geminiResult,
    required String analysisText,
  }) async {
    final dayKey = DailyProgressService.todayKey();

    // ✅ Foto -> base64
    final bytes = await imageFile.readAsBytes();
    final base64Image = base64Encode(bytes);

    // ✅ Firestore'a yaz
    await _service.addMealBase64(
      dayKey: dayKey,
      foodName: geminiResult.foodName,
      calories: geminiResult.calories,
      protein: geminiResult.protein,
      carbs: geminiResult.carbs,
      fat: geminiResult.fat,
      base64Image: base64Image,
      analysisText: analysisText,
    );
  }
}
