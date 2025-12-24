import 'package:isar/isar.dart';

part 'reward_entity.g.dart';

@Collection()
class RewardEntity {
  Id id = Isar.autoIncrement;

  @Index()
  late String familyId;

  late String title;
  
  late int cost;
  
  /// Path to asset or emoji string
  late String iconPath;
  
  bool isVisible = true;

  /// To sync with Supabase
  DateTime? updatedAt;
}
