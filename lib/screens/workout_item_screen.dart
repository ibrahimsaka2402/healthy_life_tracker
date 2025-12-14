import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../data/workout_data.dart';
import '../services/exercise_api_client.dart';
import '../widgets/exercise_video_player.dart';

class WorkoutItemScreen extends StatefulWidget {
  final ExerciseItem item;
  const WorkoutItemScreen({super.key, required this.item});

  @override
  State<WorkoutItemScreen> createState() => _WorkoutItemScreenState();
}

class _WorkoutItemScreenState extends State<WorkoutItemScreen> {
  final ExerciseApiClient _client = ExerciseApiClient();
  Map<String, dynamic>? _detail;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _fetchDetail();
  }

  Future<void> _fetchDetail() async {
    // If there's no mapped remoteId, skip the remote call and show local-only UI.
    if (widget.item.remoteId == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content:
                Text('No remote ID mapped — showing local exercise details.')));
      });
      return;
    }

    // Debug: show both local id and mapped remoteId being used for fetch
    if (kDebugMode) {
      debugPrint(
          'WorkoutItemScreen: fetching details for local id=${widget.item.id} remoteId=${widget.item.remoteId}');
    }

    // Invalidate any stale cache for this remote id (e.g., was null before)
    if (widget.item.remoteId != null) {
      _client.invalidateCacheForId(widget.item.remoteId!);
    }
    if (!_client.isConfigured) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Exercise API not configured — showing local data')));
      });
      return;
    }

    setState(() => _loading = true);
    try {
      final data = await _client.getExerciseById(widget.item.remoteId!);
      if (data == null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('No remote details found for this exercise.')));
        });
      }
      setState(() => _detail = data);
    } catch (e) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Error fetching exercise details.')));
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _buildInfoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Flexible(child: Text(value ?? '—')),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.only(top: 12.0, bottom: 6.0),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      );

  Widget _buildChips(List<String> items) => Wrap(
        spacing: 8,
        runSpacing: 6,
        children: items
            .map((t) => Chip(
                  label: Text(t, style: const TextStyle(fontSize: 12)),
                ))
            .toList(),
      );

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final bodyPart = _detail != null
        ? (_detail!['bodyPart'] ?? _detail!['body_part'] ?? item.bodyPart)
        : item.bodyPart;
    final target = _detail != null
        ? (_detail!['target'] ?? _detail!['muscle'] ?? item.muscle)
        : item.muscle;
    final equipment = _detail != null
        ? (_detail!['equipment'] ?? item.equipment)
        : item.equipment;
    final instructions = _detail != null
        ? (_detail!['instructions'] ?? _detail!['steps'] ?? [])
        : item.instructions;
    final gifUrl = _detail != null
        ? (_detail!['gifUrl'] ??
            _detail!['gif_url'] ??
            _detail!['gifUrl'] ??
            item.gifUrl)
        : item.gifUrl;

    // prefer explicit videoUrl field from remote; fallback to extracting from description or gifUrl if it's an mp4
    String? videoUrl;
    if (_detail != null) {
      final v =
          (_detail!['videoUrl'] ?? _detail!['video_url'] ?? _detail!['video'])
              ?.toString();
      if (v != null && v.isNotEmpty) videoUrl = v;
    }

    // If not found, try to parse `Video: <url>` from description text
    String descriptionRaw = _detail != null
        ? (_detail!['overview'] ?? item.description).toString()
        : item.description;
    final videoRegex = RegExp(r'Video:\s*(https?://\S+)', caseSensitive: false);
    final m = videoRegex.firstMatch(descriptionRaw);
    if (m != null && (videoUrl == null || videoUrl.isEmpty)) {
      videoUrl = m.group(1);
      // remove the Video: line from description for display
      descriptionRaw = descriptionRaw.replaceAll(m.group(0)!, '').trim();
    }

    // If still not found, and gifUrl looks like an mp4, use it
    if ((videoUrl == null || videoUrl.isEmpty) &&
        gifUrl != null &&
        gifUrl.endsWith('.mp4')) {
      videoUrl = gifUrl;
    }

    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Hero image removed as requested — video (if available) appears here.
                // Embedded video: place directly under the main hero image
                if (videoUrl != null && videoUrl.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: ExerciseVideoPlayer(videoUrl: videoUrl),
                  ),
                ],
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      if (bodyPart != null)
                        _buildInfoRow('Body Part', bodyPart),
                      if (target != null) _buildInfoRow('Target', target),
                      if (equipment != null)
                        _buildInfoRow('Equipment', equipment),
                      const SizedBox(height: 12),
                      const Text('Description',
                          style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text(descriptionRaw.isEmpty
                          ? 'No description yet.'
                          : descriptionRaw),

                      // Keywords (from remote if available)
                      if (_detail != null && _detail!['keywords'] is List)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionTitle('Keywords'),
                            _buildChips(
                                List<String>.from(_detail!['keywords'])),
                          ],
                        ),
                      const SizedBox(height: 20),
                      // Tips and Variations: prefer remote fields, fallback to parsing instructions
                      Builder(builder: (_) {
                        final tips = <String>[];
                        final variations = <String>[];
                        if (_detail != null) {
                          if (_detail!['exerciseTips'] is List) {
                            tips.addAll(
                                List<String>.from(_detail!['exerciseTips']));
                          }
                          if (_detail!['variations'] is List) {
                            variations.addAll(
                                List<String>.from(_detail!['variations']));
                          }
                        }
                        // fallback: parse local instructions for TIP: and VARIATION:
                        if (tips.isEmpty || variations.isEmpty) {
                          final list = item.instructions ?? [];
                          for (final s in list) {
                            if (s.startsWith('TIP:') || s.startsWith('TIP')) {
                              tips.add(s
                                  .replaceFirst(
                                      RegExp(r'^TIP:?', caseSensitive: false),
                                      '')
                                  .trim());
                            }
                            if (s.startsWith('VARIATION:') ||
                                s.startsWith('VARIATION')) {
                              variations.add(s
                                  .replaceFirst(
                                      RegExp(r'^VARIATION:?',
                                          caseSensitive: false),
                                      '')
                                  .trim());
                            }
                          }
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (tips.isNotEmpty) ...[
                              _sectionTitle('Tips'),
                              ...tips.map((t) => Padding(
                                    padding: const EdgeInsets.only(bottom: 6.0),
                                    child: Text('• ${t.toString()}'),
                                  )),
                              const SizedBox(height: 12),
                            ],
                            if (variations.isNotEmpty) ...[
                              _sectionTitle('Variations'),
                              ...variations.map((v) => Padding(
                                    padding: const EdgeInsets.only(bottom: 6.0),
                                    child: Text('• ${v.toString()}'),
                                  )),
                              const SizedBox(height: 12),
                            ],
                          ],
                        );
                      }),
                      if (instructions != null &&
                          instructions is List &&
                          instructions.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Instructions',
                                style: TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 8),
                            ...instructions.map<Widget>((s) => Padding(
                                  padding: const EdgeInsets.only(bottom: 6.0),
                                  child: Text('• ${s.toString()}'),
                                )),
                          ],
                        ),
                    ],
                  ),
                )
              ],
            ),
          ),
          if (_loading)
            const Positioned.fill(
              child: ColoredBox(
                color: Color(0x88000000),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
        ],
      ),
    );
  }
}
