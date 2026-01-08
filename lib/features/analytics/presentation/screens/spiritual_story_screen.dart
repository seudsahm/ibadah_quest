import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SpiritualStoryScreen extends StatelessWidget {
  const SpiritualStoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1B4B),
      appBar: AppBar(
        title: Text("Spiritual Story",
            style: GoogleFonts.outfit(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildStoryCard("Ramadan 1446", "30 Days of Fasting",
              Icons.nightlight_round, Colors.purple),
          _buildStoryCard("Dhul-Hijjah 1445", "10 Days of Dhikr",
              Icons.mosque_rounded, Colors.green),
        ],
      ),
    );
  }

  Widget _buildStoryCard(
      String title, String subtitle, IconData icon, Color color) {
    return Card(
      color: Colors.white10,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, color: color, size: 40),
        title: Text(title,
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle:
            Text(subtitle, style: GoogleFonts.outfit(color: Colors.white70)),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
        onTap: () {},
      ),
    );
  }
}
