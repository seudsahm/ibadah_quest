import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/log_entity.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quest_provider.g.dart';

@riverpod
Stream<List<QuestEntity>> questsStream(QuestsStreamRef ref) async* {
  final activeUser = ref.watch(familyServiceProvider).value;
  if (activeUser == null) {
    yield [];
    return;
  }

  final db = await ref.watch(localDbProvider.future);

  // Get completed quest IDs for this user today
  final now = DateTime.now();
  final todayStart = DateTime(now.year, now.month, now.day);

  final qStream = db.questEntitys.where().watch(fireImmediately: true);

  await for (final _ in qStream) {
    final logs = await db.logEntitys
        .filter()
        .userIdEqualTo(activeUser.id)
        .timestampGreaterThan(todayStart)
        .findAll();
    final completedIds = logs.map((l) => l.questId).toSet();

    final allQuests = await db.questEntitys.where().findAll();
    yield allQuests.where((q) => !completedIds.contains(q.id)).toList();
  }
}
