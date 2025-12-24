import 'package:isar/isar.dart';

part 'duel_entity.g.dart';

enum DuelStatus {
  pending, // Waiting for opponent to accept
  active, // Both accepted, in progress
  completed, // A winner has been declared (or both completed)
  rejected, // Opponent declined
  cancelled, // Creator cancelled
}

@collection
class DuelEntity {
  Id id = Isar.autoIncrement;

  @Index()
  late String familyId;

  late String creatorId; // Child ID who started custom duel
  late String opponentId; // Target Child ID

  late String title;
  String? description;

  int rewardCoins = 0; // The prize for winning

  @Enumerated(EnumType.name)
  DuelStatus status = DuelStatus.pending;

  String? winnerId; // ID of the winner

  DateTime createdAt = DateTime.now();
  DateTime? updatedAt;

  // Sync Fields
  String? deviceGuid;

  // Note: Isar doesn't easily support mixed-type indexes typically,
  // but we can query by these fields manually or standard indexes.
}
