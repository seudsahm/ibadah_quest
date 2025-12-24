import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';

class QuestService {
  final UserEntity
      _user; // In real app, this would be a Repository or ProviderRef

  QuestService(this._user);

  void completeQuest(QuestEntity quest) {
    _user.xp += quest.xpReward;
    // Log creation logic would go here
    // Verify Coin reward logic if implemented in UserEntity or separate WalletService
    // For now, focusing on XP as per test
  }
}
