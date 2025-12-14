import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/data/models/log_entity.dart';
import 'package:ibadah_quest/data/models/quest_entity.dart';
import 'package:ibadah_quest/data/models/user_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quest_controller.g.dart';

@riverpod
class QuestController extends _$QuestController {
  @override
  FutureOr<void> build() {
    // No state to maintain explicitly, purely transactional
  }

  Future<void> completeQuest(QuestEntity quest) async {
    final db = await ref.read(localDbProvider.future);

    await db.writeTxn(() async {
      // 1. Get Current User
      final user = await db.userEntitys.where().findFirst();
      if (user != null) {
        // 2. Update XP
        user.xp += quest.xpReward;
        await db.userEntitys.put(user);

        // 3. Create Log
        final log = LogEntity()
          ..questId = quest.id
          ..userId = user.id
          ..timestamp = DateTime.now()
          ..earnedXp = quest.xpReward
          ..isCompleted = true;

        await db.logEntitys.put(log);
      }
    });
  }
}
