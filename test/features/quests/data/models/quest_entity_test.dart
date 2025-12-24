import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';

void main() {
  group('QuestEntity', () {
    test('should have valid quest properties', () {
      final quest = QuestEntity()
        ..title = 'Read Surah Kahf'
        ..description = 'Read it on Friday'
        ..xpReward = 50
        ..coinReward = 10
        ..isOneTime = false
        ..seasonId = 'season_ramadan';

      expect(quest.title, 'Read Surah Kahf');
      expect(quest.xpReward, 50);
      expect(quest.isOneTime, false);
      expect(quest.seasonId, 'season_ramadan');
    });

    test('should default to daily quest', () {
      final quest = QuestEntity();
      expect(quest.frequency, QuestFrequency.daily);
    });
  });
}
