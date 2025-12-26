import 'package:flutter/material.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';

class MosqueProgressIndicator extends StatefulWidget {
  final double progress; // 0.0 to 1.0
  final double height;
  final Color filledColor;
  final Color emptyColor;

  const MosqueProgressIndicator({
    super.key,
    required this.progress,
    this.height = 100,
    this.filledColor = Colors.amber,
    this.emptyColor = Colors.white12,
  });

  @override
  State<MosqueProgressIndicator> createState() =>
      _MosqueProgressIndicatorState();
}

class _MosqueProgressIndicatorState extends State<MosqueProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _animation = Tween<double>(begin: 0, end: widget.progress).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant MosqueProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _animation =
          Tween<double>(begin: oldWidget.progress, end: widget.progress)
              .animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          size: Size(double.infinity, widget.height),
          painter: _MosquePainter(
            progress: _animation.value,
            filledColor: widget.filledColor,
            emptyColor: widget.emptyColor,
          ),
        );
      },
    );
  }
}

class _MosquePainter extends CustomPainter {
  final double progress;
  final Color filledColor;
  final Color emptyColor;

  _MosquePainter({
    required this.progress,
    required this.filledColor,
    required this.emptyColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Define Mosque Path
    // Simple silhouette: Dome center, two minarets sides, base
    final path = Path();

    final baseH = h * 0.3; // Base height is bottom 30%
    final domeW = w * 0.4;
    final minaretW = w * 0.1;

    // Base
    path.moveTo(0, h);
    path.lineTo(w, h);
    path.lineTo(w, h - baseH);
    path.lineTo(0, h - baseH);
    path.close();

    // Dome (Center)
    // Arc from left of dome to right of dome
    final domeRect =
        Rect.fromLTWH((w - domeW) / 2, h - baseH - (domeW / 2), domeW, domeW);
    path.addArc(domeRect, 3.14, 3.14); // Half circle

    // Minarets
    // Left
    final minaretH = h * 0.8;
    path.addRect(Rect.fromLTWH(w * 0.1, h - minaretH, minaretW, minaretH));
    // Minaret Top (Triangle)
    final topH = h * 0.1;
    path.moveTo(w * 0.1, h - minaretH);
    path.lineTo(w * 0.1 + minaretW, h - minaretH);
    path.lineTo(w * 0.1 + (minaretW / 2), h - minaretH - topH);
    path.close();

    // Right
    path.addRect(
        Rect.fromLTWH(w * 0.9 - minaretW, h - minaretH, minaretW, minaretH));
    path.moveTo(w * 0.9 - minaretW, h - minaretH);
    path.lineTo(w * 0.9, h - minaretH);
    path.lineTo(w * 0.9 - (minaretW / 2), h - minaretH - topH);
    path.close();

    // Draw Empty (Background)
    final paintEmpty = Paint()
      ..color = emptyColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, paintEmpty);

    // Draw Filled (Clipped)
    final paintFilled = Paint()
      ..color = filledColor
      ..style = PaintingStyle.fill;

    final fillHeight = h * progress;
    final fillRect = Rect.fromLTWH(0, h - fillHeight, w, fillHeight);

    canvas.save();
    canvas.clipRect(fillRect);
    canvas.drawPath(path, paintFilled);
    canvas.restore();

    // Optional: Draw Outline
    final paintOutline = Paint()
      ..color = Colors.white24
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawPath(path, paintOutline);
  }

  @override
  bool shouldRepaint(covariant _MosquePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.filledColor != filledColor ||
        oldDelegate.emptyColor != emptyColor;
  }
}
