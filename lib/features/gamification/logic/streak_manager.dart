import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/economy/logic/wallet_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'streak_manager.g.dart';

@riverpod
class StreakManager extends _$StreakManager {
  @override
  FutureOr<int> build() async {
    final activeUser = ref.watch(familyServiceProvider).value;
    if (activeUser == null) return 0;

    // Sanity check: reset if corrupted (Int64.max or clearly unrealistic)
    if (activeUser.currentStreak > 10000 || activeUser.currentStreak < 0) {
      final db = await ref.read(localDbProvider.future);
      activeUser.currentStreak = 0;
      await db.writeTxn(() => db.userEntitys.put(activeUser));
    }

    return activeUser.currentStreak;
  }

  Future<void> logActivity(DateTime activityDate) async {
    final db = await ref.read(localDbProvider.future);
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser == null) return;

    // Re-fetch to ensure we have latest and can put
    final user = await db.userEntitys.get(activeUser.id);
    if (user == null) return;

    if (user.lastLogDate == null) {
      user.currentStreak = 1;
      user.lastLogDate = activityDate;
    } else {
      final last = DateTime(
        user.lastLogDate!.year,
        user.lastLogDate!.month,
        user.lastLogDate!.day,
      );
      final current = DateTime(
        activityDate.year,
        activityDate.month,
        activityDate.day,
      );

      final difference = current.difference(last).inDays;

      if (difference == 1) {
        user.currentStreak++;
      } else if (difference > 1) {
        user.currentStreak = 1;
      }
      user.lastLogDate = activityDate;
    }

    await db.writeTxn(() => db.userEntitys.put(user));
    state = AsyncData(user.currentStreak);
  }

  Future<bool> repairStreak() async {
    final db = await ref.read(localDbProvider.future);
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser == null) return false;

    final user = await db.userEntitys.get(activeUser.id);
    if (user == null) return false;

    // Cost: 50 coins to repair streak
    const cost = 50;

    try {
      await ref.read(walletServiceProvider.notifier).spendCoins(cost);

      // We assume the caller knows the "previousStreakCount" or we just increment
      // For a "repair", we should probably have a logic that stores "brokenStreak"
      // or we just allow users to not lose the streak if they pay.
      // In this version, we'll just restore the streak to at least 1 or keep current if valid.
      // In a more complex version, we'd store `failedDays`.

      // Simulation: simply ensure streak is at least 1 and reset lastLogDate to today
      user.currentStreak++;
      user.lastLogDate = DateTime.now();

      await db.writeTxn(() => db.userEntitys.put(user));
      state = AsyncData(user.currentStreak);
      return true;
    } on InsufficientFundsException {
      return false;
    }
  }
}
