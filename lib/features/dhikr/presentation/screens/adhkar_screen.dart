import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/streaks/data/models/streak_entity.dart';
import 'package:ibadah_quest/features/streaks/presentation/widgets/streak_badge.dart';

class AdhkarScreen extends ConsumerStatefulWidget {
  const AdhkarScreen({super.key});

  @override
  ConsumerState<AdhkarScreen> createState() => _AdhkarScreenState();
}

class _AdhkarScreenState extends ConsumerState<AdhkarScreen> {
  bool isMorning = true; // Toggle between morning/evening

  // Morning Adhkar (7 items)
  final List<Map<String, dynamic>> morningAdhkar = [
    {'title': 'Ayat Al-Kursi', 'arabic': 'آية الكرسي', 'completed': false},
    {
      'title': 'Last 2 verses of Al-Baqarah',
      'arabic': 'آخر آيتين من سورة البقرة',
      'completed': false
    },
    {
      'title': 'Surah Al-Ikhlas (3x)',
      'arabic': 'سورة الإخلاص ٣ مرات',
      'completed': false
    },
    {'title': 'Surah Al-Falaq', 'arabic': 'سورة الفلق', 'completed': false},
    {'title': 'Surah An-Nas', 'arabic': 'سورة الناس', 'completed': false},
    {
      'title': 'Morning Dua',
      'arabic': 'اللَّهُمَّ بِكَ أَصْبَحْنَا',
      'completed': false
    },
    {'title': 'Tasbih (33x each)', 'arabic': 'التسبيح', 'completed': false},
  ];

  // Evening Adhkar (7 items)
  final List<Map<String, dynamic>> eveningAdhkar = [
    {'title': 'Ayat Al-Kursi', 'arabic': 'آية الكرسي', 'completed': false},
    {
      'title': 'Last 2 verses of Al-Baqarah',
      'arabic': 'آخر آيتين من سورة البقرة',
      'completed': false
    },
    {
      'title': 'Surah Al-Ikhlas (3x)',
      'arabic': 'سورة الإخلاص ٣ مرات',
      'completed': false
    },
    {'title': 'Surah Al-Falaq', 'arabic': 'سورة الفلق', 'completed': false},
    {'title': 'Surah An-Nas', 'arabic': 'سورة الناس', 'completed': false},
    {
      'title': 'Evening Dua',
      'arabic': 'اللَّهُمَّ بِكَ أَمْسَيْنَا',
      'completed': false
    },
    {'title': 'Tasbih (33x each)', 'arabic': 'التسبيح', 'completed': false},
  ];

  @override
  void initState() {
    super.initState();
    // Auto-detect morning/evening based on time
    final hour = DateTime.now().hour;
    isMorning = hour >= 4 && hour < 17; // 4 AM to 5 PM = morning
  }

  @override
  Widget build(BuildContext context) {
    final currentList = isMorning ? morningAdhkar : eveningAdhkar;
    final completedCount =
        currentList.where((item) => item['completed'] == true).length;
    final progress = completedCount / currentList.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text('Daily Adhkar',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: StreakBadge(type: StreakType.adhkar, size: 20),
          ),
        ],
      ),
      body: Column(
        children: [
          // Time Toggle
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isMorning = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: isMorning
                            ? NoorPalette.divineGold
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.wb_sunny,
                              color: isMorning ? Colors.white : Colors.grey,
                              size: 32),
                          const SizedBox(height: 4),
                          Text('Morning',
                              style: GoogleFonts.outfit(
                                color: isMorning ? Colors.white : Colors.grey,
                                fontWeight: FontWeight.bold,
                              )),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isMorning = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: !isMorning
                            ? const Color(0xFF8B5CF6)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.nightlight_round,
                              color: !isMorning ? Colors.white : Colors.grey,
                              size: 32),
                          const SizedBox(height: 4),
                          Text('Evening',
                              style: GoogleFonts.outfit(
                                color: !isMorning ? Colors.white : Colors.grey,
                                fontWeight: FontWeight.bold,
                              )),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Progress Circle
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  isMorning ? NoorPalette.divineGold : const Color(0xFF8B5CF6),
                  isMorning ? const Color(0xFFFFA500) : const Color(0xFF6366F1),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 10,
                        backgroundColor: Colors.white.withOpacity(0.3),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: GoogleFonts.outfit(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isMorning ? 'Morning Adhkar' : 'Evening Adhkar',
                      style: GoogleFonts.outfit(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$completedCount of ${currentList.length} completed',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Adhkar Checklist
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: currentList.length,
              itemBuilder: (context, index) {
                final item = currentList[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: item['completed']
                          ? NoorPalette.emeraldInk
                          : Colors.grey.shade200,
                      width: 2,
                    ),
                  ),
                  child: CheckboxListTile(
                    value: item['completed'],
                    onChanged: (value) {
                      setState(() {
                        item['completed'] = value ?? false;
                      });
                    },
                    title: Text(
                      item['title'],
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        decoration: item['completed']
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    subtitle: Text(
                      item['arabic'],
                      style: GoogleFonts.amiri(
                        fontSize: 18,
                        color: NoorPalette.emeraldInk,
                      ),
                    ),
                    activeColor: NoorPalette.emeraldInk,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                );
              },
            ),
          ),

          // Complete Button
          if (completedCount == currentList.length)
            Container(
              margin: const EdgeInsets.all(16),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Award XP/coins and record streak
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '${isMorning ? 'Morning' : 'Evening'} Adhkar completed! +50 XP, +25 Coins'),
                      backgroundColor: NoorPalette.emeraldInk,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: NoorPalette.emeraldInk,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      'Complete Adhkar',
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
