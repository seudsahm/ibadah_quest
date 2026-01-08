import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/living_parchment_theme.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/presentation/mihrab/widgets/astral_clock.dart';

import 'package:ibadah_quest/presentation/mihrab/widgets/daily_covenant_card.dart';
import 'package:ibadah_quest/presentation/mihrab/widgets/mihrab_header.dart';
import 'package:ibadah_quest/features/knowledge/presentation/screens/seerah_screen.dart';
import 'package:ibadah_quest/features/quests/presentation/screens/dua_screen.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/learning_hub_screen.dart';
import 'package:ibadah_quest/features/social/presentation/screens/duel_hub_screen.dart';
import 'package:ibadah_quest/features/dhikr/presentation/screens/tasbeeh_screen.dart';
import 'package:ibadah_quest/features/shop/presentation/screens/reward_shop_screen.dart';
import 'package:ibadah_quest/features/wellness/presentation/screens/qaylulah_screen.dart';
// Phase 17 & 18 Imports

import 'package:ibadah_quest/features/wellness/presentation/screens/sunnah_health_screen.dart';
import 'package:ibadah_quest/features/wellness/presentation/screens/sakinah_screen.dart';
import 'package:ibadah_quest/features/ramadan/presentation/screens/taraweeh_screen.dart';
import 'package:ibadah_quest/features/wellness/presentation/screens/tahajjud_screen.dart';
// import 'package:ibadah_quest/features/wellness/presentation/screens/tahajjud_screen.dart';
// import 'package:ibadah_quest/features/wellness/presentation/screens/sleep_sunnah_screen.dart';
// Phase 19 Imports
import 'package:ibadah_quest/features/social/presentation/screens/family_shura_screen.dart';
import 'package:ibadah_quest/features/social/presentation/screens/good_deed_radar_screen.dart';
import 'package:ibadah_quest/features/social/presentation/screens/barakah_hub_screen.dart';
import 'package:ibadah_quest/features/social/presentation/screens/sadaqah_planner_screen.dart';
// Phase 22 Imports
import 'package:ibadah_quest/features/analytics/presentation/screens/reporting_hub_screen.dart';
// Phase 23 Imports
import 'package:ibadah_quest/features/tech/presentation/screens/ar_qibla_screen.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/core/theme/ramadan/noor_ramadan_palette.dart';
import 'package:ibadah_quest/features/wellness/presentation/screens/green_deen_screen.dart';
import 'package:ibadah_quest/features/tech/presentation/screens/geometric_art_screen.dart';

import 'package:ibadah_quest/features/quests/logic/daily_quest_service.dart';
import 'package:ibadah_quest/features/quests/presentation/widgets/quest_card.dart';
import 'package:ibadah_quest/features/streaks/data/models/streak_entity.dart';
import 'package:ibadah_quest/features/streaks/presentation/widgets/streak_badge.dart';

class MihrabScreen extends ConsumerWidget {
  const MihrabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Phase 1-3 Integration + Phase 17 (Night) + Phase 18 (Wellness)
    final currentSeason = ref.watch(seasonManagerProvider);
    final isRamadan = currentSeason == SeasonID.season_ramadan;

