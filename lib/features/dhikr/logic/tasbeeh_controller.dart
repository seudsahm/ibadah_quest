import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/dhikr/data/models/dhikr_entity.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/quests/logic/quest_controller.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/services.dart';

part 'tasbeeh_controller.g.dart';

@riverpod
class TasbeehController extends _$TasbeehController {
  @override
  FutureOr<DhikrEntity?> build() async {
    final activeUser = ref.watch(familyServiceProvider).value;
    if (activeUser == null) return null;

    final db = await ref.watch(localDbProvider.future);
    // Return the last used dhikr for THIS user or default
    return await db.dhikrEntitys
            .filter()
            .userIdEqualTo(activeUser.id)
            .sortByLastUpdatedDesc()
            .findFirst() ??
        await _initDhikr(db, 'SubhanAllah', activeUser.id);
  }

  Future<DhikrEntity> _initDhikr(Isar db, String title, int userId) async {
    final initial = DhikrEntity(
      userId: userId,
      title: title,
      currentCount: 0,
      targetCount: 33,
    );
    await db.writeTxn(() => db.dhikrEntitys.put(initial));
    return initial;
  }

  Future<void> switchDhikr(String title) async {
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser == null) return;

    final db = await ref.read(localDbProvider.future);
    var dhikr = await db.dhikrEntitys
        .filter()
        .userIdEqualTo(activeUser.id)
        .titleEqualTo(title)
        .findFirst();

    if (dhikr == null) {
      dhikr = await _initDhikr(db, title, activeUser.id);
    }

    dhikr.lastUpdated = DateTime.now();
    await db.writeTxn(() => db.dhikrEntitys.put(dhikr!));
    state = AsyncData(dhikr);
  }

  Future<void> increment() async {
    final dhikr = state.value;
    final activeUser = ref.read(familyServiceProvider).value;
    if (dhikr == null || activeUser == null) return;

    // Stop if at limit
    if (dhikr.currentCount >= dhikr.targetCount) return;

    // Haptic feedback
    HapticFeedback.lightImpact();

    final db = await ref.read(localDbProvider.future);
    final updated = DhikrEntity(
      userId: dhikr.userId,
      title: dhikr.title,
      currentCount: dhikr.currentCount + 1,
      targetCount: dhikr.targetCount,
      lastUpdated: DateTime.now(),
    )..id = dhikr.id;

    await db.writeTxn(() => db.dhikrEntitys.put(updated));
    state = AsyncData(updated);

    if (updated.currentCount == updated.targetCount) {
      HapticFeedback.heavyImpact();
      await ref
          .read(questControllerProvider.notifier)
          .completeQuest(QuestEntity()
            ..title = 'Tasbeeh: ${updated.title}'
            ..xpReward = 10);
    }
  }

  Future<void> reset() async {
    final dhikr = state.value;
    if (dhikr == null) return;

    final db = await ref.read(localDbProvider.future);
    final updated = DhikrEntity(
      userId: dhikr.userId,
      title: dhikr.title,
      currentCount: 0,
      targetCount: dhikr.targetCount,
      lastUpdated: DateTime.now(),
    )..id = dhikr.id;

    await db.writeTxn(() => db.dhikrEntitys.put(updated));
    state = AsyncData(updated);
  }
}
