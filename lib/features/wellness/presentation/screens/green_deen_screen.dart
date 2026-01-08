import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GreenDeenScreen extends StatelessWidget {
  const GreenDeenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quests = [
      {
        'title': 'Wudu Water Saver',
        'desc': 'Use less than 1 mudd (approx 600ml) for Wudu',
        'xp': 30
      },
      {
        'title': 'Zero Waste Iftar',
        'desc': 'Ensure no food is wasted during Iftar',
        'xp': 50
      },
      {
        'title': 'Plant a Sunnah',
        'desc': 'Plant a tree or care for a plant today',
        'xp': 100
      },
      {
        'title': 'Recycle Deeds',
        'desc': 'Separate recyclables at home or mosque',
        'xp': 20
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF064E3B), // Deep Forest Green
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Green Deen Eco-Quests",
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: quests.length,
        itemBuilder: (context, index) {
          final q = quests[index];
          return Card(
            color: Colors.white.withOpacity(0.1),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.eco, color: Colors.lightGreenAccent),
              title: Text(q['title'] as String,
                  style: GoogleFonts.outfit(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text(q['desc'] as String,
                  style: GoogleFonts.outfit(color: Colors.white70)),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(8)),
                child: Text("+${q['xp']} XP",
                    style: GoogleFonts.outfit(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Quest '${q['title']}' Accepted!")));
              },
            ),
          );
        },
      ),
    );
  }
}
