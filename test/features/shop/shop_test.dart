import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/shop/data/models/reward_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/redemption_entity.dart';
import 'package:isar/isar.dart';

void main() {
  group('Shop Entities Test', () {
    test('RewardEntity initialization', () {
      final reward = RewardEntity()
        ..title = 'Ice Cream'
        ..cost = 50
        ..iconPath = 'assets/ice_cream.png'
        ..familyId = 'family_123';

      expect(reward.title, 'Ice Cream');
      expect(reward.cost, 50);
      expect(reward.isVisible, true); // Default
    });

    test('RedemptionEntity status defaults to pending', () {
      final redemption = RedemptionEntity()
        ..familyId = 'family_123'
        ..childId = 'child_456'
        ..rewardTitle = 'Toy'
        ..costSnapshot = 100
        ..rewardId = 1;

      expect(redemption.status, RedemptionStatus.pending);
    });

    test('RedemptionEntity status changes', () {
      final redemption = RedemptionEntity()
        ..familyId = 'f'
        ..childId = 'c'
        ..rewardTitle = 't'
        ..costSnapshot = 10
        ..rewardId = 1;

      redemption.status = RedemptionStatus.approved;
      expect(redemption.status, RedemptionStatus.approved);
    });
  });
}
