import 'package:ibadah_quest/features/gamification/bosses/boss_entity.dart';

class SleepGiant extends BossEntity {
  @override
  String get name => 'The Sleep Giant';

  @override
  int get maxHp => 100;

  @override
  BattleInput get weakness => BattleInput.shake;
}

class WaswasFog extends BossEntity {
  @override
  String get name => 'Fog of Waswas';

  @override
  int get maxHp => 50;

  @override
  BattleInput get weakness => BattleInput.focusTick;

  @override
  void regenerate() {
    if (!isDefeated && hp < maxHp) {
      heal(5);
    }
  }
}
