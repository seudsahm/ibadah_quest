import 'package:ibadah_quest/features/gamification/bosses/boss_entity.dart';

class BossBattleController {
  final BossEntity currentBoss;
  double _shakeProgress = 0.0;

  // Config: Breaks 1.0 (100%) in 10 ticks (if 2 ticks/sec -> 5 seconds)
  static const double shakePerTick = 0.11;
  static const double decayPerTick = 0.05;

  BossBattleController({required this.currentBoss});

  double get shakeProgress => _shakeProgress;

  void handleShakeTick() {
    _shakeProgress += shakePerTick;

    if (_shakeProgress >= 1.0) {
      _triggerAttack(BattleInput.shake);
      _shakeProgress = 0.0;
    }
  }

  void tickDecay() {
    if (_shakeProgress > 0) {
      _shakeProgress -= decayPerTick;
      if (_shakeProgress < 0) _shakeProgress = 0.0;
    }
  }

  void _triggerAttack(BattleInput input) {
    currentBoss.takeDamage(input);
    // Vibrate/Sound feedback would go here
  }
}
