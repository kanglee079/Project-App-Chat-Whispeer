import 'package:flutter/material.dart';

class AvatarWidget extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final String? fallbackText;

  const AvatarWidget({
    super.key,
    this.imageUrl,
    this.size = 40,
    this.fallbackText,
  });

  @override
  Widget build(BuildContext context) {
    // Check if imageUrl is SVG (dicebear returns SVG which Android can't decode directly)
    final isSvg = imageUrl?.contains('.svg') == true || 
                  imageUrl?.contains('dicebear') == true;
    
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
      backgroundImage: (imageUrl != null && imageUrl!.isNotEmpty && !isSvg)
          ? NetworkImage(imageUrl!)
          : null,
      onBackgroundImageError: (exception, stackTrace) {
        // Handle image loading errors
      },
      child: (imageUrl == null || imageUrl!.isEmpty || isSvg)
          ? Text(
              fallbackText ?? 'A',
              style: TextStyle(
                fontSize: size * 0.5,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            )
          : null,
    );
  }
}

