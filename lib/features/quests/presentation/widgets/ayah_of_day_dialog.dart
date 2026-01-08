import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/quests/logic/daily_quest_service.dart';

class AyahOfDayDialog extends ConsumerStatefulWidget {
  final QuestEntity quest;

  const AyahOfDayDialog({super.key, required this.quest});

  @override
  ConsumerState<AyahOfDayDialog> createState() => _AyahOfDayDialogState();
}

class _AyahOfDayDialogState extends ConsumerState<AyahOfDayDialog> {
  Timer? _viewTimer;
  int _secondsViewed = 0;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _startTracking();
  }

  void _startTracking() {
    _viewTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _secondsViewed++;
      });

      if (_secondsViewed >= (widget.quest.minDurationSeconds ?? 10) &&
          !_completed) {
        _completed = true;
        ref
            .read(dailyQuestServiceProvider.notifier)
            .updateProgress(widget.quest.id, widget.quest.targetProgress);
      }
    });
  }

  @override
  void dispose() {
    _viewTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minDuration = widget.quest.minDurationSeconds ?? 10;
    final progress = (_secondsViewed / minDuration).clamp(0.0, 1.0);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              NoorPalette.divineGold.withOpacity(0.1),
              Colors.white,
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: NoorPalette.divineGold.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.auto_awesome,
                      color: NoorPalette.divineGold, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Ayah of the Day',
                    style: GoogleFonts.amiri(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: NoorPalette.emeraldInk,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Ayah Reference
            Text(
              'Surah ${widget.quest.surahNumber}, Verse ${widget.quest.startVerse}',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Ayah Text (Placeholder - integrate with Quran DB)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border:
                    Border.all(color: NoorPalette.divineGold.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Text(
                    'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                    style: GoogleFonts.amiri(
                      fontSize: 24,
                      height: 2,
                      color: const Color(0xFF1E293B),
                    ),
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'In the name of Allah, the Most Gracious, the Most Merciful',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Progress Indicator
            if (!_completed) ...[
              Text(
                'Read for ${minDuration - _secondsViewed}s to complete',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                      NoorPalette.divineGold),
                  minHeight: 6,
                ),
              ),
            ] else ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle,
                      color: NoorPalette.emeraldInk, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Quest Completed! +${widget.quest.xpReward} XP, +${widget.quest.coinReward} Coins',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: NoorPalette.emeraldInk,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
