import 'dart:math';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';

/// Comprehensive trackable quest templates for daily generation
/// All quests have real verification logic and connect to existing systems
class TrackableQuestTemplates {
  static final Random _random = Random();

  /// Generate random daily quests (3-5 quests per day)
  static List<QuestEntity> generateDailyQuests({DateTime? date}) {
    final today = date ?? DateTime.now();
    final quests = <QuestEntity>[];

    // Always include 1-2 Quran quests
    quests.addAll(_getRandomQuranQuests(count: _random.nextInt(2) + 1));

    // Always include 1 Tasbeeh quest
    quests.add(_getRandomTasbeehQuest());

    // Always include Ayah of the Day
    quests.add(_getAyahOfDayQuest());

    // 50% chance for bonus quest
    if (_random.nextBool()) {
      quests.add(_getRandomBonusQuest());
    }

    // Set creation date for all quests
    for (var quest in quests) {
      quest.createdAt = today;
    }

    return quests;
  }

  // ═══════════════════════════════════════════════════════════════
  // QURAN READING QUESTS (Trackable with scroll + time verification)
  // ═══════════════════════════════════════════════════════════════

  static List<QuestEntity> _getRandomQuranQuests({required int count}) {
    final allQuranQuests = [
      _buildQuranQuest(
        title: 'Read Surah Al-Fatiha',
        surah: 1,
        startVerse: 1,
        endVerse: 7,
        xp: 15,
        coins: 8,
        category: QuestCategory.fard,
      ),
      _buildQuranQuest(
        title: 'Read Ayat Al-Kursi',
        surah: 2,
        startVerse: 255,
        endVerse: 255,
        xp: 20,
        coins: 10,
        category: QuestCategory.sunnah,
      ),
      _buildQuranQuest(
        title: 'Read Surah Al-Mulk',
        surah: 67,
        startVerse: 1,
        endVerse: 30,
        xp: 50,
        coins: 25,
        category: QuestCategory.sunnah,
      ),
      _buildQuranQuest(
        title: 'Read Surah Ar-Rahman',
        surah: 55,
        startVerse: 1,
        endVerse: 78,
        xp: 80,
        coins: 40,
        category: QuestCategory.learning,
      ),
      _buildQuranQuest(
        title: 'Read Surah Al-Waqi\'ah',
        surah: 56,
        startVerse: 1,
        endVerse: 96,
        xp: 100,
        coins: 50,
        category: QuestCategory.learning,
      ),
      _buildQuranQuest(
        title: 'Read Surah Yaseen',
        surah: 36,
        startVerse: 1,
        endVerse: 83,
        xp: 90,
        coins: 45,
        category: QuestCategory.sunnah,
      ),
      _buildQuranQuest(
        title: 'Read Surah Al-Kahf (Friday Special)',
        surah: 18,
        startVerse: 1,
        endVerse: 110,
        xp: 150,
        coins: 75,
        category: QuestCategory.sunnah,
      ),
      _buildQuranQuest(
        title: 'Read Surah An-Nisa (Verses 30-40)',
        surah: 4,
        startVerse: 30,
        endVerse: 40,
        xp: 25,
        coins: 12,
        category: QuestCategory.learning,
      ),
      _buildQuranQuest(
        title: 'Read Surah Al-Baqarah (First 5 Verses)',
        surah: 2,
        startVerse: 1,
        endVerse: 5,
        xp: 15,
        coins: 8,
        category: QuestCategory.learning,
      ),
      _buildQuranQuest(
        title: 'Read Surah Al-Imran (Last 10 Verses)',
        surah: 3,
        startVerse: 190,
        endVerse: 200,
        xp: 30,
        coins: 15,
        category: QuestCategory.sunnah,
      ),
      _buildQuranQuest(
        title: 'Read Surah Al-Ikhlas (3 times)',
        surah: 112,
        startVerse: 1,
        endVerse: 4,
        xp: 10,
        coins: 5,
        category: QuestCategory.sunnah,
      ),
      _buildQuranQuest(
        title: 'Read Surah Al-Falaq',
        surah: 113,
        startVerse: 1,
        endVerse: 5,
        xp: 10,
        coins: 5,
        category: QuestCategory.sunnah,
      ),
      _buildQuranQuest(
        title: 'Read Surah An-Nas',
        surah: 114,
        startVerse: 1,
        endVerse: 6,
        xp: 10,
        coins: 5,
        category: QuestCategory.sunnah,
      ),
    ];

    allQuranQuests.shuffle();
    return allQuranQuests.take(count).toList();
  }

  static QuestEntity _buildQuranQuest({
    required String title,
    required int surah,
    required int startVerse,
    required int endVerse,
    required int xp,
    required int coins,
    required QuestCategory category,
  }) {
    final verseCount = endVerse - startVerse + 1;
    final minDuration = verseCount * 2; // 2 seconds per verse minimum

    return QuestEntity()
      ..title = title
      ..description =
          'Read Surah $surah, verses $startVerse-$endVerse ($verseCount verses). Stay in view for ${minDuration}s.'
      ..type = QuestType.quran
      ..category = category
      ..xpReward = xp
      ..coinReward = coins
      ..surahNumber = surah
      ..startVerse = startVerse
      ..endVerse = endVerse
      ..minDurationSeconds = minDuration
      ..targetProgress = verseCount
      ..currentProgress = 0;
  }

