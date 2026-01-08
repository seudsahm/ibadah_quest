import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';

import 'package:ibadah_quest/features/ummah/presentation/screens/global_khatam_screen.dart';
import 'package:ibadah_quest/features/ummah/presentation/screens/ummah_trivia_screen.dart';
import 'package:ibadah_quest/features/ummah/presentation/screens/global_dua_screen.dart';
import 'package:ibadah_quest/features/social/presentation/screens/duel_hub_screen.dart'; // Existing F15

class UmmahScreen extends StatelessWidget {
  const UmmahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text("The Ummah Hub", style: AppStyles.h1),
              Text("Connect, Compete, Contribute",
                  style: AppStyles.caption.copyWith(color: Colors.white70)),
              const SizedBox(height: 32),

              // F93: Global Khatam (Hero)
              GestureDetector(
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const GlobalKhatamScreen())),
                child: Container(
                  height: 180,
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [Color(0xFF047857), Color(0xFF064E3B)]),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.greenAccent.withOpacity(0.2),
                          blurRadius: 15,
                          offset: const Offset(0, 8))
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Global Khatam",
                                style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20)),
                            const SizedBox(height: 8),
                            Text("The Ummah is reading Khatam #402. Join in!",
                                style:
                                    GoogleFonts.outfit(color: Colors.white70)),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(12)),
                              child: Text("84% Complete",
                                  style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.menu_book,
                          size: 64, color: Colors.greenAccent.withOpacity(0.8)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Grid for other features
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  // F94: Trivia
                  _buildHubCard(
                    context,
                    "Trivia Arena",
                    "Live Quiz",
                    Icons.emoji_events,
                    Colors.purple,
                    () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const UmmahTriviaScreen())),
                  ),
                  // F95: Duas for World
                  _buildHubCard(
                    context,
                    "Ummah Duas",
                    "Pray for All",
                    Icons.public,
                    Colors.blue,
                    () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const GlobalDuaScreen())),
                  ),
                  // F15: Halal Duels (Existing)
                  _buildHubCard(
                    context,
                    "Halal Duels",
                    "Challenge Friends",
                    Icons.shield,
                    Colors.orange,
                    () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const DuelHubScreen())),
                  ),
                  // Placeholder for Events
                  _buildHubCard(
                    context,
                    "Events",
                    "Coming Soon",
                    Icons.calendar_month,
                    Colors.grey,
                    () {},
                  ),
                ],
              ),
              const SizedBox(height: 80), // Padding for dock
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHubCard(BuildContext context, String title, String subtitle,
      IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(title,
                style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
            const SizedBox(height: 4),
            Text(subtitle,
                style: GoogleFonts.outfit(color: Colors.white54, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
