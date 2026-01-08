import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';

class NamesOfAllahScreen extends StatelessWidget {
  const NamesOfAllahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Demo data
    final names = [
      {'arabic': 'الله', 'trans': 'Allah', 'meaning': 'The Greatest Name'},
      {
        'arabic': 'الرَّحْمَن',
        'trans': 'Ar-Rahman',
        'meaning': 'The Entirely Merciful'
      },
      {
        'arabic': 'الرَّحِيم',
        'trans': 'Ar-Rahim',
        'meaning': 'The Especially Merciful'
      },
      {
        'arabic': 'الْمَلِك',
        'trans': 'Al-Malik',
        'meaning': 'The King and Owner of Dominion'
      },
      {
        'arabic': 'الْقُدُّوس',
        'trans': 'Al-Quddus',
        'meaning': 'The Absolutely Pure'
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        title: Text("99 Names Path",
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: names.length,
        itemBuilder: (context, index) {
          final name = names[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: NoorPalette.divineGold.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: NoorPalette.divineGold.withOpacity(0.3)),
                  ),
                  child: Center(
                    child: Text(
                      "${index + 1}",
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: NoorPalette.divineGold),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name['trans']!,
                        style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        name['meaning']!,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  name['arabic']!,
                  style: GoogleFonts.amiri(
                    fontSize: 28,
                    color: NoorPalette.divineGold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