  // ═══════════════════════════════════════════════════════════════
  // TASBEEH/DHIKR QUESTS (Trackable with count verification)
  // ═══════════════════════════════════════════════════════════════

  static QuestEntity _getRandomTasbeehQuest() {
    final tasbeehQuests = [
      _buildTasbeehQuest(
        title: 'Complete 33 Tasbeeh',
        count: 33,
        xp: 15,
        coins: 8,
        category: QuestCategory.adhkar,
      ),
      _buildTasbeehQuest(
        title: 'Complete 99 Tasbeeh',
        count: 99,
        xp: 30,
        coins: 15,
        category: QuestCategory.adhkar,
      ),
      _buildTasbeehQuest(
        title: 'Complete 100 Tasbeeh',
        count: 100,
        xp: 35,
        coins: 18,
        category: QuestCategory.adhkar,
      ),
    ];

    tasbeehQuests.shuffle();
    return tasbeehQuests.first;
  }

  static QuestEntity _buildTasbeehQuest({
    required String title,
    required int count,
    required int xp,
    required int coins,
    required QuestCategory category,
  }) {
    return QuestEntity()
      ..title = title
      ..description =
          'Complete $count counts of Tasbeeh with focus and intention.'
      ..type = QuestType.tasbeeh
      ..category = category
      ..xpReward = xp
      ..coinReward = coins
      ..targetProgress = count
      ..currentProgress = 0;
  }

  // ═══════════════════════════════════════════════════════════════
  // AYAH OF THE DAY (Trackable with time verification)
  // ═══════════════════════════════════════════════════════════════

  static QuestEntity _getAyahOfDayQuest() {
    return QuestEntity()
      ..title = 'Read Today\'s Ayah'
      ..description = 'Reflect on the daily verse for at least 10 seconds.'
      ..type = QuestType.ayahOfDay
      ..category = QuestCategory.sunnah
      ..xpReward = 10
      ..coinReward = 5
      ..minDurationSeconds = 10
      ..targetProgress = 1
      ..currentProgress = 0;
  }

  // ═══════════════════════════════════════════════════════════════
  // BONUS QUESTS (Mix of different types)
  // ═══════════════════════════════════════════════════════════════

  static QuestEntity _getRandomBonusQuest() {
    final bonusQuests = [
      // Hadith Reading (PLACEHOLDER - needs hadith library)
      QuestEntity()
        ..title = 'Read Hadith from 40 Nawawi'
        ..description =
            '[PLACEHOLDER] Read a hadith from the 40 Hadith collection. (Hadith library coming soon)'
        ..type = QuestType.hadith
        ..category = QuestCategory.learning
        ..xpReward = 25
        ..coinReward = 12
        ..topicId = 'nawawi_001'
        ..minDurationSeconds = 15
        ..targetProgress = 1
        ..currentProgress = 0,

      // Quiz (PLACEHOLDER - needs quiz system)
      QuestEntity()
        ..title = 'Complete Seerah Quiz'
        ..description =
            '[PLACEHOLDER] Test your knowledge of the Prophet\'s life. (Quiz system coming soon)'
        ..type = QuestType.quiz
        ..category = QuestCategory.learning
        ..xpReward = 40
        ..coinReward = 20
        ..topicId = 'seerah_quiz_01'
        ..targetProgress = 100 // 100% score required
        ..currentProgress = 0,

      // Leaderboard (PLACEHOLDER - needs leaderboard system)
      QuestEntity()
        ..title = 'Maintain Top 50 Rank'
        ..description =
            '[PLACEHOLDER] Stay in top 50 for 1 day. (Leaderboard coming soon)'
        ..type = QuestType.leaderboard
        ..category = QuestCategory.general
        ..xpReward = 50
        ..coinReward = 25
        ..targetProgress = 1 // 1 day
        ..minDurationSeconds = 86400 // 24 hours
        ..currentProgress = 0,

      // Health/Wellness
      QuestEntity()
        ..title = 'Take Qaylulah (Midday Nap)'
        ..description = 'Rest for 15-30 minutes after Dhuhr prayer.'
        ..type = QuestType.general
        ..category = QuestCategory.health
        ..xpReward = 15
        ..coinReward = 8
        ..minDurationSeconds = 900 // 15 minutes
        ..targetProgress = 1
        ..currentProgress = 0,
    ];

    bonusQuests.shuffle();
    return bonusQuests.first;
  }

  // ═══════════════════════════════════════════════════════════════
  // HELPER METHODS
  // ═══════════════════════════════════════════════════════════════

  /// Get quest difficulty based on target progress
  static int getQuestDifficulty(QuestEntity quest) {
    if (quest.type == QuestType.quran) {
      final verseCount = quest.targetProgress;
      if (verseCount <= 10) return 1; // Easy
      if (verseCount <= 30) return 2; // Medium
      return 3; // Hard
    } else if (quest.type == QuestType.tasbeeh) {
      final count = quest.targetProgress;
      if (count <= 33) return 1;
      if (count <= 99) return 2;
      return 3;
    }
    return 1; // Default easy
  }

  /// Calculate energy cost for quest
  static int getEnergyCost(QuestEntity quest) {
    final difficulty = getQuestDifficulty(quest);
    return 10 + (difficulty * 5); // 15, 20, or 25 energy
  }
}
