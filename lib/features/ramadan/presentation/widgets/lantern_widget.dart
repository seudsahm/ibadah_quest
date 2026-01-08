import 'package:flutter/material.dart';
import 'package:ibadah_quest/core/theme/ramadan/noor_ramadan_palette.dart';

/// An animated hanging lantern (Fanoos)
class LanternWidget extends StatefulWidget {
  final double width;
  final Duration swingDuration;
  final double stringLength;

  const LanternWidget({
    super.key,
    this.width = 60,
    this.swingDuration = const Duration(seconds: 4),
    this.stringLength = 100,
  });

  @override
  State<LanternWidget> createState() => _LanternWidgetState();
}

class _LanternWidgetState extends State<LanternWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _swingAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.swingDuration,
    )..repeat(reverse: true);

    _swingAnimation = Tween<double>(begin: -0.05, end: 0.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _swingAnimation,
      builder: (context, child) {
        return Transform.rotate(
          angle: _swingAnimation.value,
          alignment: Alignment.topCenter,
          child: child,
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // The String
          Container(
            width: 2,
            height: widget.stringLength,
            color: NoorRamadanPalette.lanternGold.withOpacity(0.5),
          ),

          // The Lantern Body
          SizedBox(
            width: widget.width,
            height: widget.width * 1.6,
            child: CustomPaint(
              painter: _LanternPainter(),
              child: Center(
                // The Inner Glow (Light Source)
                child: Container(
                  width: widget.width * 0.4,
                  height: widget.width * 0.4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: NoorRamadanPalette.lanternGlow.withOpacity(0.6),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    final paint = Paint()
      ..color = NoorRamadanPalette.lanternGold
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = const Color(0xFFB8860B) // Dark Goldenrod
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();

    // Top Ring
    path.addOval(
        Rect.fromCircle(center: Offset(cx, h * 0.05), radius: w * 0.1));

    // Top Cone
    path.moveTo(cx - w * 0.25, h * 0.2);
    path.lineTo(cx + w * 0.25, h * 0.2);
    path.lineTo(cx, h * 0.05);
    path.close();

    // Main Body (Hexagon-ish shape)
    final bodyPath = Path();
    bodyPath.moveTo(cx - w * 0.25, h * 0.2);
    bodyPath.lineTo(cx + w * 0.25, h * 0.2);
    bodyPath.lineTo(cx + w * 0.4, h * 0.4);
    bodyPath.lineTo(cx + w * 0.2, h * 0.8);
    bodyPath.lineTo(cx - w * 0.2, h * 0.8);
    bodyPath.lineTo(cx - w * 0.4, h * 0.4);
    bodyPath.close();

    // Bottom Detail
    final bottomPath = Path();
    bottomPath.moveTo(cx - w * 0.2, h * 0.8);
    bottomPath.lineTo(cx + w * 0.2, h * 0.8);
    bottomPath.lineTo(cx, h);
    bottomPath.close();

    // Draw Glass Windows (Inside body)
    final glassPath = Path();
    glassPath.moveTo(cx - w * 0.2, h * 0.25);
    glassPath.lineTo(cx + w * 0.2, h * 0.25);
    glassPath.lineTo(cx + w * 0.3, h * 0.4);
    glassPath.lineTo(cx + w * 0.15, h * 0.75);
    glassPath.lineTo(cx - w * 0.15, h * 0.75);
    glassPath.lineTo(cx - w * 0.3, h * 0.4);
    glassPath.close();

    final glassPaint = Paint()
      ..color = NoorRamadanPalette.lanternGlow.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    // Execute Draws
    canvas.drawPath(path, paint);
    canvas.drawPath(path, outlinePaint);

    canvas.drawPath(bodyPath, paint);
    canvas.drawPath(bodyPath, outlinePaint);

    canvas.drawPath(glassPath, glassPaint);

    canvas.drawPath(bottomPath, paint);
    canvas.drawPath(bottomPath, outlinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