    return Container(
      color: Colors.transparent,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header (Triggers Main Scaffold Drawer)
              const MihrabHeader(),
              const SizedBox(height: 12),

              // 2. The Astral Clock (Hero)
              const AstralClock(),
              const SizedBox(height: 24),

              // 3. The Daily Covenant (F06, F08)
              const DailyCovenantCard(),
              const SizedBox(height: 32),

              // 3.5. Daily Quests Section with Streak
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSectionHeader("Daily Quests"),
                  StreakBadge(type: StreakType.quest, size: 20),
                ],
              ),
              const SizedBox(height: 12),
              Consumer(
                builder: (context, ref, child) {
                  final questsAsync = ref.watch(dailyQuestServiceProvider);
                  return questsAsync.when(
                    data: (quests) {
                      if (quests.isEmpty) {
                        return Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Column(
                            children: [
                              Icon(Icons.auto_awesome,
                                  color: NoorPalette.divineGold, size: 48),
                              const SizedBox(height: 12),
                              Text('Generating Daily Quests...',
                                  style: GoogleFonts.outfit(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text('Tap below to refresh',
                                  style: GoogleFonts.outfit(
                                      color: Colors.grey, fontSize: 12)),
                              const SizedBox(height: 16),
                              ElevatedButton.icon(
                                onPressed: () {
                                  ref.invalidate(dailyQuestServiceProvider);
                                },
                                icon: const Icon(Icons.refresh),
                                label: const Text('Refresh Quests'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: NoorPalette.emeraldInk,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      return Column(
                        children: quests
                            .map((quest) => QuestCard(quest: quest))
                            .toList(),
                      );
                    },
                    loading: () => const Center(
                        child: CircularProgressIndicator(
                            color: NoorPalette.emeraldInk)),
                    error: (error, stack) => Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text('Error loading quests: $error',
                              style: GoogleFonts.outfit(color: Colors.red)),
                          ElevatedButton(
                            onPressed: () {
                              ref.invalidate(dailyQuestServiceProvider);
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),

              // 4. Section: Sacred Tools
              // Integrating F07 (Tasbeeh), F09 (Duas), F10 (Qaylulah), F72 (Silence), F74 (Sakinah)
              _buildSectionHeader("Sacred Utilities"),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildToolChip(context, "AR Qibla", Icons.compass_calibration,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const ArQiblaScreen()))),
                  _buildToolChip(context, "Geo Art", Icons.grid_on_rounded,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const GeometricArtScreen()))),
                  _buildToolChip(context, "Duas", Icons.volunteer_activism,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const DuaLibraryScreen()))),
                  _buildToolChip(context, "Tasbeeh", Icons.fingerprint,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const TasbeehScreen()))),
                  _buildToolChip(
                      context, "Silence", Icons.do_not_disturb_on_total_silence,
                      onTap: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text("Smart DND"),
                        content: const Text("Enable 'Deen Not Disturb'?"),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text("OK"))
                        ],
                      ),
                    );
                  }),
                  _buildToolChip(context, "Sakinah", Icons.air,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SakinahScreen()))),
                ],
              ),
              const SizedBox(height: 32),

              // 5. Section: Wellness & Night (Phase 17 & 18)
              _buildSectionHeader("Wellness & Night"),
              const SizedBox(height: 12),
              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  children: [
                    if (isRamadan)
                      _buildFeatureCard(context,
                          title: "Taraweeh",
                          subtitle: "Night Prayer",
                          icon: Icons.star,
                          color: NoorRamadanPalette.lanternGold,
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      const TaraweehCounterScreen()))),
                    const SizedBox(width: 12),

                    _buildFeatureCard(context,
                        title: "Tahajjud",
                        subtitle: "The Ascent",
                        icon: Icons.nights_stay,
                        color: const Color(0xFF1E293B),
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const TahajjudScreen()))),
                    const SizedBox(width: 12),

                    // _buildFeatureCard(context,
                    //     title: "Sunnah Sleep",
                    //     subtitle: "Prophetic Routine",
                    //     icon: Icons.bedtime,
                    //     color: Colors.indigo,
                    //     onTap: () {
                    //        // Placeholder
                    //     }),
                    // const SizedBox(width: 12),
                    _buildFeatureCard(context,
                        title: "Qaylulah",
                        subtitle: "Power Nap",
                        icon: Icons.alarm,
                        color: Colors.orange,
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const QaylulahScreen()))),
                    const SizedBox(width: 12),
                    _buildFeatureCard(context,
                        title: "Tibb-un-Nabawi",
                        subtitle: "Sunnah Health",
                        icon: Icons.medical_services_outlined,
                        color: Colors.teal,
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const SunnahHealthScreen()))),
                    const SizedBox(width: 12),
                    _buildFeatureCard(context,
                        title: "Green Deen",
                        subtitle: "Eco-Quests",
                        icon: Icons.eco,
                        color: Colors.green,
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const GreenDeenScreen()))),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // 6. Section: Community & Legacy (Phase 19)
              _buildSectionHeader("Community & Legacy"),
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _buildToolChip(context, "Shura", Icons.gavel,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const FamilyShuraScreen()))),
                  _buildToolChip(context, "Barakah Hub", Icons.wifi_tethering,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const BarakahHubScreen()))),
                  _buildToolChip(context, "Deed Radar", Icons.radar,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const GoodDeedRadarScreen()))),
                  _buildToolChip(context, "Legacy", Icons.diversity_1,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SadaqahPlannerScreen()))),
                ],
              ),
              const SizedBox(height: 32),

              // 7. Section: The Celestial Record (Phase 22)
              _buildSectionHeader("The Celestial Record"),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ReportingHubScreen())),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [Color(0xFF312E81), Color(0xFF1E1B4B)]),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.indigo.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 8))
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle),
                        child: const Icon(Icons.auto_graph,
                            color: Colors.amber, size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Analytics & Insights",
                                style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                            Text("Track your spiritual ascent over time",
                                style: GoogleFonts.outfit(
                                    color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward, color: Colors.white54),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // 8. Section: The Garden of Knowledge
              // Restoring Learning Hub + F41 (Seerah) + F42 (Fiqh)
              _buildSectionHeader("The Garden of Knowledge"),
              const SizedBox(height: 12),
              SizedBox(
                height: 150, // Slightly taller for better cards
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  children: [
                    _buildFeatureCard(
                      context,
                      title: "Learning Hub",
                      subtitle: "Your Courses",
                      icon: Icons.school,
                      color: const Color(0xFF2563EB),
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const LearningHubScreen())),
                    ),
                    const SizedBox(width: 12),
                    _buildFeatureCard(
                      context,
                      title: "Seerah Path",
                      subtitle: "Chapter 3: The Call",
                      icon: Icons.timeline,
                      color: const Color(0xFF059669),
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SeerahScreen())),
                    ),
                    const SizedBox(width: 12),
                    _buildFeatureCard(
                      context,
                      title: "Fiqh Logic",
                      subtitle: "Interactive Rulings",
                      icon: Icons.account_tree_rounded,
                      color: const Color(0xFF0891B2),
                      onTap: () {}, // F42 Placeholder
                    ),
                    const SizedBox(width: 12),
                    _buildFeatureCard(
                      context,
                      title: "Hadith Library",
                      subtitle: "40 Nawawi",
                      icon: Icons.menu_book,
                      color: const Color(0xFF4F46E5),
                      onTap: () {}, // F40 Placeholder
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // 6. Section: The Household (F12-F15)
              _buildSectionHeader("The Household"),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.indigo.withOpacity(0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8))
                  ],
                  border: Border.all(color: Colors.indigo.withOpacity(0.1)),
                ),
                child: Column(
                  children: [
                    // Family Status
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: Colors.indigo.shade50,
                              shape: BoxShape.circle),
                          child: Icon(Icons.family_restroom,
                              color: Colors.indigo.shade700, size: 24),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Al-Faruqi Family",
                                style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.indigo.shade900)),
                            Text("3 Members Online",
                                style: GoogleFonts.outfit(
                                    fontSize: 12,
                                    color: Colors.indigo.shade400)),
                          ],
                        ),
                      ],
                    ),
                    const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Divider()),

                    // Quick Actions (F14, F15)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatAction(
                            Icons.emoji_events_outlined,
                            "Rewards",
                            () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        const RewardShopScreen())) // F14
                            ),
                        _buildStatAction(
                            Icons.shield_outlined,
                            "Duel",
                            () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        const DuelHubScreen()))), // F15
                        _buildStatAction(
                            Icons.sync, "Sync", () {}), // F13 Bluetooth Beacon
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B))),
        Text("See All",
            style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: NoorPalette.divineGold)),
      ],
    );
  }

  Widget _buildToolChip(BuildContext context, String label, IconData icon,
      {required VoidCallback onTap}) {
    // F07, F09, F10 Style
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: const Color(0xFF64748B).withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 6))
                ]),
            child: Icon(icon, color: NoorPalette.emeraldInk, size: 26),
          ),
          const SizedBox(height: 8),
          Text(label,
              style: GoogleFonts.outfit(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF475569)))
        ],
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: const Color(0xFF64748B).withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 5))
            ]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 24),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: const Color(0xFF1E293B))),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: GoogleFonts.outfit(
                        fontSize: 10, color: Colors.grey.shade500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatAction(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: Colors.indigo.shade400, size: 22),
          const SizedBox(height: 4),
          Text(label,
              style: GoogleFonts.outfit(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.indigo.shade900)),
        ],
      ),
    );
  }
}
