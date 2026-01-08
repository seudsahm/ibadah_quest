import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran/quran.dart' as quran; // Keep for metadata (names)
import 'package:ibadah_quest/core/theme/eternal_ascension/living_parchment_theme.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/quran/logic/khitmah_controller.dart';
import 'package:ibadah_quest/features/quran/data/repositories/quran_repository.dart';
import 'package:ibadah_quest/core/data/database/quran_database.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:ibadah_quest/features/quran/presentation/widgets/translation_selection_sheet.dart';

// State Provider to track current Surah (defaults to Fatiha)
final currentSurahProvider = StateProvider<int>((ref) => 1);

// Provider to fetch Surah Content (Ayahs + Translation)
final surahContentProvider =
    FutureProvider.family<List<({Ayah ayah, String translation})>, int>(
        (ref, surahId) async {
  final repo = ref.watch(quranRepositoryProvider);
  final selectedIdentifier = ref.watch(selectedEditionProvider);

  // 1. Fetch Ayahs
  final ayahs = await repo.getAyahs(surahId);

  // 2. Fetch Translation
  var translations = await repo.getAyahEditions(surahId, selectedIdentifier);

  // 3. Fallback (If selected translation is missing for this surah)
  if (translations.isEmpty) {
    final allEditions = await repo.getAvailableEditions();
    if (allEditions.isNotEmpty) {
      // Try to fallback to English Sahih if current selection fails
      final fallback = allEditions
          .firstWhere((e) => e.identifier == 'en.sahih',
              orElse: () => allEditions.first)
          .identifier;
      if (fallback != selectedIdentifier) {
        translations = await repo.getAyahEditions(surahId, fallback);
      }
    }
  }

  // 4. Combine Results
  return List.generate(ayahs.length, (index) {
    final ayah = ayahs[index];
    final translation = (index < translations.length)
        ? translations[index].data
        : "Translation unavailable."; // Simpler fallback text
    return (ayah: ayah, translation: translation);
  });
});

class QuranReaderScreen extends ConsumerStatefulWidget {
  final int? initialSurah;
  final int? initialVerse;
  final int? fromQuest;

  const QuranReaderScreen({
    super.key,
    this.initialSurah,
    this.initialVerse,
    this.fromQuest,
  });

  @override
  ConsumerState<QuranReaderScreen> createState() => _QuranReaderScreenState();
}

class _QuranReaderScreenState extends ConsumerState<QuranReaderScreen> {
  final ItemScrollController _itemScrollController = ItemScrollController();
  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();
  bool _initialScrollDone = false;

