import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/gamification/bosses/boss_entity.dart';
import 'package:ibadah_quest/features/gamification/bosses/concrete_bosses.dart';

void main() {
  group('Nafs Battle System', () {
    test('Sleep Giant takes double damage from Shake input', () {
      final boss = SleepGiant();
      final initialHp = boss.hp;

      // Standard damage
      boss.takeDamage(BattleInput.tap);
      expect(boss.hp, initialHp - 10);

      // Weakness damage (Shake)
      boss.takeDamage(BattleInput.shake);
      expect(boss.hp, initialHp - 10 - 20); // 10 from tap, 20 from shake
    });

    test('Boss is defeated when HP <= 0', () {
      final boss = SleepGiant();
      // Deal massive damage
      for (int i = 0; i < 10; i++) {
        boss.takeDamage(BattleInput.shake);
      }
      expect(boss.isDefeated, true);
    });

    test('Waswas Fog heals if inputs stop (simulated regeneration)', () {
      final boss = WaswasFog();
      boss.takeDamage(BattleInput.focusTick);
      final damagedHp = boss.hp;

      boss.regenerate();

      expect(boss.hp, greaterThan(damagedHp));
      expect(boss.hp, lessThanOrEqualTo(boss.maxHp));
    });
  });
}
