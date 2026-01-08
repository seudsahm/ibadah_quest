import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/ramadan/noor_ramadan_palette.dart';
import 'package:ibadah_quest/features/ramadan/presentation/widgets/ramadan_background.dart';

class TahajjudScreen extends StatelessWidget {
  const TahajjudScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "THE ASCENT (TAHAJJUD)",
          style: GoogleFonts.outfit(
            color: Colors.white,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background
          const RamadanBackground(),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF312E81).withOpacity(0.8),
                          const Color(0xFF1E1B4B).withOpacity(0.9)
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                          color:
                              NoorRamadanPalette.lanternGold.withOpacity(0.3)),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.nights_stay,
                            size: 48, color: NoorRamadanPalette.lanternGold),
                        const SizedBox(height: 16),
                        Text(
                          "The Last Third",
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "\"The Lord descends to the lowest heaven when one-third of the night remains...\"",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.literata(
                            color: Colors.white70,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  Text(
                    "RECOMMENDED DUAS",
                    style: GoogleFonts.outfit(
                      color: NoorRamadanPalette.secondaryText,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildDuaCard(
                    title: "Dua for Forgiveness",
                    arabic:
                        "اللَّهُمَّ إِنَّكَ عَفُوٌّ تُحِبُّ الْعَفْوَ فَاعْفُ عَنِّي",
                    translation:
                        "O Allah, You are Forgiving and love forgiveness, so forgive me.",
                  ),
                  const SizedBox(height: 16),
                  _buildDuaCard(
                    title: "Asking for Jannah",
                    arabic:
                        "اللَّهُمَّ إِنِّي أَسْأَلُكَ الْجَنَّةَ وَأَعُوذُ بِكَ مِنَ النَّارِ",
                    translation:
                        "O Allah, I ask You for Paradise and seek refuge in You from the Fire.",
                  ),

                  const SizedBox(height: 32),

                  // Action Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Start tracking session
                      },
                      icon: const Icon(Icons.timer_outlined),
                      label: const Text("Start Tahajjud Session"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: NoorRamadanPalette.lanternGold,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDuaCard(
      {required String title,
      required String arabic,
      required String translation}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              color: NoorRamadanPalette.lanternGold,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            arabic,
            textAlign: TextAlign.right,
            style: GoogleFonts.amiri(
              color: Colors.white,
              fontSize: 22,
              height: 1.8,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            translation,
            style: GoogleFonts.literata(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
