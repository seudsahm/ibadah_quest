import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';

class DailyCovenantCard extends StatelessWidget {
  const DailyCovenantCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF64748B).withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: NoorPalette.emeraldInk.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.handshake_rounded,
                      color: NoorPalette.emeraldInk, size: 20),
                ),
                const SizedBox(width: 12),
                Text("The Daily Covenant",
                    style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B))),
              ],
            ),
          ),

          const Divider(height: 1, indent: 20, endIndent: 20),

          // Items
          _buildItem(
            context,
            icon: Icons.psychology_alt_outlined,
            title: "Set Your Niyyah",
            subtitle: "What is your intention today?",
            isDone: false,
            onTap: () {},
          ),
          _buildItem(
            context,
            icon: Icons.auto_stories_outlined,
            title: "Ayah of the Day",
            subtitle: "Read Surah Al-Ankabut, Verse 64",
            isDone: true,
            onTap: () {},
          ),
          _buildItem(
            context,
            icon: Icons.wb_sunny_outlined,
            title: "Sunnah Habit",
            subtitle: "Smile at 3 people (Charity)",
            isDone: false,
            isLast: true,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context,
      {required IconData icon,
      required String title,
      required String subtitle,
      required bool isDone,
      required VoidCallback onTap,
      bool isLast = false}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            // Checkbox/Icon
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isDone ? NoorPalette.divineGold : Colors.transparent,
                shape: BoxShape.circle,
                border: isDone
                    ? null
                    : Border.all(color: Colors.grey.shade300, width: 2),
              ),
              child: isDone
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: isDone ? Colors.grey : const Color(0xFF334155),
                        decoration: isDone ? TextDecoration.lineThrough : null,
                      )),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      )),
                ],
              ),
            ),

            Icon(icon, color: Colors.grey.shade400, size: 20),
          ],
        ),
      ),
    );
  }
}
