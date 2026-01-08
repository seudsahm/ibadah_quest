import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/living_parchment_theme.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';

// Feature Modules Imports
import 'package:ibadah_quest/features/quests/presentation/screens/dua_screen.dart';
import 'package:ibadah_quest/features/social/presentation/screens/duel_hub_screen.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/learning_hub_screen.dart';
import 'package:ibadah_quest/features/nafs/presentation/screens/nafs_battle_screen.dart';
import 'package:ibadah_quest/features/nafs/logic/nafs_battle_service.dart';
import 'package:ibadah_quest/features/dhikr/presentation/screens/adhkar_screen.dart';
import 'package:ibadah_quest/features/dhikr/presentation/screens/tasbeeh_screen.dart';
import 'package:ibadah_quest/core/services/qaylulah_service.dart';
import 'package:ibadah_quest/features/knowledge/presentation/screens/seerah_screen.dart';
import 'package:ibadah_quest/features/wellness/presentation/screens/tahajjud_screen.dart';
import 'package:ibadah_quest/features/wellness/presentation/screens/sleep_sunnah_screen.dart';

class MihrabGrid extends ConsumerWidget {
  const MihrabGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = LivingParchmentTheme.day();
    // Providing a bit more vertical spacing for the "stunning" look

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Row(
            children: [
              Icon(Icons.widgets_outlined,
                  color: theme.inkColor.withOpacity(0.5), size: 18),
              const SizedBox(width: 8),
              Text("Sacred Tools",
                  style: theme.hadithTextStyle.copyWith(
                    fontSize: 20,
                    color: theme.inkColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  )),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: [
            // --- ROW 1: Essentials ---
            _MihrabJewelItem(
              label: "Al-Quran",
              icon: Icons.menu_book_rounded, // Rounded icons look better
              baseColor: const Color(0xFF10B981), // Emerald
              accentColor: const Color(0xFFD1FAE5),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Use the Quran Tab below!")));
              },
            ),
            _MihrabJewelItem(
              label: "Duas",
              icon: Icons.volunteer_activism_rounded,
              baseColor: const Color(0xFF0EA5E9), // Sky Blue
              accentColor: const Color(0xFFE0F2FE),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DuaLibraryScreen())),
            ),
            _MihrabJewelItem(
              label: "Silence", // Smart DND (F72)
              icon: Icons.do_not_disturb_on_total_silence,
              baseColor: const Color(0xFF64748B), // Slate
              accentColor: const Color(0xFFF1F5F9),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text("Smart DND"),
                    content: const Text(
                        "Enable 'Deen Not Disturb' for upcoming prayer times?"),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text("Cancel")),
                      TextButton(
                          onPressed: () {
                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Smart DND Activated")));
                          },
                          child: const Text("Enable")),
                    ],
                  ),
                );
              },
            ),

            // --- ROW 2: Growth ---
            _MihrabJewelItem(
              label: "Nafs Battle",
              icon: Icons.psychology_rounded,
              baseColor: const Color(0xFF8B5CF6), // Violet
              accentColor: const Color(0xFFEDE9FE),
              onTap: () async {
                final randomBattle = ref
                    .read(nafsBattleServiceProvider.notifier)
                    .getRandomBattle();
                if (randomBattle != null) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              NafsBattleScreen(battle: randomBattle)));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text("No active battles right now.")));
                }
              },
            ),
            _MihrabJewelItem(
              label: "Duels",
              icon: Icons.shield_rounded,
              baseColor: const Color(0xFF6366F1), // Indigo
              accentColor: const Color(0xFFE0E7FF),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DuelHubScreen())),
            ),
            _MihrabJewelItem(
              label: "Tasbeeh",
              icon: Icons.fingerprint_rounded,
              baseColor: const Color(0xFF78350F), // Wood
              accentColor: const Color(0xFFFEF3C7),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const TasbeehScreen())),
            ),
            _MihrabJewelItem(
              label: "Adhkar",
              icon: Icons.auto_stories_rounded,
              baseColor: const Color(0xFF059669), // Emerald
              accentColor: const Color(0xFFD1FAE5),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AdhkarScreen())),
            ),

            // --- ROW 3: Knowledge ---
            _MihrabJewelItem(
              label: "Learning",
              icon: Icons.school_rounded,
              baseColor: const Color(0xFF2563EB), // Royal Blue
              accentColor: const Color(0xFFDBEAFE),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const LearningHubScreen())),
            ),
            _MihrabJewelItem(
              label: "Seerah",
              icon: Icons.timeline_rounded,
              baseColor: const Color(0xFF065F46), // Deep Green
              accentColor: const Color(0xFFD1FAE5),
              isPlaceholder: false,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SeerahScreen())),
            ),
            _MihrabJewelItem(
              label: "Fiqh",
              icon: Icons.account_tree_rounded,
              baseColor: const Color(0xFF4B5563), // Slate
              accentColor: const Color(0xFFF3F4F6),
              isPlaceholder: true,
              onTap: () {},
            ),

            // --- ROW 4: Wellness ---
            _QaylulahJewelItem(),

            _MihrabJewelItem(
              label: "Sleep",
              icon: Icons.bedtime_rounded,
              baseColor: const Color(0xFF4338CA), // Indigo
              accentColor: const Color(0xFFE0E7FF),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SleepSunnahScreen())),
            ),

            _MihrabJewelItem(
              label: "Tahajjud",
              icon: Icons.nights_stay_rounded,
              baseColor: const Color(0xFF1E293B), // Midnight
              accentColor: const Color(0xFFF1F5F9),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const TahajjudScreen())),
            ),
          ],
        ),
      ],
    );
  }
}

