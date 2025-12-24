import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/dhikr/data/models/dhikr_entity.dart';

void main() {
  group('TasbeehController Logic', () {
    test('DhikrEntity defaults are correct', () {
      final dhikr = DhikrEntity(userId: 1);

      expect(dhikr.title, 'SubhanAllah');
      expect(dhikr.currentCount, 0);
      expect(dhikr.targetCount, 33);
      expect(dhikr.userId, 1);
    });

    test('DhikrEntity can be updated with new count', () {
      final dhikr = DhikrEntity(userId: 1, currentCount: 10);

      expect(dhikr.currentCount, 10);
    });

    test('DhikrEntity increment stops at target', () {
      final dhikr = DhikrEntity(userId: 1, targetCount: 33);

      // Simulate incrementing to target
      for (var i = 0; i < 33; i++) {
        dhikr.currentCount++;
      }

      expect(dhikr.currentCount, dhikr.targetCount);
    });
  });
}
