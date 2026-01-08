import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/features/streaks/data/models/streak_entity.dart';
import 'package:ibadah_quest/features/streaks/logic/streak_service.dart';

/// Reusable streak badge widget that can be used anywhere
class StreakBadge extends ConsumerWidget {
  final StreakType type;
  final bool showLabel;
  final double size;

  const StreakBadge({
    super.key,
    required this.type,
    this.showLabel = true,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streaksAsync = ref.watch(streakServiceProvider);

    return streaksAsync.when(
      data: (streaks) {
        final streak = streaks[type];
        if (streak == null || streak.currentStreak == 0) {
          return const SizedBox.shrink();
        }

        final color = _getStreakColor(streak.currentStreak);
        final isGlowing = streak.currentStreak >= 7;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color, width: 1.5),
            boxShadow: isGlowing
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 1,
                    )
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.local_fire_department, color: color, size: size),
              const SizedBox(width: 4),
              Text(
                '${streak.currentStreak}',
                style: GoogleFonts.outfit(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: size * 0.7,
                ),
              ),
              if (showLabel) ...[
                const SizedBox(width: 4),
                Text(
                  'day${streak.currentStreak > 1 ? 's' : ''}',
                  style: GoogleFonts.outfit(
                    color: color,
                    fontSize: size * 0.5,
                  ),
                ),
              ],
            ],
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  Color _getStreakColor(int days) {
    if (days >= 365) return const Color(0xFFFFD700); // Gold with sparkles
    if (days >= 100) return const Color(0xFF3B82F6); // Blue
    if (days >= 30) return const Color(0xFF8B5CF6); // Purple
    if (days >= 7) return const Color(0xFFEF4444); // Red
    return const Color(0xFFF59E0B); // Orange
  }
}
