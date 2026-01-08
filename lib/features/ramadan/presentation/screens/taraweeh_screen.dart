import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/ramadan/noor_ramadan_palette.dart';
import 'package:ibadah_quest/features/ramadan/presentation/widgets/ramadan_background.dart';

class TaraweehCounterScreen extends ConsumerStatefulWidget {
  const TaraweehCounterScreen({super.key});

  @override
  ConsumerState<TaraweehCounterScreen> createState() =>
      _TaraweehCounterScreenState();
}

class _TaraweehCounterScreenState extends ConsumerState<TaraweehCounterScreen> {
  int _rakatCount = 0;
  final int _targetRakats = 8; // Default to 8, toggleable to 20
  bool _isEightRakats = true;

  void _incrementRakat() {
    if (_rakatCount < (_isEightRakats ? 8 : 20)) {
      setState(() {
        _rakatCount += 2;
      });
    }
  }

  void _reset() {
    setState(() {
      _rakatCount = 0;
    });
  }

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
          "TARAWEEH COUNTER",
          style: GoogleFonts.outfit(
            color: Colors.white,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_isEightRakats ? Icons.filter_8 : Icons.filter_9_plus,
                color: NoorRamadanPalette.lanternGold),
            onPressed: () {
              setState(() {
                _isEightRakats = !_isEightRakats;
              });
            },
            tooltip: "Switch Target (8/20)",
          )
        ],
      ),
      body: Stack(
        children: [
          // Background
          const RamadanBackground(),

          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Display
                Text(
                  "Qiyam al-Layl",
                  style: GoogleFonts.amiri(
                    color: Colors.white70,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 40),

                // The Counter
                Center(
                  child: Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color:
                              NoorRamadanPalette.lanternGold.withOpacity(0.5),
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                NoorRamadanPalette.lanternGlow.withOpacity(0.2),
                            blurRadius: 30,
                            spreadRadius: 5,
                          )
                        ]),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "$_rakatCount",
                          style: GoogleFonts.outfit(
                            fontSize: 96,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "of ${_isEightRakats ? 8 : 20} Rakats",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            color: NoorRamadanPalette.lanternGold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 60),

                // Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Reset Button
                    ElevatedButton(
                      onPressed: _reset,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white10,
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Icon(Icons.refresh, color: Colors.white54),
                    ),
                    const SizedBox(width: 30),

                    // Add Button
                    GestureDetector(
                      onTap: _incrementRakat,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 16),
                        decoration: BoxDecoration(
                            gradient: NoorRamadanPalette.goldGradient,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: NoorRamadanPalette.lanternGold
                                    .withOpacity(0.4),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              )
                            ]),
                        child: Row(
                          children: [
                            const Icon(Icons.add, color: Colors.black),
                            const SizedBox(width: 8),
                            Text(
                              "+2 RAKAT",
                              style: GoogleFonts.outfit(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                constSpacer(),

                // Hadith
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Text(
                    "\"Whoever prays during the nights of Ramadan with faith and seeking reward, his past sins will be forgiven.\"",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.literata(
                      color: Colors.white60,
                      fontStyle: FontStyle.italic,
                      fontSize: 12,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget constSpacer() => const Spacer();
}
