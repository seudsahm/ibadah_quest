import 'package:isar/isar.dart';

part 'dhikr_entity.g.dart';

@collection
class DhikrEntity {
  Id id = Isar.autoIncrement;

  @Index()
  late String title;

  @Index()
  late int userId;

  late int currentCount;
  late int targetCount;

  DateTime? lastUpdated;

  DhikrEntity({
    required this.userId,
    this.title = 'SubhanAllah',
    this.currentCount = 0,
    this.targetCount = 33,
    this.lastUpdated,
  });
}
