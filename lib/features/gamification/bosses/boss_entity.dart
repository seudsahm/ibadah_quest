enum BattleInput {
  tap,
  swipe,
  shake,
  focusTick, // Time passing in focus mode
}

abstract class BossEntity {
  String get name;
  int get maxHp;
  int _hp;

  BossEntity() : _hp = 0 {
    _hp = maxHp;
  }

  int get hp => _hp;
  bool get isDefeated => _hp <= 0;

  void takeDamage(BattleInput input) {
    int damage = 10; // Base damage

    if (input == weakness) {
      damage *= 2; // Critical hit
    }

    _hp -= damage;
    if (_hp < 0) _hp = 0;
  }

  void heal(int amount) {
    _hp += amount;
    if (_hp > maxHp) _hp = maxHp;
  }

  BattleInput get weakness;

  /// Optional regen mechanic
  void regenerate() {}
}