class _MihrabJewelItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color baseColor;
  final Color accentColor;
  final VoidCallback onTap;
  final bool isPlaceholder;

  const _MihrabJewelItem({
    required this.label,
    required this.icon,
    required this.baseColor,
    required this.accentColor,
    required this.onTap,
    this.isPlaceholder = false,
  });

  @override
  Widget build(BuildContext context) {
    // Width calc: 3 cols, slightly wider spacing
    final width = (MediaQuery.of(context).size.width - 48 - 32) / 3;

    return GestureDetector(
      onTap: () {
        if (isPlaceholder) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text("Coming Soon! ($label)"),
                duration: const Duration(seconds: 1)),
          );
        } else {
          onTap();
        }
      },
      child: Container(
        width: width,
        height: width * 1.1, // Slightly taller for label
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24), // Softer corners
            boxShadow: [
              BoxShadow(
                color: baseColor.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 8), // Deep float
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.8),
                blurRadius: 0,
                offset: const Offset(0, 0),
                spreadRadius: 1, // Outline feel
              ),
            ],
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  const Color(0xFFFAF9F6), // Off-white parchment
                ])),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The Jewel Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isPlaceholder
                        ? [Colors.grey.shade300, Colors.grey.shade400]
                        : [accentColor, baseColor.withOpacity(0.2)],
                  ),
                  boxShadow: [
                    // Inner glow effect simulated
                    BoxShadow(
                      color: Colors.white.withOpacity(0.8),
                      blurRadius: 4,
                      offset: const Offset(-2, -2),
                    ),
                  ]),
              child: Icon(icon,
                  color: isPlaceholder ? Colors.grey : baseColor, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isPlaceholder
                    ? Colors.grey
                    : const Color(0xFF3F3F46), // Zinc 700
                letterSpacing: 0.3,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _QaylulahJewelItem extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final qaylulahAsync = ref.watch(qaylulahServiceProvider);
    final width = (MediaQuery.of(context).size.width - 48 - 32) / 3;

    return qaylulahAsync.when(
      data: (enabled) => GestureDetector(
        onTap: () =>
            ref.read(qaylulahServiceProvider.notifier).toggleAlarm(!enabled),
        child: Container(
          width: width,
          height: width * 1.1,
          decoration: BoxDecoration(
            color: enabled
                ? const Color(0xFF4338CA)
                : Colors.white, // Indigo 700 if on
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.indigo.withOpacity(enabled ? 0.4 : 0.15),
                blurRadius: 12,
                offset: const Offset(0, 8),
              ),
            ],
            gradient: enabled
                ? const LinearGradient(
                    colors: [Color(0xFF4F46E5), Color(0xFF4338CA)])
                : const LinearGradient(
                    colors: [Colors.white, Color(0xFFFAF9F6)]),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: enabled
                      ? Colors.white.withOpacity(0.2)
                      : const Color(0xFFE0E7FF),
                ),
                child: Icon(
                    enabled ? Icons.alarm_on_rounded : Icons.alarm_off_rounded,
                    color: enabled ? Colors.white : const Color(0xFF4F46E5),
                    size: 28),
              ),
              const SizedBox(height: 12),
              Text(
                "Qaylulah",
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: enabled ? Colors.white : const Color(0xFF3F3F46),
                ),
              ),
            ],
          ),
        ),
      ),
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}
