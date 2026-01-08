import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';

class HeartCheckScreen extends StatefulWidget {
  const HeartCheckScreen({super.key});

  @override
  State<HeartCheckScreen> createState() => _HeartCheckScreenState();
}

class _HeartCheckScreenState extends State<HeartCheckScreen> {
  String? _selectedMood;
  String _prescription = "";

  final Map<String, Map<String, dynamic>> _moodData = {
    'Anxious': {
      'icon': Icons.waves,
      'color': Colors.blueGrey,
      'prescription': 'Hasbunallahu wa ni\'mal wakil',
      'meaning':
          'Sufficient for us is Allah, and [He is] the best Disposer of affairs.',
    },
    'Grateful': {
      'icon': Icons.favorite,
      'color': Colors.pinkAccent,
      'prescription': 'Alhamdulillah hamdan kathira',
      'meaning': 'Praise be to Allah, abundant praise.',
    },
    'Lazy': {
      'icon': Icons.snooze,
      'color': Colors.orange,
      'prescription': 'La hawla wa la quwwata illa billah',
      'meaning': 'There is no power and no strength except with Allah.',
    },
    'Angry': {
      'icon': Icons.flash_on,
      'color': Colors.redAccent,
      'prescription': 'A\'udhu billahi min ash-shaytan ir-rajim',
      'meaning': 'I seek refuge in Allah from the accursed Satan.',
    },
    'Sad': {
      'icon': Icons.cloud,
      'color': Colors.indigo,
      'prescription': 'Inna lillahi wa inna ilayhi raji\'un',
      'meaning': 'Indeed we belong to Allah, and indeed to Him we will return.',
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        title: Text("The Heart Check",
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              "How is your heart today?",
              style: GoogleFonts.outfit(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Select your state to receive spiritual prescription",
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: _moodData.entries.map((entry) {
                final isSelected = _selectedMood == entry.key;
                return GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      _selectedMood = entry.key;
                      _prescription = ""; // Reset to animate properly if needed
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? entry.value['color']
                          : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? Colors.white : Colors.white10,
                        width: 2,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: (entry.value['color'] as Color)
                                    .withOpacity(0.4),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              )
                            ]
                          : [],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(entry.value['icon'],
                            color: Colors.white, size: 32),
                        const SizedBox(height: 8),
                        Text(
                          entry.key,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 48),
            if (_selectedMood != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [NoorPalette.emeraldInk, const Color(0xFF047857)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: NoorPalette.emeraldInk.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "Your Prescription",
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: NoorPalette.divineGold,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _moodData[_selectedMood]!['prescription'],
                      style: GoogleFonts.amiri(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _moodData[_selectedMood]!['meaning'],
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("Journal entry saved! +20 XP")));
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: NoorPalette.emeraldInk,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text("Reflect & Save",
                          style:
                              GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
