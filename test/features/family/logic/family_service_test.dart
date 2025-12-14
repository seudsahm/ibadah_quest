import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/data/models/user_entity.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';

void main() {
  group('FamilyService', () {
    late FamilyService familyService;

    setUp(() {
      familyService = FamilyService();
    });

    test('addChild creates a new Member user with group ID', () {
      final parentId = 'family_123';
      final child = familyService.addChild('Ali', 'avatar_2', parentId);

      expect(child.name, 'Ali');
      expect(child.avatarId, 'avatar_2');
      expect(child.role, UserRole.member);
      expect(child.groupId, parentId);
    });

    test('verifyParentPin returns true for correct PIN', () {
      // In a real app complexity, PIN would be hashed and stored.
      // For this offline MVP, we'll verify a simple check logic.
      familyService.setParentPin('1234');

      expect(familyService.verifyParentPin('1234'), true);
      expect(familyService.verifyParentPin('0000'), false);
    });
  });
}
