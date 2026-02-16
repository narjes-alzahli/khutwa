import 'package:flutter/material.dart';
import 'package:khutwa/core/theme/app_theme.dart';

/// Subtle app-wide background inspired by Figma design.
/// Uses a soft desert-sand gradient; replace [image] when you have a texture asset.
class AppBackground extends StatelessWidget {
  const AppBackground({
    super.key,
    required this.child,
    this.image,
  });

  final Widget child;
  /// Optional background image (e.g. desert sand texture). Shown under gradient overlay.
  final ImageProvider? image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Optional texture image with overlay for readability
        if (image != null)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: image!,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        if (image != null)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.pearlWhite.withOpacity(0.85),
                    AppTheme.desertSand.withOpacity(0.9),
                  ],
                ),
              ),
            ),
          ),
        // Fallback: subtle gradient when no image (desert sand feel)
        if (image == null)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.pearlWhite,
                    AppTheme.desertSand,
                    AppTheme.desertSand,
                    AppTheme.roseGold.withOpacity(0.15),
                  ],
                  stops: const [0.0, 0.3, 0.7, 1.0],
                ),
              ),
            ),
          ),
        child,
      ],
    );
  }
}
