import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/learning/logic/scrapbook_service.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';

class ScrapbookScreen extends ConsumerStatefulWidget {
  const ScrapbookScreen({super.key});

  @override
  ConsumerState<ScrapbookScreen> createState() => _ScrapbookScreenState();
}

class _ScrapbookScreenState extends ConsumerState<ScrapbookScreen> {
  bool _isGenerating = false;
  SeasonID _selectedSeason = SeasonID.season_ramadan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Spiritual Scrapbook", style: AppStyles.h2),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info Card
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.purple.withOpacity(0.2),
                    ),
                    child: const Icon(Icons.auto_fix_high,
                        color: Colors.purple, size: 40),
                  ),
                  const SizedBox(height: 16),
                  const Text("Create Your Scrapbook", style: AppStyles.h2),
                  const SizedBox(height: 8),
                  const Text(
                    "Generate a beautiful digital scrapbook compiling your achievements, milestones, and spiritual journey from a season.",
                    style: AppStyles.body,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Season Selection
            const Text("Select Season", style: AppStyles.h3),
            const SizedBox(height: 12),
            _buildSeasonOption(SeasonID.season_ramadan, "Ramadan Journey",
                Icons.nights_stay, Colors.amber),
            const SizedBox(height: 8),
            _buildSeasonOption(SeasonID.season_eid_adha, "Hajj Season",
                Icons.mosque, Colors.teal),
            const SizedBox(height: 8),
            _buildSeasonOption(SeasonID.season_ashura, "Muharram",
                Icons.water_drop, Colors.blue),
            const SizedBox(height: 8),
            _buildSeasonOption(SeasonID.season_sunnah, "Regular Season",
                Icons.calendar_today, Colors.green),
            const SizedBox(height: 32),

            // Preview what's included
            const Text("What's Included", style: AppStyles.h3),
            const SizedBox(height: 12),
            _buildIncludeItem(Icons.emoji_events, "Total XP & Achievements"),
            _buildIncludeItem(Icons.check_circle, "Quests Completed"),
            _buildIncludeItem(Icons.military_tech, "Badges Unlocked"),
            _buildIncludeItem(Icons.local_fire_department, "Streak Records"),
            _buildIncludeItem(Icons.timeline, "Milestones Achieved"),
            const SizedBox(height: 32),

            // Generate Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isGenerating ? null : _generateScrapbook,
                icon: _isGenerating
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.black),
                      )
                    : const Icon(Icons.auto_fix_high, color: Colors.black),
                label: Text(
                  _isGenerating ? "Generating..." : "Generate Scrapbook",
                  style: const TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeasonOption(
      SeasonID season, String label, IconData icon, Color color) {
    final isSelected = _selectedSeason == season;
    return GestureDetector(
      onTap: () => setState(() => _selectedSeason = season),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : Colors.white10,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? color : Colors.white24),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 16),
            Text(label, style: AppStyles.body),
            const Spacer(),
            if (isSelected) Icon(Icons.check_circle, color: color),
          ],
        ),
      ),
    );
  }

  Widget _buildIncludeItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: Colors.purple, size: 18),
          const SizedBox(width: 12),
          Text(text, style: AppStyles.caption),
        ],
      ),
    );
  }

  Future<void> _generateScrapbook() async {
    setState(() => _isGenerating = true);

    try {
      final service = ref.read(scrapbookServiceProvider.notifier);
      final data = await service.gatherSeasonData(_selectedSeason);
      final pdfBytes = await service.generateScrapbook(data);
      final file = await service.savePdf(
          pdfBytes, 'scrapbook_${DateTime.now().millisecondsSinceEpoch}');
      await service.sharePdf(file);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Scrapbook generated!")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      }
    }

    setState(() => _isGenerating = false);
  }
}
