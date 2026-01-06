import 'dart:io';
import 'package:flutter/material.dart';

class LocalCachedImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final Widget? errorWidget;
  final double? width;
  final double? height;

  const LocalCachedImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.errorWidget,
    this.width,
    this.height,
  });

  bool _isRemoteUrl(String s) {
    final u = s.toLowerCase();
    return u.startsWith('http://') || u.startsWith('https://');
  }

  bool _isVideoUrl(String s) {
    final u = s.toLowerCase();
    return u.endsWith('.mp4') || u.endsWith('.mov') || u.endsWith('.mkv');
  }

  @override
  Widget build(BuildContext context) {
    final s = url.trim();

    Widget fallback() =>
        errorWidget ??
        const Center(
            child: Icon(Icons.image_not_supported, color: Colors.black54));

    if (s.isEmpty) return fallback();

    // VIDEO gelirse Image ile göstermeye çalışma
    if (_isVideoUrl(s)) return fallback();

    // Local file path geldiyse
    if (!_isRemoteUrl(s)) {
      final f = File(s);
      if (!f.existsSync()) return fallback();
      return Image.file(
        f,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => fallback(),
      );
    }

    // Remote image
    return Image.network(
      s,
      width: width,
      height: height,
      fit: fit,
      // loading
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      // error
      errorBuilder: (context, error, stackTrace) => fallback(),
    );
  }
}
