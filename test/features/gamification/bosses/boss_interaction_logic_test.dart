import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/gamification/bosses/boss_battle_controller.dart';
import 'package:ibadah_quest/features/gamification/bosses/concrete_bosses.dart';

void main() {
  group('BossBattleController', () {
    late BossBattleController controller;

    setUp(() {
      controller = BossBattleController(currentBoss: SleepGiant());
    });

    test('Shake input accumulates progress', () {
      // 1 shake tick = 0.5 seconds (for example)
      // Goal is 5 seconds of shaking to deal damage tick

      controller.handleShakeTick();
      expect(controller.shakeProgress, greaterThan(0));
      expect(controller.shakeProgress, lessThan(1.0)); // Not full yet
    });

    test('Sufficient shaking triggers damage', () {
      final initialHp = controller.currentBoss.hp;

      // Simulate 10 ticks (5 seconds)
      for (int i = 0; i < 10; i++) {
        controller.handleShakeTick();
      }

      // Check damage was dealt
      expect(controller.currentBoss.hp, lessThan(initialHp));
      // Progress resets after attack
      expect(controller.shakeProgress, 0.0);
    });

    test('Progress decays if no input received', () async {
      controller.handleShakeTick();
      final progress = controller.shakeProgress;

      controller.tickDecay(); // Simulate time passing without input

      expect(controller.shakeProgress, lessThan(progress));
    });
  });
}
