import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/data/database/quran_database.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/living_parchment_theme.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/quran/data/repositories/quran_repository.dart';

// Provider to hold the currently selected Edition ID (Identifier String)
final selectedEditionProvider = StateProvider<String>((ref) => 'en.sahih');

class TranslationSelectionSheet extends ConsumerWidget {
  const TranslationSelectionSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = LivingParchmentTheme.day();
    final repo = ref.watch(quranRepositoryProvider);

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color: theme.baseColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            // Handle + Title
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.inkColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
            Text("Select Edition",
                style: theme.hadithTextStyle
                    .copyWith(fontSize: 20, color: theme.inkColor)),
            const SizedBox(height: 16),

            // Tab Bar
            TabBar(
              labelColor: NoorPalette.emeraldInk,
              unselectedLabelColor: theme.inkColor.withOpacity(0.5),
              indicatorColor: NoorPalette.divineGold,
              tabs: const [
                Tab(text: "Translations"),
                Tab(text: "Tafsir"),
                Tab(text: "Transliteration"),
              ],
            ),

            // Tab Content
            Expanded(
              child: FutureBuilder<List<Edition>>(
                future: repo.getAvailableEditions(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                        child: Text("No editions found.",
                            style: theme.translationTextStyle));
                  }

                  final allEditions = snapshot.data!;
                  // categorize
                  final translations = allEditions
                      .where(
                          (e) => e.type == 'translation' && e.format == 'text')
                      .toList();
                  final tafsirs =
                      allEditions.where((e) => e.type == 'tafsir').toList();
                  final transliterations = allEditions
                      .where((e) => e.type == 'transliteration')
                      .toList();

                  return TabBarView(
                    children: [
                      _buildList(context, ref, translations, theme),
                      _buildList(context, ref, tafsirs, theme),
                      _buildList(context, ref, transliterations, theme),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context, WidgetRef ref, List<Edition> items,
      LivingParchmentTheme theme) {
    final selectedId = ref.watch(selectedEditionProvider);

    return ListView.builder(
      itemCount: items.length,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = item.identifier == selectedId;

        return Card(
          color: isSelected
              ? NoorPalette.divineGold.withOpacity(0.1)
              : theme.cardColor,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 8),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: isSelected
                  ? const BorderSide(color: NoorPalette.divineGold)
                  : BorderSide.none),
          child: ListTile(
            title: Text(item.name,
                style: theme.translationTextStyle
                    .copyWith(fontWeight: FontWeight.bold)),
            subtitle: Text(
                "${item.englishName} • ${item.language.toUpperCase()}",
                style: theme.translationTextStyle.copyWith(fontSize: 12)),
            trailing: isSelected
                ? const Icon(Icons.check_circle, color: NoorPalette.divineGold)
                : null,
            onTap: () {
              ref.read(selectedEditionProvider.notifier).state =
                  item.identifier;
              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }
}