  @override
  void initState() {
    super.initState();
    _itemPositionsListener.itemPositions.addListener(_onPositionChanged);
    // DEBUG: Check Data Integrity
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(quranRepositoryProvider).debugDataCheck();
    });
  }

  @override
  void dispose() {
    _itemPositionsListener.itemPositions.removeListener(_onPositionChanged);
    super.dispose();
  }

  void _onPositionChanged() {
    final positions = _itemPositionsListener.itemPositions.value;
    if (positions.isNotEmpty) {
      // Find the most visible item
      final firstVisible = positions
              .where((item) =>
                  item.itemLeadingEdge < 1 && item.itemTrailingEdge > 0)
              .firstOrNull ??
          positions.first;

      final ayahNumber = firstVisible.index + 1;
      final surahNumber = ref.read(currentSurahProvider);

      // Live-Sync: Update DB via Controller
      ref
          .read(khitmahControllerProvider.notifier)
          .updatePosition(surahNumber, ayahNumber);
    }
  }

  void _scrollToLastRead(int lastReadAyah, int totalAyahs) {
    if (!_initialScrollDone && lastReadAyah > 1 && lastReadAyah <= totalAyahs) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _itemScrollController.jumpTo(index: lastReadAyah - 1);
        _initialScrollDone = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = LivingParchmentTheme.day(); // TODO: Add Night Mode Toggle
    final surahNumber = ref.watch(currentSurahProvider);

    // Watch settings to get last read position for auto-scroll check
    final settingsAsync = ref.watch(khitmahControllerProvider);

    // Fetch Data
    final contentAsync = ref.watch(surahContentProvider(surahNumber));

    return Scaffold(
      backgroundColor: theme.marginColor,
      appBar: AppBar(
        title: Text(
          "Surah ${quran.getSurahName(surahNumber)}",
          style: theme.hadithTextStyle.copyWith(color: theme.inkColor),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: theme.inkColor),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (context) => const TranslationSelectionSheet(),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () {
              settingsAsync.whenData((settings) {
                if (settings != null && settings.lastReadSurah == surahNumber) {
                  _itemScrollController.scrollTo(
                    index: settings.lastReadAyah - 1,
                    duration: const Duration(seconds: 1),
                    curve: Curves.easeInOut,
                  );
                }
              });
            },
          )
        ],
      ),
      body: contentAsync.when(
        data: (verses) {
          // Check auto-scroll
          if (settingsAsync.hasValue && settingsAsync.value != null) {
            final s = settingsAsync.value!;
            if (s.lastReadSurah == surahNumber && !_initialScrollDone) {
              _scrollToLastRead(s.lastReadAyah, verses.length);
            }
          }

          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ScrollablePositionedList.builder(
                  itemScrollController: _itemScrollController,
                  itemPositionsListener: _itemPositionsListener,
                  itemCount: verses.length,
                  itemBuilder: (context, index) {
                    final item = verses[index];
                    // Note: SQL text does not always include end symbols.
                    // We can use the 'quran' package utility to add the symbol or render it ourselves.
                    return _buildAyahItem(
                        context, theme, item.ayah, item.translation);
                  },
                ),
              ),
            ],
          );
        },
        loading: () => Center(
            child: CircularProgressIndicator(color: NoorPalette.accents.first)),
        error: (e, s) => Center(
            child: Text("Error loading Surah: $e",
                style: TextStyle(color: Colors.red))),
      ),
      floatingActionButton: Padding(
        padding:
            const EdgeInsets.only(left: 32.0), // Adjust for center alignment
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Previous Surah Button
            if (surahNumber > 1)
              FloatingActionButton(
                heroTag: "prev",
                onPressed: () {
                  ref.read(currentSurahProvider.notifier).state =
                      surahNumber - 1;
                  _initialScrollDone = false;
                },
                backgroundColor: NoorPalette.divineGold,
                child: const Icon(Icons.arrow_back_ios_new,
                    color: NoorPalette.emeraldInk),
              )
            else
              const SizedBox(width: 56), // Placeholder for alignment

            // Next Surah Button
            if (surahNumber < 114)
              FloatingActionButton(
                heroTag: "next",
                onPressed: () {
                  ref.read(currentSurahProvider.notifier).state =
                      surahNumber + 1;
                  _initialScrollDone = false;
                },
                backgroundColor: NoorPalette.divineGold,
                child: const Icon(Icons.arrow_forward_ios,
                    color: NoorPalette.emeraldInk),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAyahItem(BuildContext context, LivingParchmentTheme theme,
      Ayah ayah, String translation) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Arabic Text
          // We append the ayah number symbol.
          Text(
            "${ayah.textContent} \uFD3F${ayah.numberInSurah}\uFD3E",
            textAlign: TextAlign.justify,
            textDirection: TextDirection.rtl,
            style: theme.quranTextStyle,
          ),

          const SizedBox(height: 12),

          // Translation
          Text(
            translation,
            textAlign: TextAlign.left,
            style: theme.translationTextStyle,
          ),

          const SizedBox(height: 16),

          // Ornamental Divider
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                  width: 40, height: 1, color: theme.inkColor.withOpacity(0.2)),
              const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(Icons.star, size: 10, color: Color(0xFFC5A059))),
              Container(
                  width: 40, height: 1, color: theme.inkColor.withOpacity(0.2)),
            ],
          ),
        ],
      ),
    );
  }
}
