import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/knowledge/data/hadith_database.dart';

class SunnahLibraryScreen extends ConsumerStatefulWidget {
  const SunnahLibraryScreen({super.key});

  @override
  ConsumerState<SunnahLibraryScreen> createState() =>
      _SunnahLibraryScreenState();
}

class _SunnahLibraryScreenState extends ConsumerState<SunnahLibraryScreen> {
  final Set<int> _readHadith = {};

  @override
  Widget build(BuildContext context) {
    final hadithList = HadithNawawiDatabase.allHadith;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Dark slate
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF1E293B),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                '40 Hadith Nawawi',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      NoorPalette.emeraldInk,
                      const Color(0xFF1E293B),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      top: -30,
                      child: Icon(
                        Icons.auto_stories,
                        size: 180,
                        color: Colors.white.withOpacity(0.05),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 40),
                          Icon(
                            Icons.menu_book_rounded,
                            size: 50,
                            color: NoorPalette.divineGold,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'The Prophet\'s Library',
                            style: GoogleFonts.outfit(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Daily Hadith Challenge (F26)
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    NoorPalette.divineGold.withOpacity(0.2),
                    NoorPalette.emeraldInk.withOpacity(0.2),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: NoorPalette.divineGold.withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.wb_sunny, color: NoorPalette.divineGold),
                      const SizedBox(width: 8),
                      Text(
                        'Daily Hadith Challenge',
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: NoorPalette.divineGold.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '2x XP',
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: NoorPalette.divineGold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Builder(builder: (context) {
                    final dailyHadith = HadithNawawiDatabase.getDailyHadith();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hadith #${dailyHadith['number']}',
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: Colors.white54,
                          ),
                        ),
                        Text(
                          dailyHadith['title'],
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: () {
                            HapticFeedback.mediumImpact();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Sunnah Reviver! +50 XP (2x)'),
                                backgroundColor: NoorPalette.emeraldInk,
                              ),
                            );
                          },
                          icon: const Icon(Icons.check_circle, size: 18),
                          label: const Text('Live It Today'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: NoorPalette.emeraldInk,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),

          // Hadith List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final hadith = hadithList[index];
                final isRead = _readHadith.contains(hadith['number']);

                return GestureDetector(
                  onTap: () => _openHadithReader(hadith),
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isRead
                          ? NoorPalette.emeraldInk.withOpacity(0.2)
                          : const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isRead
                            ? NoorPalette.emeraldInk.withOpacity(0.5)
                            : Colors.transparent,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Number badge
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isRead
                                ? NoorPalette.emeraldInk
                                : NoorPalette.divineGold.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: isRead
                                ? const Icon(Icons.check,
                                    color: Colors.white, size: 20)
                                : Text(
                                    '${hadith['number']}',
                                    style: GoogleFonts.outfit(
                                      color: NoorPalette.divineGold,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Title and narrator
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                hadith['title'],
                                style: GoogleFonts.outfit(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Narrated by ${hadith['narrated_by']}',
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  color: Colors.white54,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white38,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: hadithList.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  void _openHadithReader(Map<String, dynamic> hadith) {
    setState(() {
      _readHadith.add(hadith['number']);
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _HadithReaderScreen(
          hadith: hadith,
          onCommentaryRead: () {
            // Double coins for reading commentary - award handled via snackbar
          },
        ),
      ),
    );
  }
}

// Premium Dark-Mode E-Reader (F25)
class _HadithReaderScreen extends StatefulWidget {
  final Map<String, dynamic> hadith;
  final VoidCallback onCommentaryRead;

  const _HadithReaderScreen({
    required this.hadith,
    required this.onCommentaryRead,
  });

  @override
  State<_HadithReaderScreen> createState() => _HadithReaderScreenState();
}

class _HadithReaderScreenState extends State<_HadithReaderScreen> {
  bool _showCommentary = false;
  final Set<int> _highlightedLessons = {};

  @override
  Widget build(BuildContext context) {
    final hadith = widget.hadith;
    final lessons = hadith['lessons'] as List<dynamic>;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(
          'Hadith #${hadith['number']}',
          style: GoogleFonts.outfit(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title
            Text(
              hadith['title'],
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Narrated by ${hadith['narrated_by']}',
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: NoorPalette.divineGold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Arabic Text
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                hadith['arabic'],
                style: GoogleFonts.amiri(
                  fontSize: 28,
                  height: 2.0,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
              ),
            ),
            const SizedBox(height: 24),

            // Translation
            Text(
              hadith['translation'],
              style: GoogleFonts.outfit(
                fontSize: 18,
                height: 1.6,
                color: Colors.white.withOpacity(0.9),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '— ${hadith['source']}',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: Colors.white54,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Commentary Toggle
            GestureDetector(
              onTap: () {
                setState(() {
                  _showCommentary = !_showCommentary;
                  if (_showCommentary) {
                    widget.onCommentaryRead();
                  }
                });
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      NoorPalette.emeraldInk.withOpacity(0.3),
                      NoorPalette.emeraldInk.withOpacity(0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      _showCommentary ? Icons.expand_less : Icons.expand_more,
                      color: NoorPalette.divineGold,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Read Commentary',
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            _showCommentary
                                ? 'Hide detailed explanation'
                                : 'Earn 2x coins for reading',
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: NoorPalette.divineGold.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '+20 coins',
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: NoorPalette.divineGold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Commentary Section
            if (_showCommentary) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  hadith['commentary'],
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    height: 1.8,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),

            // Key Lessons (F25 - Gamified Highlighting)
            Text(
              'Key Lessons',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'Tap to highlight and earn bonus XP',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 12),
            ...lessons.asMap().entries.map((entry) {
              final isHighlighted = _highlightedLessons.contains(entry.key);
              return GestureDetector(
                onTap: () {
                  if (!isHighlighted) {
                    setState(() {
                      _highlightedLessons.add(entry.key);
                    });
                    HapticFeedback.lightImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Key Lesson highlighted! +10 XP'),
                        backgroundColor: NoorPalette.emeraldInk,
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  }
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isHighlighted
                        ? NoorPalette.divineGold.withOpacity(0.2)
                        : const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isHighlighted
                          ? NoorPalette.divineGold
                          : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isHighlighted
                            ? Icons.lightbulb
                            : Icons.lightbulb_outline,
                        color: isHighlighted
                            ? NoorPalette.divineGold
                            : Colors.white54,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          entry.value,
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: isHighlighted
                                ? Colors.white
                                : Colors.white.withOpacity(0.7),
                            fontWeight: isHighlighted
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (!isHighlighted)
                        Text(
                          '+10 XP',
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            color: Colors.white38,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
