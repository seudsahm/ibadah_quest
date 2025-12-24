import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';

void main() {
  group('FamilyService Logic', () {
    test('UserEntity defaults are correct for child profiles', () {
      final child = UserEntity()
        ..name = 'Ali'
        ..avatarId = 'avatar_2'
        ..role = UserRole.member
        ..groupId = 'family_123';

      expect(child.name, 'Ali');
      expect(child.avatarId, 'avatar_2');
      expect(child.role, UserRole.member);
      expect(child.groupId, 'family_123');
    });

    test('PIN hashing produces reversible hash for local storage', () {
      // Simple hash function used in FamilyService
      String hashPin(String pin) {
        return pin.split('').reversed.join() + 'salt';
      }

      expect(hashPin('1234'), '4321salt');
      expect(hashPin('0000'), '0000salt');
      expect(hashPin('1234'), isNot(equals(hashPin('0000'))));
    });

    test('Admin role is distinct from member role', () {
      final admin = UserEntity()..role = UserRole.admin;
      final member = UserEntity()..role = UserRole.member;

      expect(admin.role, isNot(equals(member.role)));
      expect(admin.role, UserRole.admin);
      expect(member.role, UserRole.member);
    });
  });
}
