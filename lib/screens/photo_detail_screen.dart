import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/photo.dart';

class PhotoDetailScreen extends StatelessWidget {
  const PhotoDetailScreen({super.key, required this.photo});

  final Photo photo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final h = photo.width == 0 ? 800 : (1200 * photo.height ~/ photo.width);

    return Scaffold(
      appBar: AppBar(title: Text(photo.author)),
      body: Column(
        children: [
          Expanded(
            child: Hero(
              tag: 'photo-${photo.id}',
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: CachedNetworkImage(
                  imageUrl: photo.resized(1200, h),
                  fit: BoxFit.contain,
                  width: double.infinity,
                  placeholder: (_, __) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (_, __, ___) => const Center(
                    child: Icon(Icons.broken_image_outlined, size: 48),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.person_outline),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(photo.author, style: theme.textTheme.titleMedium),
                        Text(
                          '${photo.width} × ${photo.height}  •  ID ${photo.id}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
