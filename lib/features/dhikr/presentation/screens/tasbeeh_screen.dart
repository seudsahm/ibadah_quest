import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/dhikr/logic/tasbeeh_controller.dart';
import 'package:flutter/services.dart';

class TasbeehScreen extends ConsumerWidget {
  final int? fromQuest;

  const TasbeehScreen({super.key, this.fromQuest});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tasbeehControllerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text('Digital Tasbeeh',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1E293B)),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort, color: Color(0xFF1E293B)),
            color: Colors.white,
            onSelected: (title) =>
                ref.read(tasbeehControllerProvider.notifier).switchDhikr(title),
            itemBuilder: (context) => [
              'SubhanAllah',
              'Alhamdulillah',
              'AllahuAkbar',
              'La ilaha illallah',
              'Astaghfirullah',
            ]
                .map((s) => PopupMenuItem(
                    value: s, child: Text(s, style: GoogleFonts.outfit())))
                .toList(),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFF1E293B)),
            onPressed: () =>
                ref.read(tasbeehControllerProvider.notifier).reset(),
          ),
        ],
      ),
      body: state.when(
        data: (dhikr) {
          if (dhikr == null) return const Center(child: Text('Loading...'));

          final progress = dhikr.currentCount / dhikr.targetCount;

          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              ref.read(tasbeehControllerProvider.notifier).increment();
            },
            behavior: HitTestBehavior.opaque,
            child: SizedBox.expand(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(dhikr.title,
                      style: GoogleFonts.amiri(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: NoorPalette.emeraldInk)),
                  const SizedBox(height: 40),

                  // The Ring
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Background Ring
                      Container(
                        width: 280,
                        height: 280,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.grey.shade200, width: 20)),
                      ),
                      // Progress Ring
                      SizedBox(
                        width: 280,
                        height: 280,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 20,
                          backgroundColor: Colors.transparent,
                          valueColor: AlwaysStoppedAnimation<Color>(
                              NoorPalette.emeraldInk),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      // Inner Content
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                  color:
                                      NoorPalette.emeraldInk.withOpacity(0.1),
                                  blurRadius: 30,
                                  spreadRadius: 5)
                            ]),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('${dhikr.currentCount}',
                                style: GoogleFonts.outfit(
                                    fontSize: 60,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF1E293B))),
                            Text('/ ${dhikr.targetCount}',
                                style: GoogleFonts.outfit(
                                    fontSize: 16, color: Colors.grey)),
                          ],
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 60),
                  Text('Tap anywhere to count',
                      style: GoogleFonts.outfit(color: Colors.grey.shade400)),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(
            child: CircularProgressIndicator(color: NoorPalette.emeraldInk)),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
