import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/features/dhikr/data/models/dhikr_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/log_entity.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/quests/data/models/dua_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/reward_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/redemption_entity.dart';
import 'package:ibadah_quest/features/social/data/models/duel_entity.dart';
import 'package:ibadah_quest/features/quran/data/models/khitmah_settings.dart';
import 'package:ibadah_quest/features/ramadan/data/models/taraweeh_log_entity.dart';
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

  for (var i = 0; i < 5; i++) {
    try {
      final existingInstance = Isar.getInstance();
      if (existingInstance != null && existingInstance.isOpen) {
        return existingInstance;
      }

      return await Isar.open(
        [
          UserEntitySchema,
          QuestEntitySchema,
          LogEntitySchema,
          DhikrEntitySchema,
          DuaEntitySchema,
          RewardEntitySchema,
          RedemptionEntitySchema,
          DuelEntitySchema,
          KhitmahSettingsSchema,
          TaraweehLogEntitySchema,
        ],
        directory: dir.path,
        inspector: kDebugMode,
      );
    } catch (e) {
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('11') ||
          errorStr.contains('locked') ||
          errorStr.contains('busy') ||
          errorStr.contains('unavailable')) {
        debugPrint(
            'Isar initialization locked (attempt $i), retrying in ${500 * (i + 1)}ms...');
        await Future.delayed(Duration(milliseconds: 500 * (i + 1)));
        continue;
      }
      rethrow;
    }
  }

  // Final fallback: try to get instance one last time
  return Isar.getInstance() ??
      (throw Exception(
          'Failed to open Isar after multiple retries. Please restart the app.'));
}
