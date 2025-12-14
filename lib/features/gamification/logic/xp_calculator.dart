class XPCalculator {
  int getLevel(int totalXp) {
    if (totalXp < 0) return 1;
    // Simple linear: Level = (XP / 100) + 1
    // 0-99 = Lvl 1, 100-199 = Lvl 2
    return (totalXp / 100).floor() + 1;
  }

  int xpForNextLevel(int currentLevel) {
    // Returns total XP needed to reach next level
    return currentLevel * 100;
  }
}
