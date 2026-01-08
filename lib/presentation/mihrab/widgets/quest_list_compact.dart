import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/features/quests/logic/daily_quest_service.dart';
import 'package:ibadah_quest/features/quests/logic/quest_controller.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/living_parchment_theme.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';

class QuestListCompact extends ConsumerWidget {
  final VoidCallback onQuestCompleted;

  const QuestListCompact({super.key, required this.onQuestCompleted});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questsAsync = ref.watch(dailyQuestServiceProvider);
    final season = ref.watch(seasonManagerProvider);
    final theme = LivingParchmentTheme.day();

    // XP Multiplier Logic (Miniaturized)
    String? bonusMsg;
    if (season == SeasonID.season_ramadan) {
      bonusMsg = " (2x)";
    } else if (season == SeasonID.season_eid_fitr ||
        season == SeasonID.season_eid_adha) {
      bonusMsg = " (1.5x)";
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.assignment_turned_in_outlined,
                    color: theme.inkColor.withOpacity(0.5), size: 18),
                const SizedBox(width: 8),
                Text("Divine Duties",
                    style: theme.hadithTextStyle.copyWith(
                      fontSize: 20,
                      color: theme.inkColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    )),
              ],
            ),
            Text("See All",
                style: GoogleFonts.outfit(
                    color: theme.inkColor.withOpacity(0.6),
                    fontSize: 12,
                    fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 16),
        questsAsync.when(
          data: (quests) {
            if (quests.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: theme.inkColor.withOpacity(0.1),
                      style: BorderStyle.none),
                ),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.bedtime_rounded,
                          color: theme.inkColor.withOpacity(0.3), size: 32),
                      const SizedBox(height: 8),
                      Text(
                        "Generating today's quests...",
                        style: GoogleFonts.outfit(
                          color: theme.inkColor.withOpacity(0.6),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            final displayQuests = quests.take(3).toList();

            return ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: displayQuests.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final quest = displayQuests[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: NoorPalette.divineGold.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // The "Ribbon" Indicator
                        Container(
                          width: 6,
                          decoration: const BoxDecoration(
                            color: NoorPalette.emeraldInk,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              bottomLeft: Radius.circular(16),
                            ),
                          ),
                        ),

                        // Content
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        quest.title,
                                        style: GoogleFonts.outfit(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: const Color(
                                              0xFF1E293B), // Slate 800
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Icon(Icons.bolt,
                                              size: 14,
                                              color: NoorPalette.divineGold),
                                          const SizedBox(width: 4),
                                          Text(
                                            "${quest.xpReward} XP${bonusMsg ?? ''}",
                                            style: GoogleFonts.outfit(
                                              color: NoorPalette.divineGold,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                // Action Button
                                InkWell(
                                  onTap: () {
                                    ref
                                        .read(questControllerProvider.notifier)
                                        .completeQuest(quest);
                                    onQuestCompleted();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: NoorPalette.emeraldInk
                                          .withOpacity(0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.check_rounded,
                                        size: 20,
                                        color: NoorPalette.emeraldInk),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Text("Error: $e"),
        ),
      ],
    );
  }
}
