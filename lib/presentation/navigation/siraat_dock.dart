import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

enum SiraatTab {
  mihrab, // Home / Sanctuary
  iqra, // Knowledge Core
  jannah, // Visuals / Garden
  ummah, // Social / Duels
  ruh, // Stats / Profile
}

final siraatTabProvider = StateProvider<SiraatTab>((ref) => SiraatTab.mihrab);

class SiraatDock extends ConsumerWidget {
  const SiraatDock({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(siraatTabProvider);

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: GlassCard(
          borderRadius: BorderRadius.circular(24),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPillar(
                ref,
                tab: SiraatTab.mihrab,
                current: currentTab,
                icon: Icons.mosque_outlined,
                label: 'Mihrab',
              ),
              _buildPillar(
                ref,
                tab: SiraatTab.iqra,
                current: currentTab,
                icon: Icons.menu_book_rounded,
                label: 'Iqra',
              ),
              _buildPillar(
                ref,
                tab: SiraatTab.jannah,
                current: currentTab,
                icon: Icons.park_outlined,
                label: 'Jannah',
              ),
              _buildPillar(
                ref,
                tab: SiraatTab.ummah,
                current: currentTab,
                icon: Icons.people_outline,
                label: 'Ummah',
              ),
              _buildPillar(
                ref,
                tab: SiraatTab.ruh,
                current: currentTab,
                icon: Icons.fingerprint,
                label: 'Ruh',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPillar(
    WidgetRef ref, {
    required SiraatTab tab,
    required SiraatTab current,
    required IconData icon,
    required String label,
  }) {
    final isSelected = tab == current;
    final color = isSelected ? NoorPalette.divineGold : Colors.white70;

    return GestureDetector(
      onTap: () => ref.read(siraatTabProvider.notifier).state = tab,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutBack,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                color: NoorPalette.emeraldInk.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: NoorPalette.divineGold.withOpacity(0.3),
                  width: 1,
                ),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: isSelected ? 26 : 24,
              shadows: isSelected
                  ? [
                      Shadow(
                        color: NoorPalette.divineGold.withOpacity(0.5),
                        blurRadius: 8,
                      )
                    ]
                  : null,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
