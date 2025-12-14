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

  String avatarId = 'default_avatar';

  String? groupId;
}
