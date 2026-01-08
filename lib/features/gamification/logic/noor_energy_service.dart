import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'noor_energy_service.g.dart';

/// Noor Energy: Action Limit/Boost System
/// - Daily regeneration (max 100)
/// - Quests cost energy
/// - Low energy = reduced rewards
/// - High energy = bonus multipliers
/// - Special events can boost max energy

@Riverpod(keepAlive: true)
class NoorEnergyService extends _$NoorEnergyService {
  static const int maxEnergy = 100;
  static const int dailyRegen = 100;
  static const int questBaseCost = 10;

  @override
  Future<int> build() async {
    final user = ref.watch(familyServiceProvider).value;
    if (user == null) return maxEnergy;

    await _checkDailyRegen(user);
    return user.noorEnergy;
  }

  /// Check if a new day has started and regenerate energy
  Future<void> _checkDailyRegen(UserEntity user) async {
    final now = DateTime.now();
    final lastRegen = user.lastEnergyRegen;

    if (lastRegen == null || !_isSameDay(lastRegen, now)) {
      await regenerateEnergy();
    }
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Regenerate energy to max (called daily)
  Future<void> regenerateEnergy() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    user.noorEnergy = maxEnergy;
    user.lastEnergyRegen = DateTime.now();

    await db.writeTxn(() => db.userEntitys.put(user));
    ref.invalidateSelf();
  }

  /// Consume energy for an action (quest, task, etc.)
  Future<bool> consumeEnergy(int amount) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return false;

    if (user.noorEnergy < amount) {
      return false; // Not enough energy
    }

    user.noorEnergy -= amount;
    await db.writeTxn(() => db.userEntitys.put(user));

    ref.invalidateSelf();
    return true;
  }

  /// Restore energy (from special items, rewards, etc.)
  Future<void> restoreEnergy(int amount) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    user.noorEnergy = (user.noorEnergy + amount).clamp(0, maxEnergy);
    await db.writeTxn(() => db.userEntitys.put(user));

    ref.invalidateSelf();
  }

  /// Get energy multiplier for rewards (0.5x at 0 energy, 1.5x at 100 energy)
  double getEnergyMultiplier() {
    final energy = state.value ?? maxEnergy;
    return 0.5 + (energy / maxEnergy); // 0.5 to 1.5x
  }

  /// Get energy status (Low, Medium, High)
  EnergyStatus getEnergyStatus() {
    final energy = state.value ?? maxEnergy;

    if (energy >= 70) return EnergyStatus.high;
    if (energy >= 30) return EnergyStatus.medium;
    return EnergyStatus.low;
  }

  /// Calculate quest cost based on difficulty
  int getQuestCost(int difficulty) {
    return questBaseCost + (difficulty * 5);
  }

  /// Boost max energy temporarily (for special events)
  Future<void> boostMaxEnergy(int bonus, Duration duration) async {
    // TODO: Implement temporary boost system with expiry
    // This would require adding a boost expiry field to UserEntity
  }
}

enum EnergyStatus {
  low, // 0-29: Reduced rewards
  medium, // 30-69: Normal rewards
  high, // 70-100: Bonus rewards
}

/// Provider for energy status
@riverpod
EnergyStatus energyStatus(EnergyStatusRef ref) {
  return ref.watch(noorEnergyServiceProvider.notifier).getEnergyStatus();
}

/// Provider for energy multiplier
@riverpod
double energyMultiplier(EnergyMultiplierRef ref) {
  return ref.watch(noorEnergyServiceProvider.notifier).getEnergyMultiplier();
}
