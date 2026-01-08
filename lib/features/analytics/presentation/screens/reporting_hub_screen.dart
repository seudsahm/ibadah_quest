import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:ibadah_quest/features/analytics/presentation/screens/hijri_review_screen.dart';
import 'package:ibadah_quest/features/analytics/presentation/screens/legacy_scrolls_screen.dart';
import 'package:ibadah_quest/features/analytics/presentation/screens/spiritual_story_screen.dart';
import 'package:ibadah_quest/features/analytics/presentation/screens/iman_infographic_screen.dart';

class ReportingHubScreen extends StatelessWidget {
  const ReportingHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Slate 900
      appBar: AppBar(
        title: Text("Legacy Analytics",
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeroCard(
            context,
            "Hijri Year Wrapped",
            "Your 1445 Journey in Review",
            Icons.auto_awesome,
            const Color(0xFFF59E0B), // Amber
            () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const HijriReviewScreen())),
          ),
          const SizedBox(height: 24),
          Text("Reports & Visuals",
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildGridItem(
                  context,
                  "Legacy Scrolls",
                  "Export PDF Reports",
                  Icons.picture_as_pdf,
                  Colors.redAccent,
                  () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LegacyScrollsScreen()))),
              _buildGridItem(
                  context,
                  "Spiritual Story",
                  "Ramadan Memories",
                  Icons.book,
                  Colors.purpleAccent,
                  () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const SpiritualStoryScreen()))),
              _buildGridItem(
                  context,
                  "Iman Graph",
                  "Weekly Insights",
                  Icons.show_chart,
                  Colors.tealAccent,
                  () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ImanInfographicScreen()))),
              _buildGridItem(context, "Deed History", "Full Log", Icons.history,
                  Colors.blueGrey, () {}),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context, String title, String subtitle,
      IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 180,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [color.withOpacity(0.8), color.withOpacity(0.4)]),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10))
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("NEW",
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                  const SizedBox(height: 8),
                  Text(title,
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 24)),
                  Text(subtitle,
                      style: GoogleFonts.outfit(
                          color: Colors.white.withOpacity(0.9), fontSize: 14)),
                ],
              ),
            ),
            Icon(icon, color: Colors.white, size: 64),
          ],
        ),
      ),
    );
  }

  Widget _buildGridItem(BuildContext context, String title, String subtitle,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: color, size: 32),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                Text(subtitle,
                    style: GoogleFonts.outfit(
                        color: Colors.white54, fontSize: 12)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
