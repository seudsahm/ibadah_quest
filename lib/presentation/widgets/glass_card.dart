import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double opacity;
  final double blur;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;

  const GlassCard({
    super.key,
    required this.child,
    this.opacity = 0.2,
    this.blur = 10.0,
    this.borderRadius,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    // Default border radius
    final radius = borderRadius ?? BorderRadius.circular(AppDimens.r16);

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding ?? const EdgeInsets.all(AppDimens.p16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(opacity),
            borderRadius: radius,
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
