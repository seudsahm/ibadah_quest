import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/gamification/data/models/log_entity.dart';

void main() {
  group('LogEntity', () {
    test('should track completion status', () {
      final log = LogEntity()
        ..questId = 1
        ..userId = 123
        ..timestamp = DateTime.now()
        ..isCompleted = true
        ..earnedXp = 50;

      expect(log.questId, 1);
      expect(log.isCompleted, true);
      expect(log.earnedXp, 50);
    });
  });
}
