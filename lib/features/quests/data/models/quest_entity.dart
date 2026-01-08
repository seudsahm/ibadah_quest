import 'package:isar/isar.dart';

part 'quest_entity.g.dart';

enum QuestFrequency {
  daily,
  weekly,
  monthly, // e.g. finish Quran once a month
  oneTime,
}

enum QuestType {
  quran, // Read specific verses
  learning, // Complete learning topic
  tasbeeh, // Dhikr counts
  prayer, // Prayer-related
  ayahOfDay, // Daily ayah reading
  hadith, // Read specific hadith (placeholder)
  quiz, // Complete quiz (placeholder)
  leaderboard, // Maintain rank (placeholder)
  general, // Other trackable tasks
}

enum QuestCategory {
  fard, // Obligatory acts
  sunnah, // Recommended acts
  adhkar, // Remembrance/Dhikr
  fasting, // Fasting-related
  health, // Physical wellness
  learning, // Knowledge acquisition
  seasonal, // Special occasions
  general, // Miscellaneous
}

@collection
class QuestEntity {
  Id id = Isar.autoIncrement;

  late String title;

  String? description;

  int xpReward = 10;

  int coinReward = 5;

  @Enumerated(EnumType.ordinal)
  QuestCategory category = QuestCategory.general;

  @Enumerated(EnumType.ordinal)
  QuestFrequency frequency = QuestFrequency.daily;

  @Enumerated(EnumType.ordinal)
  QuestType type = QuestType.general;

  /// If true, this quest disappears after completion (e.g. "Tutorial")
  bool isOneTime = false;

  /// Optional: Link this quest to a specific season (e.g. only visible in Ramadan)
  String? seasonId;

  // === PROGRESS TRACKING ===

  /// Current progress (e.g., verses read, seconds spent)
  int currentProgress = 0;

  /// Target to complete (e.g., 10 verses, 30 seconds)
  int targetProgress = 1;

  /// Is this quest completed?
  bool isCompleted = false;

  /// When was it completed?
  DateTime? completedAt;

  /// When was it created/assigned?
  DateTime createdAt = DateTime.now();

  // === QUEST PARAMETERS (for tracking) ===

  /// For Quran quests: Surah number (1-114)
  int? surahNumber;

  /// For Quran quests: Start verse
  int? startVerse;

  /// For Quran quests: End verse
  int? endVerse;

  /// For Learning quests: Topic ID or path
  String? topicId;

  /// For time-based quests: Minimum duration in seconds
  int? minDurationSeconds;

  /// User ID (for multi-user support)
  int? userId;
}
