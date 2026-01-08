import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/quran/data/models/khitmah_settings.dart';
import 'package:ibadah_quest/features/quran/data/models/reading_session.dart';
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
        ..currentPagesRead = 0; // Legacy field
      // lastReadSurah/Ayah initialized to 1

      await db.writeTxn(() async {
        await db.khitmahSettings.put(settings!);
      });
    }

    return settings;
  }

  // Live-Sync: Updates the user's position as they scroll
  Future<void> updatePosition(int surah, int ayah) async {
    final db = await ref.read(localDbProvider.future);
    final current = state.value;
    if (current == null) return;

    if (current.lastReadSurah == surah && current.lastReadAyah == ayah) return;

    // TODO: Calculate XP based on distance?

    current.lastReadSurah = surah;
    current.lastReadAyah = ayah;

    await db.writeTxn(() async {
      await db.khitmahSettings.put(current);
    });

    // We don't invalidateSelf here to avoid re-rendering the whole UI on every scroll
    // But we might want to update a separate "PositionProvider"
  }
}
