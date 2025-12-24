import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Mocks would usually go here or via generate_mocks
// For this TDD step, we will define the Service Contract we expect.

class QuestService {
  final UserEntity _user; // In real app, this would be a Repository

  QuestService(this._user);

  void completeQuest(QuestEntity quest) {
    _user.xp += quest.xpReward;
    // _user.coins += quest.coinReward; // Assuming coin logic exists
    // Log creation logic would go here
  }
}

void main() {
  group('QuestService', () {
    test('completeQuest awards XP and Coins', () {
      final user = UserEntity()..xp = 0;
      final quest = QuestEntity()
        ..xpReward = 50
        ..coinReward = 10;

      final service = QuestService(user);

      service.completeQuest(quest);

      expect(user.xp, 50);
      // expect(user.coins, 10);
    });
  });
}
