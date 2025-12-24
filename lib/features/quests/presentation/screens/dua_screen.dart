import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/quests/data/models/dua_entity.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:isar/isar.dart';

final duasProvider = StreamProvider<List<DuaEntity>>((ref) async* {
  final db = await ref.watch(localDbProvider.future);
  yield* db.duaEntitys.where().watch(fireImmediately: true);
});

class DuaScreen extends ConsumerWidget {
  const DuaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final duasAsync = ref.watch(duasProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Sacred Duʿāʾs', style: AppStyles.h2),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        child: SafeArea(
          child: duasAsync.when(
            data: (duas) => ListView.builder(
              padding: const EdgeInsets.all(AppDimens.p16),
              itemCount: duas.length,
              itemBuilder: (context, index) {
                final dua = duas[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppDimens.p16),
                  child: GlassCard(
                    padding: const EdgeInsets.all(AppDimens.p20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          dua.title,
                          style:
                              AppStyles.h2.copyWith(color: Colors.cyanAccent),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppDimens.p16),
                        Text(
                          dua.arabic,
                          style: const TextStyle(
                            fontSize: 24,
                            fontFamily:
                                'Amiri', // Assuming an Arabic font is available or fall back
                            color: Colors.white,
                            height: 1.8,
                          ),
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                        ),
                        const SizedBox(height: AppDimens.p12),
                        if (dua.transliteration != null)
                          Text(
                            dua.transliteration!,
                            style: AppStyles.caption.copyWith(
                              fontStyle: FontStyle.italic,
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        const Divider(color: Colors.white24, height: 32),
                        Text(
                          dua.translation,
                          style: AppStyles.body.copyWith(height: 1.4),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppDimens.p12),
                        Wrap(
                          spacing: 8,
                          alignment: WrapAlignment.center,
                          children: dua.tags
                              .map((tag) => Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.white12,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text('#$tag',
                                        style: AppStyles.caption
                                            .copyWith(fontSize: 10)),
                                  ))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) =>
                Center(child: Text('Error: $err', style: AppStyles.body)),
          ),
        ),
      ),
    );
  }
}
