import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adhan/adhan.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_visuals.dart';
import 'package:ibadah_quest/presentation/iqra/iqra_screen.dart';
import 'package:ibadah_quest/presentation/jannah/jannah_screen.dart';
import 'package:ibadah_quest/presentation/mihrab/mihrab_screen.dart';
import 'package:ibadah_quest/presentation/navigation/khazanah_drawer.dart';
import 'package:ibadah_quest/presentation/navigation/siraat_dock.dart';
import 'package:ibadah_quest/presentation/ruh/ruh_screen.dart';
import 'package:ibadah_quest/presentation/ummah/ummah_screen.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/features/ramadan/presentation/widgets/ramadan_background.dart';
import 'package:ibadah_quest/features/ramadan/presentation/widgets/lantern_widget.dart';

class MainNavigationShell extends ConsumerWidget {
  const MainNavigationShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch current prayer for dynamic background
    final currentPrayer = ref.watch(nextPrayerInfoProvider).when(
          data: (info) => info?.current ?? Prayer.dhuhr,
          loading: () => Prayer.dhuhr,
          error: (_, __) => Prayer.dhuhr,
        );

    // Watch Season
    final currentSeason = ref.watch(seasonManagerProvider);
    final isRamadan = currentSeason == SeasonID.season_ramadan;

    final currentTab = ref.watch(siraatTabProvider);

    return Scaffold(
      extendBody: true,
      drawer: const KhazanahDrawer(),
      body: Stack(
        children: [
          // 1. Global Background (Ramadan or Standard)
          if (isRamadan)
            const RamadanBackground() // The animated starry night
          else
            AnimatedContainer(
              duration: const Duration(seconds: 2),
              decoration: BoxDecoration(
                gradient: NoorVisuals.getSkyGradient(currentPrayer),
              ),
            ),

          // 1.5 Stars / Mist (Placeholder for procedural particles)
          // TODO: Add DustOfDeedsParticleSystem here

          // 2.5. Global Ramadan Decor (Lanterns)
          // Placed ON TOP for visibility, but with IgnorePointer to allow clicks through
          if (isRamadan)
            IgnorePointer(
              ignoring: true,
              child: Stack(
                children: [
                  Positioned(
                    right: 30,
                    top: -15,
                    child: LanternWidget(
                        width: 60,
                        stringLength: 100,
                        swingDuration: Duration(seconds: 5)),
                  ),
                  Positioned(
                    left: 50,
                    top: -30,
                    child: LanternWidget(
                        width: 40,
                        stringLength: 140,
                        swingDuration: Duration(seconds: 6)),
                  ),
                ],
              ),
            ),

          // 2. The Content
          SafeArea(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: _buildScreen(currentTab),
            ),
          ),

          // 2.5. Global Ramadan Decor (Lanterns)
          // These persist across tab changes!

          // 3. The Hamburger Trigger is now handled by individual screen headers.

          // 4. The Siraat Dock (Floating Bottom Nav)
          const SiraatDock(),
        ],
      ),
    );
  }

  Widget _buildScreen(SiraatTab tab) {
    switch (tab) {
      case SiraatTab.mihrab:
        return const MihrabScreen();
      case SiraatTab.iqra:
        return const IqraScreen();
      case SiraatTab.jannah:
        return const JannahScreen();
      case SiraatTab.ummah:
        return const UmmahScreen();
      case SiraatTab.ruh:
        return const RuhScreen();
    }
  }
}
