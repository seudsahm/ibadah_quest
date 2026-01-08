import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/learning/logic/scrapbook_service.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';

/// Scrapbook Screen - Redesigned to match Siraat/Mihrab theme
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
      backgroundColor: const Color(0xFF0F172A), // Dark slate
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Text(
          "Spiritual Scrapbook",
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Card
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF8B5CF6), // Purple
                    const Color(0xFF7C3AED),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8B5CF6).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.15),
                    ),
                    child: Icon(
                      Icons.auto_fix_high_rounded,
                      color: NoorPalette.divineGold,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Create Your Scrapbook",
                    style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Generate a beautiful digital scrapbook of your achievements and spiritual journey.",
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.85),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Season Selection
            Text(
              "Select Season",
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 14),
            _buildSeasonOption(
              SeasonID.season_ramadan,
              "Ramadan Journey",
              Icons.nights_stay_rounded,
              const Color(0xFFF59E0B),
            ),
            const SizedBox(height: 10),
            _buildSeasonOption(
              SeasonID.season_eid_adha,
              "Hajj Season",
              Icons.mosque_rounded,
              const Color(0xFF14B8A6),
            ),
            const SizedBox(height: 10),
            _buildSeasonOption(
              SeasonID.season_ashura,
              "Muharram",
              Icons.water_drop_rounded,
              const Color(0xFF3B82F6),
            ),
            const SizedBox(height: 10),
            _buildSeasonOption(
              SeasonID.season_sunnah,
              "Regular Season",
              Icons.calendar_today_rounded,
              NoorPalette.emeraldInk,
            ),
            const SizedBox(height: 28),

            // What's Included
            Text(
              "What's Included",
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _buildIncludeItem(
                      Icons.emoji_events_rounded, "Total XP & Achievements"),
                  _buildIncludeItem(
                      Icons.check_circle_rounded, "Quests Completed"),
                  _buildIncludeItem(
                      Icons.military_tech_rounded, "Badges Unlocked"),
                  _buildIncludeItem(
                      Icons.local_fire_department_rounded, "Streak Records"),
                  _buildIncludeItem(
                      Icons.timeline_rounded, "Milestones Achieved"),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Generate Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isGenerating ? null : _generateScrapbook,
                icon: _isGenerating
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.auto_fix_high_rounded),
                label: Text(
                  _isGenerating ? "Generating..." : "Generate Scrapbook",
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5CF6),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor:
                      const Color(0xFF8B5CF6).withOpacity(0.5),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildSeasonOption(
      SeasonID season, String label, IconData icon, Color color) {
    final isSelected = _selectedSeason == season;
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() => _selectedSeason = season);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.15) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            if (isSelected) Icon(Icons.check_circle, color: color, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildIncludeItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF8B5CF6).withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: const Color(0xFF8B5CF6), size: 18),
          ),
          const SizedBox(width: 14),
          Text(
            text,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: Colors.white.withOpacity(0.85),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _generateScrapbook() async {
    HapticFeedback.mediumImpact();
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
          SnackBar(
            content: Text(
              "Scrapbook generated!",
              style: GoogleFonts.outfit(),
            ),
            backgroundColor: NoorPalette.emeraldInk,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    setState(() => _isGenerating = false);
  }
}
