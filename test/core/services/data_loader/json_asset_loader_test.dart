import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/core/services/data_loader/json_asset_loader.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';

void main() {
  group('JsonAssetLoader', () {
    test('parses quest JSON correctly', () {
      final loader = JsonAssetLoader();
      final jsonString = '''
      [
        {
          "title": "Read Surah Mulk",
          "xpReward": 50,
          "seasonId": null,
          "isOneTime": false
        },
        {
          "title": "Ramadan Moon Sighting",
          "xpReward": 100,
          "seasonId": "season_ramadan",
          "isOneTime": true
        }
      ]
      ''';

      final quests = loader.parseQuestsParams(jsonString);

      expect(quests.length, 2);
      expect(quests[0].title, 'Read Surah Mulk');
      expect(quests[0].xpReward, 50);
      expect(quests[0].seasonId, null);

      expect(quests[1].title, 'Ramadan Moon Sighting');
      expect(quests[1].seasonId, 'season_ramadan');
      expect(quests[1].isOneTime, true);
    });
  });
}
