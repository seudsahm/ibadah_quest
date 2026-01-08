import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UmmahTriviaScreen extends StatelessWidget {
  const UmmahTriviaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1B4B),
      appBar: AppBar(
        title: Text("Ummah Trivia Arena",
            style: GoogleFonts.outfit(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Live Quiz Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Colors.deepPurple, Colors.purpleAccent]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text("LIVE NOW",
                            style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 8),
                      Text("The Seerah Challenge",
                          style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      Text("1.2k Players Online",
                          style: GoogleFonts.outfit(
                              color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.purple),
                  child: const Text("Join"),
                )
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text("Weekly Leaderboard",
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _buildRankTile(1, "Omar_99", "XP 5020", Colors.amber),
          _buildRankTile(2, "SarahK", "XP 4850", Colors.grey),
          _buildRankTile(3, "Ali_Developer", "XP 4200", Colors.brown),
          _buildRankTile(4, "User123", "XP 3000", Colors.white24),
          _buildRankTile(5, "Guest77", "XP 2800", Colors.white24),
        ],
      ),
    );
  }

  Widget _buildRankTile(int rank, String name, String score, Color medalColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.emoji_events, color: medalColor),
          const SizedBox(width: 16),
          Text("#$rank", style: GoogleFonts.outfit(color: Colors.white54)),
          const SizedBox(width: 16),
          Expanded(
              child: Text(name,
                  style: GoogleFonts.outfit(
                      color: Colors.white, fontWeight: FontWeight.bold))),
          Text(score, style: GoogleFonts.outfit(color: Colors.amber)),
        ],
      ),
    );
  }
}
