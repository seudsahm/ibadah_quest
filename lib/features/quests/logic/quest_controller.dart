import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/log_entity.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/features/gamification/logic/badge_service.dart';
import 'package:ibadah_quest/features/streaks/logic/streak_service.dart';
import 'package:ibadah_quest/features/streaks/data/models/streak_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:jhijri/jhijri.dart';

part 'quest_controller.g.dart';

@riverpod
class QuestController extends _$QuestController {
  @override
  FutureOr<void> build() async {
    // Watch season to reactively inject quests
    final currentSeason = ref.watch(seasonManagerProvider);

    // Check if we need to inject Eid Quest
    if (currentSeason == SeasonID.season_eid_fitr ||
        currentSeason == SeasonID.season_eid_adha) {
      await _injectEidQuest(currentSeason);
    } else if (currentSeason == SeasonID.season_sunnah) {
      await _injectSunnahQuest();
    } else if (currentSeason == SeasonID.season_ashura) {
      await _injectAshuraQuest();
    }
  }

  Future<void> _injectEidQuest(SeasonID season) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    final questTitle = season == SeasonID.season_eid_fitr
        ? 'Perform Eid al-Fitr Prayer'
        : 'Perform Eid al-Adha Prayer';

    // Check if quest already exists
    final existing =
        await db.questEntitys.filter().titleEqualTo(questTitle).findAll();

    if (existing.isNotEmpty) return;

    // Create new Quest
    final newQuest = QuestEntity()
      ..title = questTitle
      ..description = 'Attend the Eid prayer with your community and celebrate!'
      ..xpReward = 500 // Big reward for Eid!
      ..coinReward = 100
      ..category = QuestCategory.seasonal
      ..frequency = QuestFrequency.oneTime
      ..seasonId = season.toString();

    await db.writeTxn(() async {
      await db.questEntitys.put(newQuest);
    });
  }

  Future<void> _injectSunnahQuest() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    const questTitle = 'Weekly Sunnah Fasting';

    // Check if quest already exists
    final existing =
        await db.questEntitys.filter().titleEqualTo(questTitle).findAll();

    if (existing.isNotEmpty) return;

    // Create new Quest
    final newQuest = QuestEntity()
      ..title = questTitle
      ..description = 'Deeds are raised today! Fast and earn extra rewards.'
      ..xpReward = 250
      ..coinReward = 50
      ..category = QuestCategory.sunnah
      ..frequency = QuestFrequency.weekly // Recurring!
      ..seasonId = SeasonID.season_sunnah.toString();

    await db.writeTxn(() async {
      await db.questEntitys.put(newQuest);
    });
  }

  Future<void> _injectAshuraQuest() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    const questTitle = 'Ashura Fasting: Atonement';

    final existing =
        await db.questEntitys.filter().titleEqualTo(questTitle).findAll();

    if (existing.isNotEmpty) return;

    final newQuest = QuestEntity()
      ..title = questTitle
      ..description = 'Fasting this day expiates sins of the previous year.'
      ..xpReward = 1000 // Huge reward
      ..coinReward = 200
      ..category = QuestCategory.seasonal
      ..frequency = QuestFrequency.oneTime
      ..seasonId = SeasonID.season_ashura.toString();

    await db.writeTxn(() async {
      await db.questEntitys.put(newQuest);
    });
  }

  Future<void> completeQuest(QuestEntity quest) async {
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser == null) return;

    final db = await ref.read(localDbProvider.future);

    // Get Seasonal Multiplier
    final season = ref.read(seasonManagerProvider);
    double multiplier = 1.0;

    if (season == SeasonID.season_ramadan) {
      multiplier = 2.0; // Ramadan Double Rewards!
    } else if (season == SeasonID.season_eid_fitr ||
        season == SeasonID.season_eid_adha ||
        season == SeasonID.season_hajj ||
        season == SeasonID.season_ashura) {
      multiplier = 1.5; // High days
    } else if (season == SeasonID.season_sunnah) {
      multiplier = 1.25;
    } else if (season == SeasonID.season_shaban) {
      // Gradual increase for Sha'ban
      final now = JHijri.now();
      if (now.month == 8) {
        if (now.day <= 15) {
          multiplier = 1.1; // Warmup
        } else {
          multiplier = 1.25; // Getting serious
        }
      } else {
        multiplier = 1.1; // Fallback
      }
    }

    final int earnedXp = (quest.xpReward * multiplier).round();
    final int earnedCoins = (quest.coinReward * multiplier).round();

    await db.writeTxn(() async {
      // 2. Update XP & Coins
      activeUser.xp += earnedXp;
      activeUser.coins += earnedCoins;

      // Level Up Logic
      final nextLevelXp = activeUser.level * 100;
      if (activeUser.xp >= nextLevelXp) {
        activeUser.level++;
        // Bonus coins for leveling up
        activeUser.coins += 50;
      }

      await db.userEntitys.put(activeUser);

      // 3. Create Log
      final log = LogEntity()
        ..questId = quest.id
        ..userId = activeUser.id
        ..timestamp = DateTime.now()
        ..earnedXp = earnedXp
        ..isCompleted = true;

      await db.logEntitys.put(log);
    });

    // Refresh user state
    ref.invalidate(familyServiceProvider);

    // Record quest streak
    await ref
        .read(streakServiceProvider.notifier)
        .recordActivity(StreakType.quest);

    // Check Badges
    ref.read(badgeServiceProvider.notifier).checkBadges();
  }
}
