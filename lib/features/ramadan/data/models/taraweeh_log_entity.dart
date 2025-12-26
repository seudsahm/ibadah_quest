import 'package:isar/isar.dart';

part 'taraweeh_log_entity.g.dart';

@collection
class TaraweehLogEntity {
  Id id = Isar.autoIncrement;

  late int userId;

  late DateTime date; // The night this log is for

  int rakaatCompleted = 0; // 8, 12, or 20 typically

  bool completedWitr = false;

  String? notes; // Optional personal notes

  int durationMinutes = 0; // Time spent in Taraweeh

  bool prayedAtMosque = false;

  DateTime? createdAt;

  @ignore
  bool get isComplete => rakaatCompleted >= 8 && completedWitr;
}
