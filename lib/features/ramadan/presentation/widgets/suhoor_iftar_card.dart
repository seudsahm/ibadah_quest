import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/ramadan/logic/suhoor_iftar_service.dart';

class SuhoorIftarCard extends ConsumerWidget {
  const SuhoorIftarCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataAsync = ref.watch(suhoorIftarServiceProvider);

    return dataAsync.when(
      data: (data) {
        // Get a random tip
        final tip = ref
                .read(suhoorIftarServiceProvider.notifier)
                .getRandomTip('iftar') ??
            ref
                .read(suhoorIftarServiceProvider.notifier)
                .getRandomTip('nutrition');

        return GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Icon(
                    data.isFasting ? Icons.schedule : Icons.restaurant,
                    color: data.isFasting
                        ? Colors.orangeAccent
                        : Colors.greenAccent,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    data.isFasting ? "Iftar Countdown" : "Post-Iftar",
                    style: AppStyles.h3,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Iftar Timer
              if (data.isFasting && data.timeToIftar != null)
                _buildTimerDisplay(data.timeToIftar!),

              if (!data.isFasting)
                const Text(
                  "Alhamdulillah! Enjoy your Iftar.",
                  style: AppStyles.body,
                ),

              const SizedBox(height: 12),

              // Daily Tip
              if (tip != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.amber.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.lightbulb,
                              color: Colors.amber, size: 16),
                          const SizedBox(width: 6),
                          Text("💡 Tip: ${_getCategoryLabel(tip.category)}",
                              style: AppStyles.caption
                                  .copyWith(color: Colors.amber)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(tip.tipEn, style: AppStyles.body),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 12),

              // Iftar Du'a Button
              if (data.isFasting || data.timeToIftar == null)
                OutlinedButton.icon(
                  onPressed: () => _showIftarDuaDialog(context, ref),
                  icon: const Icon(Icons.menu_book, size: 16),
                  label: const Text("View Iftar Du'ā"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white70,
                    side: const BorderSide(color: Colors.white24),
                  ),
                ),
            ],
          ),
        );
      },
      loading: () => const GlassCard(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => GlassCard(
        padding: const EdgeInsets.all(16),
        child: Text("Error: $err", style: AppStyles.caption),
      ),
    );
  }

  Widget _buildTimerDisplay(Duration remaining) {
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes % 60;
    final seconds = remaining.inSeconds % 60;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildTimeUnit(hours.toString().padLeft(2, '0'), "Hours"),
          const Text(" : ",
              style: TextStyle(fontSize: 32, color: Colors.white54)),
          _buildTimeUnit(minutes.toString().padLeft(2, '0'), "Mins"),
          const Text(" : ",
              style: TextStyle(fontSize: 32, color: Colors.white54)),
          _buildTimeUnit(seconds.toString().padLeft(2, '0'), "Secs"),
        ],
      ),
    );
  }

  Widget _buildTimeUnit(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.orangeAccent,
          ),
        ),
        Text(label, style: AppStyles.caption),
      ],
    );
  }

  String _getCategoryLabel(String category) {
    switch (category) {
      case 'hydration':
        return 'Hydration';
      case 'nutrition':
        return 'Nutrition';
      case 'suhoor':
        return 'Suhoor';
      case 'iftar':
        return 'Iftar';
      default:
        return 'Tip';
    }
  }

  void _showIftarDuaDialog(BuildContext context, WidgetRef ref) {
    final dua = ref.read(suhoorIftarServiceProvider.notifier).getIftarDua();
    if (dua == null) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E2C),
        title: const Text("Iftar Du'ā", style: AppStyles.h2),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                dua.arabic,
                style: const TextStyle(
                  fontSize: 24,
                  fontFamily: 'Amiri',
                  color: Colors.white,
                  height: 1.8,
                ),
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 16),
              Text(
                dua.transliteration,
                style: AppStyles.body.copyWith(fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                dua.translation,
                style: AppStyles.caption.copyWith(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "— ${dua.source}",
                style: AppStyles.caption.copyWith(color: Colors.amber),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }
}
