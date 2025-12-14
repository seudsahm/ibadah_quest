import 'package:isar/isar.dart';

part 'log_entity.g.dart';

@collection
class LogEntity {
  Id id = Isar.autoIncrement;

  /// The ID of the generic Quest being logged
  late int questId;

  /// The User who performed the action
  late int userId;

  /// When the action was performed
  late DateTime timestamp;

  /// Whether it was successfully finished
  bool isCompleted = true;

  /// How much XP was actually awarded (snapshot, in case quest rewards change later)
  int earnedXp = 0;
}
