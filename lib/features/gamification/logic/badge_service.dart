import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/badge_entity.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'badge_service.g.dart';

@Riverpod(keepAlive: true)
class BadgeService extends _$BadgeService {
  @override
  FutureOr<List<BadgeEntity>> build() async {
    final db = await ref.watch(localDbProvider.future);

    // Ensure badges exist in DB (Seed default badges)
    await _seedBadges(db);

    return db.badgeEntitys.where().findAll();
  }

  Future<void> _seedBadges(Isar db) async {
    final count = await db.badgeEntitys.count();
    if (count > 0) return;

    final badges = [
      BadgeEntity()
        ..badgeId = 'novice_seeker'
        ..title = 'Novice Seeker'
        ..description = 'Complete your first Quest'
        ..iconPath = 'assets/badges/novice.png',
      BadgeEntity()
        ..badgeId = 'dhikr_starter'
        ..title = 'Dhikr Starter'
        ..description = 'Perform 100 Tasbeeh counts'
        ..iconPath = 'assets/badges/dhikr.png',
      BadgeEntity()
        ..badgeId = 'season_veteran'
        ..title = 'Season Veteran'
        ..description = 'Participate in a Seasonal Event'
        ..iconPath = 'assets/badges/season.png',
    ];

    await db.writeTxn(() => db.badgeEntitys.putAll(badges));
  }

  Future<void> checkBadges() async {
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    final db = await ref.read(localDbProvider.future);
    final badges = state.value;
    if (badges == null) return;

    // Check Logic (This would naturally be more complex)
    // 1. Novice Seeker (XP > 0)
    if (user.xp > 0) {
      await _unlockBadge(db, 'novice_seeker');
    }

    // 2. Dhikr Starter (Check logs or Dhikr entities - simplified here)
    // Ideally we query LogEntity for total dhikr counts
  }

  Future<void> _unlockBadge(Isar db, String badgeId) async {
    final badge =
        await db.badgeEntitys.filter().badgeIdEqualTo(badgeId).findFirst();
    if (badge != null && badge.unlockedAt == null) {
      badge.unlockedAt = DateTime.now();
      await db.writeTxn(() => db.badgeEntitys.put(badge));

      // Trigger UI Notification (via separate provider stream or callback)
      ref.read(badgeUnlockProvider.notifier).state = badge;
    }
  }
}

// Simple provider to listen to for showing UI popups
final badgeUnlockProvider = StateProvider<BadgeEntity?>((ref) => null);
