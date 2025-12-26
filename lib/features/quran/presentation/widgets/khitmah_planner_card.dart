import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/quran/logic/khitmah_controller.dart';
import 'package:ibadah_quest/features/quran/presentation/widgets/mosque_progress_indicator.dart';

class KhitmahPlannerCard extends ConsumerWidget {
  const KhitmahPlannerCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(khitmahControllerProvider);

    return settingsAsync.when(
      data: (settings) {
        if (settings == null) return const SizedBox.shrink();

        final pacing = ref.read(khitmahControllerProvider.notifier).getPacing();
        final totalPages = settings.totalPages;
        final progress = settings.currentPagesRead / totalPages;

        return GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.menu_book, color: Colors.amberAccent),
                      SizedBox(width: 8),
                      Text("Ramadan Khitmah", style: AppStyles.h3),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings,
                        color: Colors.white54, size: 20),
                    onPressed: () => _showSettingsDialog(
                        context, ref, settings.targetCompletions),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Progress Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Progress: ${settings.currentPagesRead} / $totalPages",
                      style: AppStyles.caption),
                  Text("${(progress * 100).toStringAsFixed(1)}%",
                      style: AppStyles.caption.copyWith(color: Colors.amber)),
                ],
              ),
              const SizedBox(height: 6),
              MosqueProgressIndicator(
                progress: progress,
                height: 80,
                filledColor: Colors.amber,
                emptyColor: Colors.white12,
              ),

              const SizedBox(height: 16),

              // Pacing Stats
              Row(
                children: [
                  Expanded(
                      child: _buildStat(
                          "Daily Target", "${pacing.dailyGoal} pages")),
                  const SizedBox(width: 12),
                  Expanded(
                      child: _buildStat(
                          "Per Prayer", "${pacing.perPrayer} pages")),
                ],
              ),

              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () =>
                    _showLogDialog(context, ref, settings.currentPagesRead),
                icon: const Icon(Icons.edit, size: 16, color: Colors.black),
                label: const Text("Log Pages Log",
                    style: TextStyle(color: Colors.black)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 36),
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) =>
          Text("Error: $err", style: const TextStyle(color: Colors.red)),
    );
  }

  Widget _buildStat(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white60, fontSize: 10)),
          const SizedBox(height: 2),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13)),
        ],
      ),
    );
  }

  void _showSettingsDialog(BuildContext context, WidgetRef ref, int current) {
    int selected = current;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          backgroundColor: const Color(0xFF1E1E2C),
          title: const Text("Set Khitmah Goal", style: AppStyles.h2),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("How many times do you want to complete the Quran?",
                  style: AppStyles.body),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle,
                        color: Colors.redAccent),
                    onPressed: () {
                      if (selected > 1) setState(() => selected--);
                    },
                  ),
                  Text("$selected", style: AppStyles.h1),
                  IconButton(
                    icon:
                        const Icon(Icons.add_circle, color: Colors.greenAccent),
                    onPressed: () {
                      if (selected < 10) setState(() => selected++);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text("~${((604 * selected) / 30).ceil()} pages/day",
                  style: AppStyles.caption),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(khitmahControllerProvider.notifier)
                    .setCompletions(selected);
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogDialog(BuildContext context, WidgetRef ref, int current) {
    final controller = TextEditingController(text: current.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E2C),
        title: const Text("Update Progress", style: AppStyles.h2),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Total pages read so far:", style: AppStyles.body),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              style: AppStyles.body,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(),
                suffixText: "Pages",
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final val = int.tryParse(controller.text);
              if (val != null) {
                ref
                    .read(khitmahControllerProvider.notifier)
                    .updatePagesRead(val);
              }
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }
}
