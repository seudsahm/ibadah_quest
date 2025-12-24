import 'package:isar/isar.dart';

part 'redemption_entity.g.dart';

enum RedemptionStatus { pending, approved, rejected }

@Collection()
class RedemptionEntity {
  Id id = Isar.autoIncrement;

  @Index()
  late String familyId;

  @Index()
  late String childId;

  late String childName;

  /// Snapshots key details in case Reward is deleted later
  late String rewardTitle;
  late int costSnapshot;

  late int rewardId; // Reference to original reward

  @Enumerated(EnumType.name)
  RedemptionStatus status = RedemptionStatus.pending;

  DateTime requestDate = DateTime.now();
  DateTime? actionDate;

  /// To sync with Supabase
  DateTime? updatedAt;
}
