import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class ExerciseVideoPlayer extends StatefulWidget {
  final String? videoUrl;
  final double aspectRatio;
  const ExerciseVideoPlayer(
      {Key? key, required this.videoUrl, this.aspectRatio = 16 / 9})
      : super(key: key);

  @override
  State<ExerciseVideoPlayer> createState() => _ExerciseVideoPlayerState();
}

class _ExerciseVideoPlayerState extends State<ExerciseVideoPlayer> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  bool _initializing = false;
  String? _lastUrl;

  @override
  void didUpdateWidget(covariant ExerciseVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.videoUrl != oldWidget.videoUrl) {
      _disposeControllers();
      _initialize();
    }
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final url = widget.videoUrl;
    if (url == null || url.trim().isEmpty) return;
    _lastUrl = url;
    _initializing = true;
    setState(() {});
    try {
      _videoController = VideoPlayerController.networkUrl(Uri.parse(url));
      await _videoController!.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoController!,
        autoPlay: false,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
      );
    } catch (e) {
      // ignore errors — show a fallback UI
      _disposeControllers();
    } finally {
      _initializing = false;
      if (mounted) setState(() {});
    }
  }

  void _disposeControllers() {
    try {
      _chewieController?.dispose();
    } catch (_) {}
    try {
      _videoController?.dispose();
    } catch (_) {}
    _chewieController = null;
    _videoController = null;
  }

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final url = widget.videoUrl;
    if (url == null || url.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    if (_initializing) {
      return SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_chewieController != null &&
        _videoController != null &&
        _videoController!.value.isInitialized) {
      return AspectRatio(
        aspectRatio: widget.aspectRatio,
        child: Chewie(controller: _chewieController!),
      );
    }
    // fallback: show a placeholder with the URL
    return SizedBox(
      height: 120,
      child: Center(child: Text('Video available: ${url}')),
    );
  }
}
