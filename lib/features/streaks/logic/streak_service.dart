import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/streaks/data/models/streak_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'streak_service.g.dart';

@Riverpod(keepAlive: true)
class StreakService extends _$StreakService {
  @override
  Future<Map<StreakType, StreakEntity>> build() async {
    return await _loadAllStreaks();
  }

  Future<Map<StreakType, StreakEntity>> _loadAllStreaks() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return {};

    final streaks =
        await db.streakEntitys.filter().userIdEqualTo(user.id).findAll();

    final map = <StreakType, StreakEntity>{};
    for (var streak in streaks) {
      map[streak.type] = streak;
    }

    // Initialize missing streak types
    for (var type in StreakType.values) {
      if (!map.containsKey(type)) {
        final newStreak = StreakEntity()
          ..userId = user.id
          ..type = type;
        await db.writeTxn(() => db.streakEntitys.put(newStreak));
        map[type] = newStreak;
      }
    }

    return map;
  }

  /// Record activity for a streak type
  Future<void> recordActivity(StreakType type) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    final streak = await _getOrCreateStreak(type);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Check if already recorded today
    if (streak.lastActivityDate != null) {
      final lastDate = DateTime(
        streak.lastActivityDate!.year,
        streak.lastActivityDate!.month,
        streak.lastActivityDate!.day,
      );
      if (lastDate == today) {
        debugPrint('Streak already recorded today for $type');
        return; // Already recorded today
      }
    }

    // Check if streak is broken
    if (streak.lastActivityDate != null) {
      final daysSinceLastActivity = today
          .difference(DateTime(
            streak.lastActivityDate!.year,
            streak.lastActivityDate!.month,
            streak.lastActivityDate!.day,
          ))
          .inDays;

      if (daysSinceLastActivity == 1) {
        // Consecutive day - increment streak
        streak.currentStreak++;
        streak.isBroken = false;
      } else if (daysSinceLastActivity > 1) {
        // Streak broken
        if (!streak.isBroken) {
          streak.isBroken = true;
          streak.brokenDate = now;
          streak.canRecover =
              daysSinceLastActivity == 2; // Can recover if only 1 day missed
        }

        if (!streak.canRecover || streak.hasRecovered) {
          // Reset streak
          streak.currentStreak = 1;
          streak.streakStartDate = today;
        }
      }
    } else {
      // First activity
      streak.currentStreak = 1;
      streak.streakStartDate = today;
    }

    // Update longest streak
    if (streak.currentStreak > streak.longestStreak) {
      streak.longestStreak = streak.currentStreak;
    }

    streak.lastActivityDate = now;
    streak.updatedAt = now;

    await db.writeTxn(() => db.streakEntitys.put(streak));
    ref.invalidateSelf();

    debugPrint('Streak recorded for $type: ${streak.currentStreak} days');
  }

  /// Get streak for a specific type
  Future<StreakEntity> getStreak(StreakType type) async {
    final streaks = await future;
    return streaks[type] ?? await _getOrCreateStreak(type);
  }

  /// Check if streak is broken and can be recovered
  Future<bool> canRecoverStreak(StreakType type) async {
    final streak = await getStreak(type);
    if (!streak.isBroken) return false;
    if (streak.hasRecovered) return false;
    if (!streak.canRecover) return false;

    // Check if still within 24-hour recovery window
    if (streak.brokenDate != null) {
      final hoursSinceBroken =
          DateTime.now().difference(streak.brokenDate!).inHours;
      return hoursSinceBroken <= 24;
    }

    return false;
  }

  /// Recover a broken streak (requires Tawba quest completion + coins)
  Future<bool> recoverStreak(StreakType type, int tawbaQuestId) async {
    final db = await ref.read(localDbProvider.future);
    final streak = await getStreak(type);

    if (!await canRecoverStreak(type)) {
      return false;
    }

    // Mark as recovered
    streak.hasRecovered = true;
    streak.isBroken = false;
    streak.canRecover = false;
    streak.tawbaQuestId = tawbaQuestId;
    streak.updatedAt = DateTime.now();

    await db.writeTxn(() => db.streakEntitys.put(streak));
    ref.invalidateSelf();

    debugPrint('Streak recovered for $type');
    return true;
  }

  /// Get streak multiplier for XP calculations
  double getStreakMultiplier(StreakType type) {
    final streaks = state.value ?? {};
    final streak = streaks[type];
    if (streak == null || streak.isBroken) return 1.0;

    if (streak.currentStreak >= 365) return 2.0;
    if (streak.currentStreak >= 100) return 1.5;
    if (streak.currentStreak >= 30) return 1.25;
    if (streak.currentStreak >= 7) return 1.1;
    return 1.0;
  }

  /// Get milestone for current streak
  int? getNextMilestone(StreakType type) {
    final streaks = state.value ?? {};
    final streak = streaks[type];
    if (streak == null) return 7;

    if (streak.currentStreak < 7) return 7;
    if (streak.currentStreak < 30) return 30;
    if (streak.currentStreak < 100) return 100;
    if (streak.currentStreak < 365) return 365;
    return null; // Max milestone reached
  }

  Future<StreakEntity> _getOrCreateStreak(StreakType type) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user == null) throw Exception('No user logged in');

    final existing = await db.streakEntitys
        .filter()
        .userIdEqualTo(user.id)
        .typeEqualTo(type)
        .findFirst();

    if (existing != null) return existing;

    final newStreak = StreakEntity()
      ..userId = user.id
      ..type = type;
    await db.writeTxn(() => db.streakEntitys.put(newStreak));
    return newStreak;
  }
}
