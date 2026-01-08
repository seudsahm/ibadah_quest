import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/features/dhikr/data/models/dhikr_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/log_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/badge_entity.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/quests/data/models/dua_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/reward_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/redemption_entity.dart';
import 'package:ibadah_quest/features/social/data/models/duel_entity.dart';
import 'package:ibadah_quest/features/quran/data/models/khitmah_settings.dart';
import 'package:ibadah_quest/features/ramadan/data/models/taraweeh_log_entity.dart';
import 'package:ibadah_quest/features/streaks/data/models/streak_entity.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_db.g.dart';

// Use a global future to synchronize multiple initialization calls
Future<Isar>? _isarFuture;

@Riverpod(keepAlive: true)
Future<Isar> localDb(LocalDbRef ref) async {
  if (_isarFuture != null) {
    return _isarFuture!;
  }

  _isarFuture = _openIsar();
  return _isarFuture!;
}

Future<Isar> _openIsar() async {
  final dir = await getApplicationDocumentsDirectory();

  // Ensure the directory exists
  if (!await dir.exists()) {
    await dir.create(recursive: true);
  }

  for (var i = 0; i < 5; i++) {
    try {
      // Check if already open
      final existingInstance = Isar.getInstance();
      if (existingInstance != null) {
        if (existingInstance.isOpen) {
          return existingInstance;
        } else {
          // It's a stale instance handle? Try closing to be safe before reopening?
          // Actually, if it's not open, we should be able to open it.
        }
      }

      return await Isar.open(
        [
          UserEntitySchema,
          QuestEntitySchema,
          LogEntitySchema,
          BadgeEntitySchema,
          DhikrEntitySchema,
          DuaEntitySchema,
          RewardEntitySchema,
          RedemptionEntitySchema,
          DuelEntitySchema,
          KhitmahSettingsSchema,
          TaraweehLogEntitySchema,
          StreakEntitySchema,
        ],
        directory: dir.path,
        inspector: kDebugMode,
        // Relax strictness to avoid some locking issues on older devices
        maxSizeMiB: 256,
      );
    } catch (e) {
      final errorStr = e.toString().toLowerCase();
      debugPrint('Isar init warning (attempt ${i + 1}): $errorStr');

      if (errorStr.contains('11') ||
          errorStr.contains('locked') ||
          errorStr.contains('busy') ||
          errorStr.contains('unavailable')) {
        // Wait with backoff
        await Future.delayed(Duration(milliseconds: 500 * (i + 1)));
        continue;
      }
      // If it's a schema mismatch error, we might want to handle it (but that's dangerous)

      if (i == 4) rethrow; // Rethrow on last attempt
    }
  }

  throw Exception('Failed to open local database.');
}
