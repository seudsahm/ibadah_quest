import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';

class SleepSunnahScreen extends StatefulWidget {
  const SleepSunnahScreen({super.key});

  @override
  State<SleepSunnahScreen> createState() => _SleepSunnahScreenState();
}

class _SleepSunnahScreenState extends State<SleepSunnahScreen> {
  final Map<String, bool> _sunnahs = {
    'Perform Wudu': false,
    'Dust the Bed': false,
    'Recite 3 Quls': false,
    'Ayatul Kursi': false,
    'Sleep on Right Side': false,
    'Intention for Fajr': false,
  };

  bool _allCompleted = false;

  void _toggleSunnah(String key) {
    HapticFeedback.lightImpact();
    setState(() {
      _sunnahs[key] = !_sunnahs[key]!;
      _allCompleted = !_sunnahs.containsValue(false);
    });

    if (_allCompleted) {
      HapticFeedback.heavyImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1B4B), // Indigo 950
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Prophetic Sleep Suite",
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Header Stats using simple Container since SunnahStatsCard might not be available
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bedtime_rounded,
                      color: NoorPalette.divineGold, size: 32),
                  const SizedBox(width: 16),
                  Text(
                    "${_sunnahs.values.where((v) => v).length} / ${_sunnahs.length} Sunnahs",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Checklist
            ..._sunnahs.keys.map((key) {
              final isDone = _sunnahs[key]!;
              return GestureDetector(
                onTap: () => _toggleSunnah(key),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 12),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: isDone
                        ? NoorPalette.emeraldInk.withOpacity(0.2)
                        : Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDone ? NoorPalette.emeraldInk : Colors.white10,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isDone ? Icons.check_circle : Icons.circle_outlined,
                        color: isDone ? NoorPalette.emeraldInk : Colors.white54,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        key,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          color: isDone ? Colors.white : Colors.white70,
                          decoration:
                              isDone ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 48),

            // Completion Action
            if (_allCompleted)
              Column(
                children: [
                  Text(
                    "MashaAllah! Ready for rest.",
                    style: GoogleFonts.outfit(
                      color: NoorPalette.divineGold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Sleep Logged +50 XP. Good night!"),
                          backgroundColor: NoorPalette.emeraldInk,
                        ),
                      );
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.nights_stay),
                    label: const Text("Enter Sleep Mode"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: NoorPalette.emeraldInk,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
