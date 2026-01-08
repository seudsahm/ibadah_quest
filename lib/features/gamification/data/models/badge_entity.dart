import 'package:isar/isar.dart';

part 'badge_entity.g.dart';

@collection
class BadgeEntity {
  Id id = Isar.autoIncrement;

  late String title;
  late String description;
  late String iconPath; // Or Asset path

  @Index(unique: true)
  late String badgeId; // Unique string ID (e.g. 'first_prayer')

  DateTime? unlockedAt; // Null = Locked

  bool isSecret = false; // Hidden until unlocked?
}
