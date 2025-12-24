import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/log_entity.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quest_controller.g.dart';

@riverpod
class QuestController extends _$QuestController {
  @override
  FutureOr<void> build() {
    // No state to maintain explicitly, purely transactional
  }

  Future<void> completeQuest(QuestEntity quest) async {
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser == null) return;

    final db = await ref.read(localDbProvider.future);

    await db.writeTxn(() async {
      // 2. Update XP
      activeUser.xp += quest.xpReward;
      await db.userEntitys.put(activeUser);

      // 3. Create Log
      final log = LogEntity()
        ..questId = quest.id
        ..userId = activeUser.id
        ..timestamp = DateTime.now()
        ..earnedXp = quest.xpReward
        ..isCompleted = true;

      await db.logEntitys.put(log);
    });
  }
}
