import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/ramadan/logic/taraweeh_service.dart';

class TaraweehCard extends ConsumerWidget {
  const TaraweehCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logAsync = ref.watch(taraweehServiceProvider);

    return logAsync.when(
      data: (log) {
        final rakaatDone = log?.rakaatCompleted ?? 0;
        final witrDone = log?.completedWitr ?? false;
        final progress = rakaatDone / 20.0; // Assuming 20 rakaat max

        return GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  const Icon(Icons.nightlight_round,
                      color: Colors.indigoAccent),
                  const SizedBox(width: 8),
                  const Text("Tonight's Taraweeh", style: AppStyles.h3),
                  const Spacer(),
                  if (log != null && log.isComplete)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text("✓ Complete",
                          style: TextStyle(
                              color: Colors.greenAccent, fontSize: 11)),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // Progress Display
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatCircle(
                      rakaatDone.toString(), "Rak'at", Colors.indigoAccent),
                  _buildStatCircle(witrDone ? "✓" : "—", "Witr", Colors.amber),
                  _buildStatCircle(
                    log?.prayedAtMosque == true ? "🕌" : "🏠",
                    "Location",
                    Colors.white70,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Progress Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  backgroundColor: Colors.white12,
                  color: Colors.indigoAccent,
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "${(progress * 100).toInt()}% of 20 rak'at",
                style: AppStyles.caption,
              ),
              const SizedBox(height: 16),

              // Log Button
              ElevatedButton.icon(
                onPressed: () =>
                    _showLogDialog(context, ref, log?.rakaatCompleted ?? 0),
                icon: const Icon(Icons.add, size: 16, color: Colors.black),
                label: Text(log == null ? "Log Prayer" : "Update Log",
                    style: const TextStyle(color: Colors.black)),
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

  Widget _buildStatCircle(String value, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.15),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: value.length > 2 ? 16 : 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppStyles.caption),
      ],
    );
  }

  void _showLogDialog(BuildContext context, WidgetRef ref, int currentRakaat) {
    int rakaat = currentRakaat;
    bool witr = false;
    bool atMosque = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          backgroundColor: const Color(0xFF1E1E2C),
          title: const Text("Log Taraweeh", style: AppStyles.h2),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Rakaat Counter
              const Text("Rak'at Prayed", style: AppStyles.body),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle,
                        color: Colors.redAccent),
                    onPressed: () {
                      if (rakaat > 0) setState(() => rakaat -= 2);
                    },
                  ),
                  Text("$rakaat", style: AppStyles.h1),
                  IconButton(
                    icon:
                        const Icon(Icons.add_circle, color: Colors.greenAccent),
                    onPressed: () {
                      if (rakaat < 20) setState(() => rakaat += 2);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Witr Toggle
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text("Completed Witr", style: AppStyles.body),
                value: witr,
                onChanged: (val) => setState(() => witr = val),
                activeColor: Colors.amber,
              ),

              // Mosque Toggle
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text("Prayed at Mosque", style: AppStyles.body),
                value: atMosque,
                onChanged: (val) => setState(() => atMosque = val),
                activeColor: Colors.indigoAccent,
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
                ref.read(taraweehServiceProvider.notifier).logTaraweeh(
                      rakaat: rakaat,
                      witr: witr,
                      atMosque: atMosque,
                    );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Taraweeh logged! May Allah accept it.")),
                );
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
