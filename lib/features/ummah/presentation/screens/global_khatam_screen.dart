import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GlobalKhatamScreen extends StatelessWidget {
  const GlobalKhatamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: Text("Global Khatam",
            style: GoogleFonts.outfit(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Khatam Progress Circle
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.amber, width: 2),
                gradient: RadialGradient(colors: [
                  Colors.amber.withOpacity(0.2),
                  Colors.transparent
                ]),
              ),
              child: Column(
                children: [
                  Text("Khatam #402",
                      style: GoogleFonts.outfit(
                          color: Colors.amber, fontSize: 14)),
                  const SizedBox(height: 8),
                  Text("84%",
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold)),
                  Text("Completed by Ummah",
                      style: GoogleFonts.outfit(
                          color: Colors.white54, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Contribution Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                children: [
                  const Icon(Icons.menu_book,
                      color: Colors.greenAccent, size: 40),
                  const SizedBox(height: 16),
                  Text("Contribute to the Khatam",
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18)),
                  const SizedBox(height: 8),
                  Text("Read 2 pages now to help complete the Holy Quran.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(color: Colors.white70)),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent,
                        foregroundColor: Colors.black),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text("Pages assigned! May Allah accept.")));
                    },
                    child: const Text("Read Now"),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Live Feed
            Text("Recent Contributions",
                style: GoogleFonts.outfit(color: Colors.white54)),
            const SizedBox(height: 10),
            _buildContributionTile("Ahmed from Egypt", "Read Juz 2"),
            _buildContributionTile("Fatima from UK", "Read Surah Yasin"),
            _buildContributionTile("Abdullah from Indonesia", "Read 5 Pages"),
          ],
        ),
      ),
    );
  }

  Widget _buildContributionTile(String name, String action) {
    return ListTile(
      leading: const CircleAvatar(
          backgroundColor: Colors.white10,
          child: Icon(Icons.person, color: Colors.white)),
      title: Text(name, style: GoogleFonts.outfit(color: Colors.white)),
      subtitle: Text(action, style: GoogleFonts.outfit(color: Colors.amber)),
      dense: true,
    );
  }
}
