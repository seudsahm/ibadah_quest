import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/quran/data/models/khitmah_settings.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'khitmah_controller.g.dart';

@riverpod
class KhitmahController extends _$KhitmahController {
  @override
  FutureOr<KhitmahSettings?> build() async {
    final user = ref.watch(familyServiceProvider).value;
    if (user == null) return null;

    final db = await ref.watch(localDbProvider.future);

    // Find settings for this user
    KhitmahSettings? settings =
        await db.khitmahSettings.filter().userIdEqualTo(user.id).findFirst();

    // If no settings exist yet, create default
    if (settings == null) {
      settings = KhitmahSettings()
        ..userId = user.id
        ..targetCompletions = 1
        ..currentPagesRead = 0
        ..startDate = DateTime.now(); // Assume starting now or Ramadan 1st

      await db.writeTxn(() async {
        await db.khitmahSettings.put(settings!);
      });
    }

    return settings;
  }

  Future<void> setCompletions(int completions) async {
    final db = await ref.read(localDbProvider.future);
    final current = state.value;
    if (current == null) return;

    current.targetCompletions = completions;

    await db.writeTxn(() async {
      await db.khitmahSettings.put(current);
    });

    ref.invalidateSelf();
  }

  Future<void> updatePagesRead(int pages) async {
    final db = await ref.read(localDbProvider.future);
    final current = state.value;
    if (current == null) return;

    current.currentPagesRead = pages;

    await db.writeTxn(() async {
      await db.khitmahSettings.put(current);
    });

    ref.invalidateSelf();
  }

  // Pacing Logic
  KhitmahPacing getPacing() {
    final settings = state.value;
    if (settings == null)
      return const KhitmahPacing(dailyGoal: 20, perPrayer: 4);

    final totalPages = settings.totalPages;
    const totalDays = 30; // Ramadan standard

    // Simple logic for now: Uniform distribution
    final pagesPerDay = (totalPages / totalDays).ceil();
    final pagesPerPrayer = (pagesPerDay / 5).ceil();

    return KhitmahPacing(
      dailyGoal: pagesPerDay,
      perPrayer: pagesPerPrayer,
    );
  }
}

class KhitmahPacing {
  final int dailyGoal;
  final int perPrayer;

  const KhitmahPacing({required this.dailyGoal, required this.perPrayer});
}
