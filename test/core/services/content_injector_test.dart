import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/core/services/content_injector_service.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';

// Mock Repository for testing
class MockQuestRepository {
  List<QuestEntity> db = [];

  Future<List<QuestEntity>> getAllQuests() async => db;

  Future<void> insertQuests(List<QuestEntity> quests) async {
    db.addAll(quests);
  }
}

void main() {
  group('ContentInjectorService', () {
    late ContentInjectorService injector;
    late MockQuestRepository mockRepo;

    setUp(() {
      mockRepo = MockQuestRepository();
      injector = ContentInjectorService(
          insertCallback: mockRepo.insertQuests,
          fetchCallback: mockRepo.getAllQuests);
    });

    test('should inject new quests from list', () async {
      final newQuests = [
        QuestEntity()..title = 'New Quest 1',
        QuestEntity()..title = 'New Quest 2',
      ];

      await injector.injectQuests(newQuests);

      expect(mockRepo.db.length, 2);
    });

    test('should NOT inject duplicates (by title)', () async {
      // Setup existing DB
      mockRepo.db.add(QuestEntity()..title = 'Existing Quest');

      final incomingQuests = [
        QuestEntity()..title = 'Existing Quest', // Duplicate
        QuestEntity()..title = 'Truly New Quest',
      ];

      await injector.injectQuests(incomingQuests);

      expect(mockRepo.db.length, 2); // 1 existing + 1 new
      expect(mockRepo.db.last.title, 'Truly New Quest');
    });
  });
}
