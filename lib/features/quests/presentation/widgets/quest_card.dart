import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/quests/logic/daily_quest_service.dart';
import 'package:ibadah_quest/features/quests/presentation/widgets/ayah_of_day_dialog.dart';
import 'package:ibadah_quest/features/quran/presentation/screens/quran_reader_screen.dart';
import 'package:ibadah_quest/features/dhikr/presentation/screens/tasbeeh_screen.dart';
import 'package:ibadah_quest/features/gamification/logic/noor_energy_service.dart';

class QuestCard extends ConsumerWidget {
  final QuestEntity quest;

  const QuestCard({super.key, required this.quest});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = quest.currentProgress / quest.targetProgress;
    final isCompleted = quest.isCompleted;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCompleted
              ? NoorPalette.emeraldInk.withOpacity(0.3)
              : Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Quest Icon
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _getQuestColor(quest.type).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getQuestIcon(quest.type),
                  color: _getQuestColor(quest.type),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              // Quest Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quest.title,
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isCompleted
                            ? Colors.grey.shade600
                            : const Color(0xFF1E293B),
                        decoration:
                            isCompleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    if (quest.description != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        quest.description!,
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              // Rewards & Energy Cost
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star,
                          size: 12, color: NoorPalette.divineGold),
                      const SizedBox(width: 4),
                      Text('${quest.xpReward}',
                          style: GoogleFonts.outfit(
                              fontSize: 11, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.monetization_on,
                          size: 12, color: NoorPalette.divineGold),
                      const SizedBox(width: 4),
                      Text('${quest.coinReward}',
                          style: GoogleFonts.outfit(
                              fontSize: 11, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Energy Cost Badge
                  Consumer(
                    builder: (context, ref, child) {
                      final energyCost = ref
                          .watch(noorEnergyServiceProvider.notifier)
                          .getQuestCost(1);
                      final currentEnergy =
                          ref.watch(noorEnergyServiceProvider).value ?? 100;
                      final hasEnoughEnergy = currentEnergy >= energyCost;

                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: hasEnoughEnergy
                              ? const Color(0xFF10B981).withOpacity(0.1)
                              : const Color(0xFFEF4444).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: hasEnoughEnergy
                                ? const Color(0xFF10B981)
                                : const Color(0xFFEF4444),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.bolt,
                              size: 10,
                              color: hasEnoughEnergy
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFFEF4444),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '$energyCost',
                              style: GoogleFonts.outfit(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: hasEnoughEnergy
                                    ? const Color(0xFF10B981)
                                    : const Color(0xFFEF4444),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(
                isCompleted
                    ? NoorPalette.emeraldInk
                    : _getQuestColor(quest.type),
              ),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 8),
          // Action Button
          if (!isCompleted)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _getQuestColor(quest.type),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => _handleQuestAction(context, ref, quest),
                child: Text(
                  'Start Quest',
                  style: GoogleFonts.outfit(fontSize: 12),
                ),
              ),
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle,
                    size: 16, color: NoorPalette.emeraldInk),
                const SizedBox(width: 8),
                Text(
                  'Completed!',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: NoorPalette.emeraldInk,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _handleQuestAction(
      BuildContext context, WidgetRef ref, QuestEntity quest) {
    // Mark quest as started
    ref.read(dailyQuestServiceProvider.notifier).startQuest(quest.id);

    switch (quest.type) {
      case QuestType.ayahOfDay:
        showDialog(
          context: context,
          builder: (_) => AyahOfDayDialog(quest: quest),
        );
        break;

      case QuestType.quran:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => QuranReaderScreen(
              initialSurah: quest.surahNumber ?? 1,
              initialVerse: quest.startVerse ?? 1,
              fromQuest: quest.id, // KEY: Differentiate quest-initiated access
            ),
          ),
        );
        break;

      case QuestType.tasbeeh:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TasbeehScreen(fromQuest: quest.id),
          ),
        );
        break;

      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Quest type not yet implemented')),
        );
    }
  }

  IconData _getQuestIcon(QuestType type) {
    switch (type) {
      case QuestType.quran:
        return Icons.menu_book;
      case QuestType.ayahOfDay:
        return Icons.auto_awesome;
      case QuestType.tasbeeh:
        return Icons.radio_button_checked;
      case QuestType.learning:
        return Icons.school;
      case QuestType.prayer:
        return Icons.mosque;
      default:
        return Icons.task_alt;
    }
  }

  Color _getQuestColor(QuestType type) {
    switch (type) {
      case QuestType.quran:
        return NoorPalette.emeraldInk;
      case QuestType.ayahOfDay:
        return NoorPalette.divineGold;
      case QuestType.tasbeeh:
        return const Color(0xFF8B5CF6); // Purple
      case QuestType.learning:
        return const Color(0xFF0EA5E9); // Sky blue
      case QuestType.prayer:
        return const Color(0xFF10B981); // Green
      default:
        return Colors.grey;
    }
  }
}
