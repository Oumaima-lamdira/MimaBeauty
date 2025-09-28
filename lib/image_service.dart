import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image/image.dart' as img;
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ImageService {
  static final ImageService _instance = ImageService._internal();
  factory ImageService() => _instance;
  ImageService._internal();

  // Cache for optimized images
  final Map<String, String> _optimizedImageCache = {};

  // Preload images
  Future<void> preloadImages(BuildContext context, List<String> imagePaths) async {
    for (final path in imagePaths) {
      await precacheImage(AssetImage(path), context);
    }
  }

  // Get optimized image
  Widget getOptimizedImage(
    String imagePath, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    return CachedNetworkImage(
      imageUrl: imagePath,
      placeholder: (context, url) => Container(
        color: Colors.grey[200],
        child: Center(child: CircularProgressIndicator()),
      ),
      errorWidget: (context, url, error) => Icon(Icons.error),
      width: width,
      height: height,
      fit: fit,
      memCacheHeight: height?.toInt(),
      memCacheWidth: width?.toInt(),
    );
  }

  // Optimize image size
  Future<String> optimizeImage(String imagePath) async {
    if (_optimizedImageCache.containsKey(imagePath)) {
      return _optimizedImageCache[imagePath]!;
    }

    final bytes = await File(imagePath).readAsBytes();
    final image = img.decodeImage(bytes);
    
    if (image == null) return imagePath;

    // Resize image to a maximum of 800x800 while maintaining aspect ratio
    final resizedImage = img.copyResize(
      image,
      width: 800,
      height: 800,
    );

    final optimizedBytes = img.encodeJpg(resizedImage, quality: 85);
    
    final tempDir = await getTemporaryDirectory();
    final optimizedPath = '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';
    await File(optimizedPath).writeAsBytes(optimizedBytes);
    
    _optimizedImageCache[imagePath] = optimizedPath;
    return optimizedPath;
  }
} 