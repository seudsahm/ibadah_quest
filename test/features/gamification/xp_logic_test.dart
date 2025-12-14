import 'package:flutter_test/flutter_test.dart';

// TODO: Implement this class in features/gamification/logic/xp_calculator.dart
class XPCalculator {
  int getLevel(int totalXp) {
    // Basic formula: Level = sqrt(XP) / 10 + 1 (Just a placeholder)
    // Or simplified: Level 1 = 0-99, Level 2 = 100-199
    return (totalXp / 100).floor() + 1;
  }

  int xpForNextLevel(int currentLevel) {
    return currentLevel * 100;
  }
}

void main() {
  group('XP Logic System', () {
    late XPCalculator calculator;

    setUp(() {
      calculator = XPCalculator();
    });

    test('Level 1 starts at 0 XP', () {
      expect(calculator.getLevel(0), 1);
      expect(calculator.getLevel(99), 1);
    });

    test('Level 2 starts at 100 XP', () {
      expect(calculator.getLevel(100), 2);
    });

    test('Level scaling formula integrity', () {
      // Aggressive check: Verify levels 1 to 50
      for (int i = 1; i <= 50; i++) {
        int xpRequired = (i - 1) * 100;
        expect(
          calculator.getLevel(xpRequired),
          i,
          reason: 'Failed at Level $i',
        );
      }
    });

    test('XP to next level calculation', () {
      expect(calculator.xpForNextLevel(1), 100);
      expect(calculator.xpForNextLevel(2), 200);
    });
  });
}
