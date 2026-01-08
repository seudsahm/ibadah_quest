import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:ibadah_quest/core/theme/ramadan/noor_ramadan_palette.dart';

/// A premium animated background for Ramadan Mode.
/// Features:
/// 1. Deep Midnight Gradient
/// 2. Twinkling Stars (Procedural)
/// 3. Subtle Moon Glow (Optional)
class RamadanBackground extends StatefulWidget {
  final Widget? child;

  const RamadanBackground({super.key, this.child});

  @override
  State<RamadanBackground> createState() => _RamadanBackgroundState();
}

class _RamadanBackgroundState extends State<RamadanBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Star> _stars = [];
  final int _starCount = 60;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10), // Long cycle for twinkling
    )..repeat();

    // Generate stars
    final random = math.Random();
    for (int i = 0; i < _starCount; i++) {
      _stars.add(_Star(
        x: random.nextDouble(),
        y: random.nextDouble(),
        size: random.nextDouble() * 2 + 1, // 1.0 to 3.0
        opacitySpeed: random.nextDouble() * 2 + 1, // Varied twinkling speed
        offset: random.nextDouble() * 2 * math.pi,
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. Base Gradient
        Container(
          decoration: const BoxDecoration(
            gradient: NoorRamadanPalette.coreGradient,
          ),
        ),

        // 2. Animated Stars
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: _StarPainter(_stars, _controller.value),
              size: Size.infinite,
            );
          },
        ),

        // 3. Child Content (if any)
        if (widget.child != null) widget.child!,
      ],
    );
  }
}

class _Star {
  final double x; // 0.0 to 1.0
  final double y; // 0.0 to 1.0
  final double size;
  final double opacitySpeed;
  final double offset;

  _Star({
    required this.x,
    required this.y,
    required this.size,
    required this.opacitySpeed,
    required this.offset,
  });
}

class _StarPainter extends CustomPainter {
  final List<_Star> stars;
  final double animationValue;

  _StarPainter(this.stars, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (var star in stars) {
      // Calculate twinkling opacity using sine wave
      final t =
          (animationValue * 2 * math.pi * star.opacitySpeed) + star.offset;
      final opacity = 0.4 + 0.6 * math.sin(t); // 0.4 to 1.0 range
      final clampedOpacity = opacity.clamp(0.0, 1.0);

      final dx = star.x * size.width;
      final dy = star.y * size.height;
      final center = Offset(dx, dy);

      // 1. Soft Core Glow (Radial Gradient) - Replaces hard circle
      final radius = star.size * 1.5;
      final glowPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withOpacity(clampedOpacity),
            Colors.white.withOpacity(0.0),
          ],
          stops: const [0.1, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: radius));

      canvas.drawCircle(center, radius, glowPaint);

      // 2. The "Flare" (Cross shape) for larger/brighter stars
      if (star.size > 2.0 && clampedOpacity > 0.8) {
        final flarePaint = Paint()
          ..color = Colors.white.withOpacity(clampedOpacity * 0.8)
          ..strokeWidth = 1.0
          ..style = PaintingStyle.stroke;

        final flareLen = star.size * 2.5;
        // Horizontal
        canvas.drawLine(center.translate(-flareLen, 0),
            center.translate(flareLen, 0), flarePaint);
        // Vertical
        canvas.drawLine(center.translate(0, -flareLen),
            center.translate(0, flareLen), flarePaint);
      }

      // 3. Tiny crisp white core
      canvas.drawCircle(center, star.size * 0.3,
          Paint()..color = Colors.white.withOpacity(clampedOpacity));
    }
  }

  @override
  bool shouldRepaint(covariant _StarPainter oldDelegate) => true;
}
