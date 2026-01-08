import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/family/presentation/screens/profile_switcher_screen.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/gamification/presentation/screens/badge_gallery_screen.dart';
import 'package:ibadah_quest/features/qibla/presentation/screens/qibla_screen.dart';
import 'package:ibadah_quest/features/zakat/presentation/screens/zakat_calculator_screen.dart';

class KhazanahDrawer extends ConsumerWidget {
  const KhazanahDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userStreamProvider);
    final currentSeason = ref.watch(seasonManagerProvider);

    return Drawer(
      backgroundColor: const Color(0xFFF8FAFC),
      child: Column(
        children: [
          // 1. User Header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            decoration: const BoxDecoration(
              color: NoorPalette.emeraldInk,
              image: DecorationImage(
                  image: AssetImage('assets/images/noise.png'),
                  opacity: 0.1,
                  fit: BoxFit.cover),
            ),
            child: userAsync.when(
              data: (user) {
                final name = user?.name ?? "Musafir";
                final level = user?.level ?? 1;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: Text(name.substring(0, 1),
                              style: GoogleFonts.amiri(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: NoorPalette.emeraldInk)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(name,
                                  style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                    color:
                                        NoorPalette.divineGold.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                        color: NoorPalette.divineGold
                                            .withOpacity(0.5))),
                                child: Text("Level $level Seeker",
                                    style: GoogleFonts.outfit(
                                        color: NoorPalette.divineGold,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Quick Action: Switch Profile
                    InkWell(
                      onTap: () {
                        Navigator.pop(context); // Close drawer first
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const ProfileSwitcherScreen()));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        decoration: BoxDecoration(
                            color: Colors.black12,
                            borderRadius: BorderRadius.circular(8)),
                        child: Row(
                          children: [
                            const Icon(Icons.switch_account,
                                color: Colors.white70, size: 16),
                            const SizedBox(width: 8),
                            Text("Switch Profile",
                                style: GoogleFonts.outfit(
                                    color: Colors.white, fontSize: 12)),
                            const Spacer(),
                            const Icon(Icons.arrow_forward_ios,
                                color: Colors.white70, size: 10),
                          ],
                        ),
                      ),
                    )
                  ],
                );
              },
              loading: () => const Center(
                  child:
                      CircularProgressIndicator(color: NoorPalette.divineGold)),
              error: (_, __) => const Text("Offline Mode",
                  style: TextStyle(color: Colors.white)),
            ),
          ),

          // 2. Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                // Theme Selector (F03)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300)),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<SeasonID>(
                          value: currentSeason,
                          isExpanded: true,
                          icon: const Icon(Icons.palette_outlined,
                              color: Colors.grey),
                          style: GoogleFonts.outfit(
                              color: Colors.black, fontSize: 13),
                          items: SeasonID.values.map((s) {
                            return DropdownMenuItem(
                              value: s,
                              child: Text(_formatSeasonName(s)),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              ref
                                  .read(seasonManagerProvider.notifier)
                                  .setSeason(val);
                            }
                          }),
                    ),
                  ),
                ),

                const Divider(),
                _buildSectionTitle("The Household"),
                _buildMenuItem(Icons.bluetooth_audio, "Family Sync (Local)",
                    "Connect devices", () {}),
                _buildMenuItem(Icons.child_care, "Child Accounts",
                    "Manage restrictions", () {}),

                const Divider(),
                _buildSectionTitle("Sacred Utilities"),
                _buildMenuItem(
                    Icons.emoji_events, "Badge Gallery", "View achievements",
                    () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const BadgeGalleryScreen()));
                }),
                _buildMenuItem(Icons.compass_calibration, "Qibla Finder",
                    "Find direction to Kaaba", () {
                  Navigator.pop(context);
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const QiblaScreen()));
                }),
                _buildMenuItem(Icons.calculate_outlined, "Zakat Calculator",
                    "Calculate your Zakat", () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ZakatCalculatorScreen()));
                }),
                _buildMenuItem(Icons.mosque_outlined, "Nearby Mosques",
                    "Find Jum'ah", () {}),
              ],
            ),
          )
        ],
      ),
    );
  }

  String _formatSeasonName(SeasonID pid) {
    switch (pid) {
      case SeasonID.season_default:
        return "Normal Theme";
      case SeasonID.season_ramadan:
        return "Ramadan Kareem";
      case SeasonID.season_eid_fitr:
        return "Eid Al-Fitr";
      case SeasonID.season_eid_adha:
        return "Eid Al-Adha";
      case SeasonID.season_hajj:
        return "Hajj Pilgrimage";
      case SeasonID.season_ashura:
        return "Ashura";
      case SeasonID.season_shaban:
        return "Sha'ban";
      case SeasonID.season_sunnah:
        return "Sunnah Days";
    }
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      child: Text(title.toUpperCase(),
          style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
              letterSpacing: 1.2)),
    );
  }

  Widget _buildMenuItem(
      IconData icon, String title, String? subtitle, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
      leading: Icon(icon, color: const Color(0xFF64748B)),
      title: Text(title,
          style:
              GoogleFonts.outfit(fontSize: 14, color: const Color(0xFF1E293B))),
      subtitle: subtitle != null
          ? Text(subtitle,
              style: GoogleFonts.outfit(fontSize: 10, color: Colors.grey))
          : null,
      onTap: onTap,
    );
  }
}
