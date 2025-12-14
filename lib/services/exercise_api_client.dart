import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/workout_data.dart';

class ExerciseApiClient {
  final String? baseUrl;
  final String? apiKey;
  final String? apiHost;
  final http.Client _http;

  // simple in-memory cache
  static final Map<String, Map<String, dynamic>?> _detailCache = {};

  /// Invalidate cached detail for a given remote exercise id.
  void invalidateCacheForId(String id) {
    if (_detailCache.containsKey(id)) {
      _detailCache.remove(id);
      if (kDebugMode)
        debugPrint('ExerciseApiClient: invalidated cache for $id');
    }
  }

  ExerciseApiClient({http.Client? client})
      : _http = client ?? http.Client(),
        baseUrl = dotenv.env['EXERCISE_BASE_URL'],
        apiKey = dotenv.env['EXERCISE_API_KEY'],
        apiHost = dotenv.env['EXERCISE_API_HOST'];

  bool get isConfigured => (baseUrl != null &&
      baseUrl!.isNotEmpty &&
      apiKey != null &&
      apiKey!.isNotEmpty &&
      apiHost != null &&
      apiHost!.isNotEmpty);

  Map<String, String> _headers() {
    final headers = <String, String>{'Accept': 'application/json'};
    if (apiKey != null && apiKey!.isNotEmpty) {
      headers['x-rapidapi-key'] = apiKey!;
    }
    if (apiHost != null && apiHost!.isNotEmpty) {
      headers['x-rapidapi-host'] = apiHost!;
    }
    return headers;
  }

  Uri _build(String path) {
    final b = baseUrl ?? '';
    return Uri.parse(b + path);
  }

