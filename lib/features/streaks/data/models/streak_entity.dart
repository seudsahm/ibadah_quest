import 'package:isar/isar.dart';

part 'streak_entity.g.dart';

enum StreakType {
  quran, // Reading Quran daily
  quest, // Completing daily quests
  adhkar, // Morning/Evening adhkar
  tasbeeh, // Daily tasbeeh counts
  prayer, // Prayers on time
  learning, // Daily lessons
}

@collection
class StreakEntity {
  Id id = Isar.autoIncrement;

  /// User ID
  late int userId;

  /// Type of streak
  @Enumerated(EnumType.ordinal)
  late StreakType type;

  /// Current consecutive days
  int currentStreak = 0;

  /// Longest streak ever achieved
  int longestStreak = 0;

  /// Last activity date
  DateTime? lastActivityDate;

  /// When current streak started
  DateTime? streakStartDate;

  /// Is streak currently broken?
  bool isBroken = false;

  /// When streak was broken
  DateTime? brokenDate;

  /// Can user recover this streak? (within 24 hours)
  bool canRecover = false;

  /// Has user already recovered this streak?
  bool hasRecovered = false;

  /// Tawba quest ID for recovery (if applicable)
  int? tawbaQuestId;

  /// Created timestamp
  DateTime createdAt = DateTime.now();

  /// Updated timestamp
  DateTime updatedAt = DateTime.now();
}
