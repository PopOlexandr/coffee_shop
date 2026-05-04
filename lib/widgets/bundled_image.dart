import 'package:flutter/material.dart';

class BundledImage extends StatelessWidget {
  const BundledImage(
    this.assetPath, {
    super.key,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.alignment = Alignment.center,
  });

  final String assetPath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: fit,
      width: width,
      height: height,
      alignment: alignment,
      gaplessPlayback: true,
      filterQuality: FilterQuality.medium,
      errorBuilder: (context, error, stackTrace) {
        debugPrint('BundledImage failed: $assetPath — $error');
        return ColoredBox(
          color: const Color(0xFF252830),
          child: Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              color: Colors.grey.shade600,
              size: height != null && height! < 100 ? 28 : 48,
            ),
          ),
        );
      },
    );
  }
}