  Future<List<Map<String, dynamic>>> getExercises() async {
    if (!isConfigured) {
      if (kDebugMode)
        debugPrint('ExerciseApiClient: not configured, skipping getExercises');
      return [];
    }
    try {
      final uri = _build('/api/v1/exercises');
      final resp = await _http.get(uri, headers: _headers());
      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        if (data is List)
          return List<Map<String, dynamic>>.from(
              data.map((e) => Map<String, dynamic>.from(e)));
      } else {
        if (kDebugMode)
          debugPrint('getExercises ${resp.statusCode}: ${resp.body}');
      }
    } catch (e, st) {
      if (kDebugMode) debugPrint('getExercises error: $e\n$st');
    }
    return [];
  }

  Future<Map<String, dynamic>?> getExerciseById(String id) async {
    if (_detailCache.containsKey(id)) return _detailCache[id];
    if (!isConfigured) {
      if (kDebugMode)
        debugPrint(
            'ExerciseApiClient: not configured, skipping getExerciseById');
      return null;
    }
    try {
      final uri = _build('/api/v1/exercises/${Uri.encodeComponent(id)}');
      if (kDebugMode) debugPrint('getExerciseById: GET $uri');
      final resp = await _http.get(uri, headers: _headers());
      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        if (data is Map<String, dynamic>) {
          _detailCache[id] = data;
          return data;
        }
        if (data is List && data.isNotEmpty && data.first is Map) {
          _detailCache[id] = Map<String, dynamic>.from(data.first as Map);
          return _detailCache[id];
        }
      } else {
        if (kDebugMode)
          debugPrint('getExerciseById ${resp.statusCode}: ${resp.body}');
      }
    } catch (e, st) {
      if (kDebugMode) debugPrint('getExerciseById error: $e\n$st');
    }
    // Do not cache null results — allow retries if mapping changes or transient errors
    return null;
  }

  Future<List<Map<String, dynamic>>> searchExercises(String query) async {
    if (!isConfigured) return [];
    try {
      final uri = _build(
          '/api/v1/exercises/search?search=${Uri.encodeQueryComponent(query)}');
      final resp = await _http.get(uri, headers: _headers());
      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        if (data is Map && data['success'] == true && data['data'] is List) {
          return List<Map<String, dynamic>>.from(
              (data['data'] as List).map((e) => Map<String, dynamic>.from(e)));
        }
        if (data is List) {
          return List<Map<String, dynamic>>.from(
              data.map((e) => Map<String, dynamic>.from(e)));
        }
      } else {
        if (kDebugMode)
          debugPrint('searchExercises ${resp.statusCode}: ${resp.body}');
      }
    } catch (e, st) {
      if (kDebugMode) debugPrint('searchExercises error: $e\n$st');
    }
    return [];
  }

  String _normalize(String s) =>
      s.toLowerCase().replaceAll(RegExp(r"[^a-z0-9]"), '');

  Future<Map<String, String?>> mapLocalToRemoteIds(
      List<ExerciseItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    const cacheKey = 'exercise_remote_map_v1';
    final cached = prefs.getString(cacheKey);
    if (cached != null) {
      try {
        final decoded = json.decode(cached) as Map<String, dynamic>;
        return decoded.map(
            (k, v) => MapEntry(k, v == null || v == '' ? null : v.toString()));
      } catch (_) {}
    }

    final Map<String, String?> result = {};
    final seen = <String, String?>{}; // normalized name -> remoteId

    for (final item in items) {
      final nameNorm = _normalize(item.name);
      if (seen.containsKey(nameNorm)) continue;
      // throttle a bit to avoid rate limits
      await Future.delayed(const Duration(milliseconds: 150));
      final remoteList = await searchExercises(item.name);
      String? picked;
      for (final r in remoteList) {
        final rname = (r['name'] ?? r['exerciseName'] ?? '').toString();
        if (_normalize(rname) == nameNorm) {
          picked = (r['exerciseId'] ?? r['id'] ?? r['exercise_id'])?.toString();
          break;
        }
      }
      if (picked == null && remoteList.isNotEmpty) {
        final r0 = remoteList.first;
        picked =
            (r0['exerciseId'] ?? r0['id'] ?? r0['exercise_id'])?.toString();
      }
      seen[nameNorm] = picked;
    }

    for (final item in items) {
      final nameNorm = _normalize(item.name);
      final picked = seen[nameNorm];
      result[item.id] = picked;
    }

    // persist mapping
    prefs.setString(cacheKey, json.encode(result));

    if (kDebugMode) {
      final total = result.length;
      final matched =
          result.values.where((v) => v != null && v.isNotEmpty).length;
      final unmatched = result.entries
          .where((e) => e.value == null || e.value!.isEmpty)
          .map((e) => '${e.key}')
          .toList();
      debugPrint(
          'mapLocalToRemoteIds: total=$total matched=$matched unmatched=${unmatched.length}');
    }

    return result;
  }

  Future<List<Map<String, dynamic>>> getExercisesByBodyPart(
      String bodyPart) async {
    if (!isConfigured) return [];
    try {
      final uri =
          _build('/exercises/bodyPart/${Uri.encodeComponent(bodyPart)}');
      final resp = await _http.get(uri, headers: _headers());
      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        if (data is List)
          return List<Map<String, dynamic>>.from(
              data.map((e) => Map<String, dynamic>.from(e)));
      }
    } catch (e) {
      if (kDebugMode) debugPrint('getExercisesByBodyPart error: $e');
    }
    return [];
  }

  Future<List<Map<String, dynamic>>> getExercisesByEquipment(
      String equipment) async {
    if (!isConfigured) return [];
    try {
      final uri =
          _build('/exercises/equipment/${Uri.encodeComponent(equipment)}');
      final resp = await _http.get(uri, headers: _headers());
      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        if (data is List)
          return List<Map<String, dynamic>>.from(
              data.map((e) => Map<String, dynamic>.from(e)));
      }
    } catch (e) {
      if (kDebugMode) debugPrint('getExercisesByEquipment error: $e');
    }
    return [];
  }

  Future<List<Map<String, dynamic>>> getExercisesByMuscle(String muscle) async {
    if (!isConfigured) return [];
    try {
      final uri = _build('/exercises/target/${Uri.encodeComponent(muscle)}');
      final resp = await _http.get(uri, headers: _headers());
      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        if (data is List)
          return List<Map<String, dynamic>>.from(
              data.map((e) => Map<String, dynamic>.from(e)));
      }
    } catch (e) {
      if (kDebugMode) debugPrint('getExercisesByMuscle error: $e');
    }
    return [];
  }
}
