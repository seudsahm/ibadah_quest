import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/living_parchment_theme.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/presentation/widgets/download_prompt_widget.dart';
import 'package:ibadah_quest/core/services/asset_registry.dart';
import 'package:ibadah_quest/features/knowledge/logic/seerah_service.dart';

class SeerahScreen extends ConsumerWidget {
  const SeerahScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = LivingParchmentTheme.day();

    return Scaffold(
      backgroundColor: theme.marginColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "The Seerah Path",
          style: theme.hadithTextStyle.copyWith(color: theme.inkColor),
        ),
        iconTheme: IconThemeData(color: theme.inkColor),
      ),
      body: DownloadPromptWidget(
        pack: AssetPack.seerah,
        onDownloadComplete: () {
          // Invalidate the provider to reload data after download
          ref.invalidate(seerahServiceProvider);
        },
        child: _SeerahContent(),
      ),
    );
  }
}

class _SeerahContent extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = LivingParchmentTheme.day();
    final seerahAsync = ref.watch(seerahServiceProvider);

    return seerahAsync.when(
      loading: () =>
          Center(child: CircularProgressIndicator(color: theme.inkColor)),
      error: (err, stack) => Center(child: Text("Error loading Seerah: $err")),
      data: (chapters) {
        if (chapters.isEmpty) {
          return Center(
              child: Text("No Seerah chapters found.\nTry re-downloading.",
                  textAlign: TextAlign.center,
                  style: theme.translationTextStyle));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: chapters.length,
          itemBuilder: (context, index) {
            final chapter = chapters[index];
            final isLast = index == chapters.length - 1;
            final isUnlocked = true; // For now, unlock all

            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Timeline Line & Dot
                  SizedBox(
                    width: 40,
                    child: Column(
                      children: [
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: isUnlocked
                                ? NoorPalette.emeraldInk
                                : Colors.grey.withOpacity(0.4),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.marginColor,
                              width: 2,
                            ),
                            boxShadow: isUnlocked
                                ? [
                                    const BoxShadow(
                                        color: Colors.greenAccent,
                                        blurRadius: 4)
                                  ]
                                : [],
                          ),
                          child: Center(
                            child: Text(
                              "${chapter.id}",
                              style: GoogleFonts.outfit(
                                  fontSize: 8,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              width: 2,
                              color: theme.inkColor.withOpacity(0.1),
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Content Card
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Opacity(
                        opacity: isUnlocked ? 1.0 : 0.6,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    SeerahDetailScreen(chapter: chapter),
                              ),
                            );
                          },
                          child: GlassCard(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    chapter.title,
                                    style: theme.translationTextStyle.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Chapter ${chapter.id}",
                                    style: theme.translationTextStyle.copyWith(
                                      fontSize: 12,
                                      color: theme.inkColor.withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class SeerahDetailScreen extends StatelessWidget {
  final SeerahChapter chapter;

  const SeerahDetailScreen({super.key, required this.chapter});

  @override
  Widget build(BuildContext context) {
    final theme = LivingParchmentTheme.day();
    return Scaffold(
      backgroundColor: theme.marginColor,
      appBar: AppBar(
        title: Text(chapter.title,
            style: theme.hadithTextStyle.copyWith(fontSize: 18)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: theme.inkColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Text(
          chapter.content,
          style: theme.translationTextStyle.copyWith(fontSize: 18, height: 1.8),
        ),
      ),
    );
  }
}
