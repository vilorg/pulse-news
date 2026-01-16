import 'package:flutter/material.dart';

class NewsBackground extends StatelessWidget {
  const NewsBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              scheme.primaryContainer.withOpacity(0.7),
              scheme.surface,
              scheme.secondaryContainer.withOpacity(0.4),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -60,
              right: -40,
              child: _GlowBlob(color: scheme.primary.withOpacity(0.12)),
            ),
            Positioned(
              bottom: -80,
              left: -20,
              child: _GlowBlob(color: scheme.secondary.withOpacity(0.14)),
            ),
            Positioned(
              top: 120,
              left: -30,
              child: _GlowBlob(size: 140, color: scheme.tertiary.withOpacity(0.1)),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({required this.color, this.size = 180});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
