import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'dart:io' show File;
import 'dart:typed_data';

/// Cross-platform image widget that works on both web and native platforms
class CrossPlatformImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final Uint8List? bytes; // For web platform

  const CrossPlatformImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit,
    this.bytes,
  });

  @override
  Widget build(BuildContext context) {
    // Web platform: use bytes if available, otherwise show placeholder
    if (kIsWeb) {
      if (bytes != null) {
        return Image.memory(bytes!, width: width, height: height, fit: fit);
      }
      // On web without bytes, show placeholder
      return Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.image, size: 48, color: Colors.grey),
              SizedBox(height: 8),
              Text('Image preview', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      );
    }

    // Native platforms: use Image.file
    return Image.file(
      File(path),
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: Colors.grey[300],
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.image, size: 48, color: Colors.grey),
                SizedBox(height: 8),
                Text('Image not found', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        );
      },
    );
  }
}
