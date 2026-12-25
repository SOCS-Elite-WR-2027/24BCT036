import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../core/utils/date_formatter.dart';
import '../models/damage_photo.dart';

/// Decodes base64 image data safely (sample and captured photos).
ImageProvider decodeDamageImage(String dataBase64) {
  final cleaned = dataBase64.contains(',')
      ? dataBase64.substring(dataBase64.indexOf(',') + 1)
      : dataBase64;
  return MemoryImage(base64Decode(cleaned));
}

class PhotoThumbnailStrip extends StatelessWidget {
  const PhotoThumbnailStrip({
    super.key,
    required this.photos,
    this.onAdd,
    this.onTap,
    this.onRemove,
    this.emptyHint,
  });

  final List<DamagePhoto> photos;
  final VoidCallback? onAdd;
  final ValueChanged<DamagePhoto>? onTap;
  final ValueChanged<DamagePhoto>? onRemove;
  final String? emptyHint;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final photo in photos)
          SizedBox(
            width: 84,
            height: 84,
            child: Stack(
              children: [
                Material(
                  clipBehavior: Clip.antiAlias,
                  borderRadius: BorderRadius.circular(12),
                  color: scheme.surfaceContainerHighest,
                  child: InkWell(
                    onTap: onTap == null ? null : () => onTap!(photo),
                    child: Image(
                      image: decodeDamageImage(photo.dataBase64),
                      width: 84,
                      height: 84,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const Center(
                        child: Icon(Icons.broken_image_outlined),
                      ),
                    ),
                  ),
                ),
                if (onRemove != null)
                  Positioned(
                    top: 2,
                    right: 2,
                    child: InkWell(
                      onTap: () => onRemove!(photo),
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.65),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close, size: 14, color: Colors.white),
                      ),
                    ),
                  ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    color: Colors.black.withValues(alpha: 0.55),
                    child: Text(
                      formatDate(photo.capturedAt),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (onAdd != null)
          SizedBox(
            width: 84,
            height: 84,
            child: OutlinedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add_a_photo_outlined, size: 18),
              label: const Text('Add', style: TextStyle(fontSize: 11)),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.zero,
                side: BorderSide(color: scheme.outline, style: BorderStyle.solid),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        if (photos.isEmpty && onAdd == null && emptyHint != null)
          Text(
            emptyHint!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
          ),
      ],
    );
  }
}
