import 'package:isar/isar.dart';

part 'quest_entity.g.dart';

enum QuestFrequency {
  daily,
  weekly,
  monthly, // e.g. finish Quran once a month
  oneTime,
}

@collection
class QuestEntity {
  Id id = Isar.autoIncrement;

  late String title;

  String? description;

  int xpReward = 10;

  int coinReward = 0;

  String category = 'General';

  @Enumerated(EnumType.ordinal)
  QuestFrequency frequency = QuestFrequency.daily;

  /// If true, this quest disappears after completion (e.g. "Tutorial")
  bool isOneTime = false;

  /// Optional: Link this quest to a specific season (e.g. only visible in Ramadan)
  String? seasonId;
}
