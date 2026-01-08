import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SadaqahPlannerScreen extends StatelessWidget {
  const SadaqahPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {
        'title': 'Dig a Well',
        'progress': 0.7,
        'target': '\$1000',
        'raised': '\$700',
        'impact': 'High Legacy XP'
      },
      {
        'title': 'Plant Date Palms',
        'progress': 0.3,
        'target': '50 Trees',
        'raised': '15 Trees',
        'impact': 'Medium Legacy XP'
      },
      {
        'title': 'Sponsor Orphan',
        'progress': 1.0,
        'target': 'Monthly',
        'raised': 'Active',
        'impact': 'Max Legacy XP'
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF064E3B), // Emerald Dark
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Sadaqah Jariyah Planner",
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Header Stats
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text("Legacy XP",
                        style: GoogleFonts.outfit(color: Colors.white70)),
                    Text("12,450",
                        style: GoogleFonts.outfit(
                            color: Colors.amber,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
                Column(
                  children: [
                    Text("Projects",
                        style: GoogleFonts.outfit(color: Colors.white70)),
                    Text("3 Active",
                        style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Text("Your Legacy Projects",
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          ...projects.map((p) => Card(
                color: Colors.white.withOpacity(0.05),
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(p['title'] as String,
                              style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold)),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                                color: Colors.amber.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8)),
                            child: Text(p['impact'] as String,
                                style: GoogleFonts.outfit(
                                    color: Colors.amber,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: (p['progress'] as num).toDouble(),
                        backgroundColor: Colors.white10,
                        color: Colors.green, // Fixed: Standard Color
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Raised: ${p['raised']}",
                              style: GoogleFonts.outfit(color: Colors.white70)),
                          Text("Target: ${p['target']}",
                              style: GoogleFonts.outfit(color: Colors.white70)),
                        ],
                      )
                    ],
                  ),
                ),
              )),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent, // Fixed: Standard Color
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
