import 'package:isar/isar.dart';

part 'user_entity.g.dart';

enum UserRole { member, admin }

@collection
class UserEntity {
  Id id = Isar.autoIncrement;

  String name = 'Guest';

  @Enumerated(EnumType.ordinal)
  UserRole role = UserRole.member;

  int xp = 0;
  int level = 1;

  int coins = 0;
  int currentStreak = 0;
  DateTime? lastLogDate;

  // Noor Energy System (F04)
  int noorEnergy = 100; // Daily action limit/boost
  DateTime? lastEnergyRegen;

  bool isQaylulahAlarmEnabled = false;

  // Phase 3: Family & Privacy
  bool isAdmin = false;
  String? hashedPin;
  String? familyId;

  String avatarId = 'default_avatar';
  String? groupId;

  // Phase 3.3: Halal Duels
  int duelWins = 0;
  int duelsParticipated = 0;

  // Phase 15: Advanced Gamification
  String scholarRank = 'Student'; // Student, Researcher, Faqih
  int scholarXp = 0;

  List<String> unlockedCosmetics = [];
  List<String> equippedCosmetics = [];
}
