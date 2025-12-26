import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/soundscape/logic/soundscape_service.dart';

class SoundscapePickerCard extends ConsumerWidget {
  const SoundscapePickerCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(soundscapeServiceProvider);

    return stateAsync.when(
      data: (state) {
        return GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  const Icon(Icons.music_note, color: Colors.cyanAccent),
                  const SizedBox(width: 8),
                  const Text("Ambient Soundscapes", style: AppStyles.h3),
                  const Spacer(),
                  Switch(
                    value: state.isEnabled,
                    onChanged: (val) => ref
                        .read(soundscapeServiceProvider.notifier)
                        .setEnabled(val),
                    activeColor: Colors.cyanAccent,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              if (!state.isEnabled)
                const Text(
                  "Enable to enjoy peaceful ambient sounds",
                  style: AppStyles.caption,
                )
              else ...[
                // Current Playing
                if (state.active != null)
                  GestureDetector(
                    onTap: () =>
                        ref.read(soundscapeServiceProvider.notifier).toggle(),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(int.parse(
                                state.active!.color.replaceFirst('#', '0xFF')))
                            .withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: state.isPlaying
                              ? Colors.cyanAccent
                              : Colors.white24,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _getIcon(state.active!.icon),
                            color: Colors.cyanAccent,
                            size: 32,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(state.active!.name, style: AppStyles.body),
                                Text(
                                  state.active!.description,
                                  style: AppStyles.caption,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            state.isPlaying
                                ? Icons.pause_circle_filled
                                : Icons.play_circle_filled,
                            color: Colors.cyanAccent,
                            size: 40,
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 16),

                // Other soundscapes
                const Text("Choose Soundscape", style: AppStyles.caption),
                const SizedBox(height: 8),
                SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.available.length,
                    itemBuilder: (context, index) {
                      final soundscape = state.available[index];
                      final isActive = state.active?.id == soundscape.id;
                      final color = Color(int.parse(
                          soundscape.color.replaceFirst('#', '0xFF')));

                      return GestureDetector(
                        onTap: () {
                          ref
                              .read(soundscapeServiceProvider.notifier)
                              .play(soundscape);
                        },
                        child: Container(
                          width: 80,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            color: isActive
                                ? color.withOpacity(0.4)
                                : color.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isActive ? Colors.white : Colors.white24,
                              width: isActive ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _getIcon(soundscape.icon),
                                color: Colors.white,
                                size: 28,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                soundscape.name.split(' ').first,
                                style: AppStyles.caption.copyWith(
                                  fontSize: 10,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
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

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'nights_stay':
        return Icons.nights_stay;
      case 'mosque':
        return Icons.mosque;
      case 'wb_twilight':
        return Icons.wb_twilight;
      case 'water_drop':
        return Icons.water_drop;
      case 'forest':
        return Icons.forest;
      default:
        return Icons.music_note;
    }
  }
}
