import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';

class SunnahHealthScreen extends StatelessWidget {
  const SunnahHealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final remedies = [
      {
        'name': 'Honey (Asal)',
        'benefit': 'Healing for mankind, immunity boost',
        'icon': Icons.hexagon
      },
      {
        'name': 'Dates (Ajwa)',
        'benefit': 'Protection from poison and magic',
        'icon': Icons.wb_sunny
      },
      {
        'name': 'Black Seed (Habbat al-Barakah)',
        'benefit': 'Cure for every disease except death',
        'icon': Icons.grain
      },
      {
        'name': 'Olive Oil (Zayt)',
        'benefit': 'Blessed tree, skin and heart health',
        'icon': Icons.opacity
      },
      {
        'name': 'Cupping (Hijama)',
        'benefit': 'Detoxification and pain relief',
        'icon': Icons.medical_services
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Sunnah Health & Tibb",
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: remedies.length,
        itemBuilder: (context, index) {
          final item = remedies[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: NoorPalette.emeraldInk.withOpacity(0.2),
                      shape: BoxShape.circle),
                  child: Icon(item['icon'] as IconData,
                      color: NoorPalette.emeraldInk, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['name'] as String,
                          style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(item['benefit'] as String,
                          style: GoogleFonts.outfit(
                              color: Colors.white70, fontSize: 14)),
                    ],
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
