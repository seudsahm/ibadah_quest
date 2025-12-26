import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/legacy/logic/legacy_scroll_service.dart';

class LegacyScrollScreen extends ConsumerStatefulWidget {
  const LegacyScrollScreen({super.key});

  @override
  ConsumerState<LegacyScrollScreen> createState() => _LegacyScrollScreenState();
}

class _LegacyScrollScreenState extends ConsumerState<LegacyScrollScreen> {
  bool _isGenerating = false;
  String _selectedSeason = 'Ramadan 1446';

  final List<String> _seasons = [
    'Ramadan 1446',
    'Dhul-Hijjah 1445',
    'This Week',
    'This Month',
    'All Time',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Legacy Scrolls", style: AppStyles.h2),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info Card
            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.auto_stories, color: Colors.amber, size: 28),
                      SizedBox(width: 12),
                      Text("Generate Your Legacy", style: AppStyles.h3),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Create a beautiful PDF summarizing your spiritual journey, achievements, and milestones. Share it with family or keep as a personal record.",
                    style: AppStyles.body,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Season Selection
            const Text("Select Period", style: AppStyles.h3),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _seasons.map((season) {
                final isSelected = _selectedSeason == season;
                return GestureDetector(
                  onTap: () => setState(() => _selectedSeason = season),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.amber.withOpacity(0.2)
                          : Colors.white10,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? Colors.amber : Colors.white24,
                      ),
                    ),
                    child: Text(
                      season,
                      style: TextStyle(
                        color: isSelected ? Colors.amber : Colors.white70,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),

            // Preview Card
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.description, color: Colors.amber, size: 48),
                  const SizedBox(height: 16),
                  Text("Legacy Scroll: $_selectedSeason", style: AppStyles.h3),
                  const SizedBox(height: 8),
                  const Text(
                    "Your scroll will include:",
                    style: AppStyles.caption,
                  ),
                  const SizedBox(height: 12),
                  const _PreviewItem(
                      icon: Icons.star, text: "Total XP & Level"),
                  const _PreviewItem(
                      icon: Icons.local_fire_department, text: "Streak Record"),
                  const _PreviewItem(
                      icon: Icons.check_circle, text: "Quests Completed"),
                  const _PreviewItem(
                      icon: Icons.military_tech, text: "Top Badges"),
                  const _PreviewItem(
                      icon: Icons.format_quote, text: "Motivational Message"),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Generate Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isGenerating ? null : _generateScroll,
                icon: _isGenerating
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.black),
                      )
                    : const Icon(Icons.download, color: Colors.black),
                label: Text(
                  _isGenerating ? "Generating..." : "Generate & Share",
                  style: const TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _generateScroll() async {
    setState(() => _isGenerating = true);

    try {
      final service = ref.read(legacyScrollServiceProvider.notifier);

      // Determine date range based on selection
      DateTime start;
      DateTime end = DateTime.now();

      switch (_selectedSeason) {
        case 'This Week':
          start = end.subtract(const Duration(days: 7));
          break;
        case 'This Month':
          start = DateTime(end.year, end.month, 1);
          break;
        case 'All Time':
          start = DateTime(2024, 1, 1);
          break;
        default:
          start = DateTime(end.year, 1, 1);
      }

      final data = await service.gatherData(
        start: start,
        end: end,
        seasonName: _selectedSeason,
      );

      final pdfBytes = await service.generatePdf(data);
      final file = await service.savePdf(
          pdfBytes, 'legacy_scroll_${DateTime.now().millisecondsSinceEpoch}');
      await service.sharePdf(file);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Legacy Scroll generated!")),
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

class _PreviewItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _PreviewItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber, size: 16),
          const SizedBox(width: 8),
          Text(text, style: AppStyles.caption),
        ],
      ),
    );
  }
}
