import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/data/models/user_entity.dart';
import 'package:isar/isar.dart';

void main() {
  group('UserEntity', () {
    test('should have correct default values', () {
      final user = UserEntity();

      expect(user.xp, 0);
      expect(user.level, 1);
      expect(user.role, UserRole.member);
    });

    test('should store core user data', () {
      final user = UserEntity()
        ..name = 'Test User'
        ..avatarId = 'avatar_1'
        ..xp = 100
        ..level = 2
        ..groupId = 'family_123'
        ..role = UserRole.admin;

      expect(user.name, 'Test User');
      expect(user.avatarId, 'avatar_1');
      expect(user.xp, 100);
      expect(user.level, 2);
      expect(user.groupId, 'family_123');
      expect(user.role, UserRole.admin);
    });
  });
}
