import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/quests/data/trackable_quest_templates.dart';
import 'package:ibadah_quest/features/quests/logic/quest_controller.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'daily_quest_service.g.dart';

@Riverpod(keepAlive: true)
class DailyQuestService extends _$DailyQuestService {
  @override
  Future<List<QuestEntity>> build() async {
    await _seedDailyQuests();
    return _getActiveQuests();
  }

  Future<List<QuestEntity>> _getActiveQuests() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return [];

    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    return await db.questEntitys
        .filter()
        .userIdEqualTo(user.id)
        .createdAtBetween(startOfDay, today.add(const Duration(days: 1)))
        .sortByCreatedAt()
        .findAll();
  }

  Future<void> _seedDailyQuests() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    // Check if quests already seeded today
    final existingQuests = await db.questEntitys
        .filter()
        .userIdEqualTo(user.id)
        .createdAtBetween(startOfDay, today.add(const Duration(days: 1)))
        .findAll();

    if (existingQuests.isNotEmpty) return;

    // Generate quests using trackable templates
    final quests = TrackableQuestTemplates.generateDailyQuests(date: today);

    // Assign user ID to all quests
    for (final quest in quests) {
      quest.userId = user.id;
    }

    await db.writeTxn(() async {
      for (final quest in quests) {
        await db.questEntitys.put(quest);
      }
    });

    debugPrint('Generated ${quests.length} trackable quests for today');
    ref.invalidateSelf();
  }

  QuestEntity _createAyahOfDayQuest(int userId) {
    final random = Random();
    final surah = random.nextInt(114) + 1; // 1-114
    // Simplified: pick random verse (in real app, check surah length)
    final verse = random.nextInt(20) + 1;

    return QuestEntity()
      ..title = 'Ayah of the Day'
      ..description = 'Read today\'s selected verse'
      ..type = QuestType.ayahOfDay
      ..surahNumber = surah
      ..startVerse = verse
      ..endVerse = verse
      ..targetProgress = 1
      ..minDurationSeconds = 10
      ..xpReward = 20
      ..coinReward = 5
      ..userId = userId
      ..frequency = QuestFrequency.daily;
  }

  QuestEntity _createTasbeehQuest(int userId) {
    return QuestEntity()
      ..title = 'Recite SubhanAllah 33 times'
      ..description = 'Use the Tasbeeh counter'
      ..type = QuestType.tasbeeh
      ..targetProgress = 33
      ..xpReward = 30
      ..coinReward = 6
      ..userId = userId
      ..frequency = QuestFrequency.daily;
  }

  QuestEntity _createQuranReadingQuest(int userId) {
    final random = Random();

    // Curated list of important surahs
    final curatedSurahs = [
      {'surah': 2, 'name': 'Al-Baqarah', 'verses': 286},
      {'surah': 3, 'name': 'Ali \'Imran', 'verses': 200},
      {'surah': 4, 'name': 'An-Nisa', 'verses': 176},
      {'surah': 18, 'name': 'Al-Kahf', 'verses': 110},
      {'surah': 36, 'name': 'Ya-Sin', 'verses': 83},
    ];

    final selected = curatedSurahs[random.nextInt(curatedSurahs.length)];
    final maxVerse = selected['verses'] as int;
    final startVerse = random.nextInt(maxVerse - 10) + 1;
    final endVerse = startVerse + 9; // Read 10 verses

    return QuestEntity()
      ..title = 'Read ${selected['name']} ${startVerse}-${endVerse}'
      ..description = 'Read 10 verses from Surah ${selected['name']}'
      ..type = QuestType.quran
      ..surahNumber = selected['surah'] as int
      ..startVerse = startVerse
      ..endVerse = endVerse
      ..targetProgress = 10
      ..minDurationSeconds = 30
      ..xpReward = 50
      ..coinReward = 10
      ..userId = userId
      ..frequency = QuestFrequency.daily;
  }

  /// Mark quest as started (user clicked "Start Quest" button)
  Future<void> startQuest(int questId) async {
    final db = await ref.read(localDbProvider.future);
    final quest = await db.questEntitys.get(questId);
    if (quest == null) return;

    // You can add a "startedAt" field if needed for analytics
    debugPrint('Quest started: ${quest.title}');
  }

  /// Update quest progress (called from tracking logic)
  Future<void> updateProgress(int questId, int progress) async {
    final db = await ref.read(localDbProvider.future);
    final quest = await db.questEntitys.get(questId);
    if (quest == null || quest.isCompleted) return;

    quest.currentProgress = progress;

    if (quest.currentProgress >= quest.targetProgress) {
      quest.isCompleted = true;
      quest.completedAt = DateTime.now();

      await db.writeTxn(() => db.questEntitys.put(quest));

      // Award rewards
      await ref.read(questControllerProvider.notifier).completeQuest(quest);

      debugPrint('Quest completed: ${quest.title}');
    } else {
      await db.writeTxn(() => db.questEntitys.put(quest));
    }

    ref.invalidateSelf();
  }

  /// Increment progress by 1 (for simple tracking)
  Future<void> incrementProgress(int questId) async {
    final db = await ref.read(localDbProvider.future);
    final quest = await db.questEntitys.get(questId);
    if (quest == null || quest.isCompleted) return;

    await updateProgress(questId, quest.currentProgress + 1);
  }

  /// Check if there's an active quest for a specific action
  /// Returns quest ID if found, null otherwise
  Future<int?> getActiveQuestForAction({
    required QuestType type,
    int? surahNumber,
    int? startVerse,
    int? endVerse,
  }) async {
    final quests = state.value ?? [];

    for (final quest in quests) {
      if (quest.isCompleted) continue;
      if (quest.type != type) continue;

      if (type == QuestType.quran) {
        if (quest.surahNumber == surahNumber &&
            quest.startVerse == startVerse &&
            quest.endVerse == endVerse) {
          return quest.id;
        }
      } else if (type == QuestType.ayahOfDay) {
        if (quest.surahNumber == surahNumber &&
            quest.startVerse == startVerse) {
          return quest.id;
        }
      } else {
        return quest.id; // For tasbeeh, etc.
      }
    }

    return null;
  }
}
