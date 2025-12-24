import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/social/data/models/duel_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'duel_service.g.dart';

@riverpod
class DuelService extends _$DuelService {
  @override
  Future<List<DuelEntity>> build() async {
    // Trigger sync on init
    ref.read(syncServiceProvider.notifier).syncDuels();
    return _fetchDuels();
  }

  Future<List<DuelEntity>> _fetchDuels() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user?.familyId == null) return [];

    return await db.duelEntitys
        .filter()
        .familyIdEqualTo(user!.familyId!)
        .findAll(); // TODO: Add sorting
  }

  Future<void> createDuel({
    required String title,
    required String opponentId,
    required int rewardCoins,
    String? description,
  }) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;

    if (user == null) throw Exception('No active user');

    final duel = DuelEntity()
      ..familyId = user.familyId!
      ..creatorId =
          user.id.toString() // Local ID? Or global? Ideally stable ID.
      ..opponentId = opponentId
      ..title = title
      ..description = description
      ..rewardCoins = rewardCoins
      ..status = DuelStatus.pending
      ..createdAt = DateTime.now()
      ..updatedAt = DateTime.now();

    await db.writeTxn(() async {
      await db.duelEntitys.put(duel);
    });

    ref.invalidateSelf();
    ref.read(syncServiceProvider.notifier).syncDuels();
  }

  Future<void> acceptDuel(int duelId) async {
    final db = await ref.read(localDbProvider.future);
    final duel = await db.duelEntitys.get(duelId);

    if (duel != null && duel.status == DuelStatus.pending) {
      duel.status = DuelStatus.active;
      duel.updatedAt = DateTime.now();

      await db.writeTxn(() async {
        await db.duelEntitys.put(duel);
      });
      ref.invalidateSelf();
      ref.read(syncServiceProvider.notifier).syncDuels();
    }
  }

  Future<void> rejectDuel(int duelId) async {
    final db = await ref.read(localDbProvider.future);
    final duel = await db.duelEntitys.get(duelId);

    if (duel != null && duel.status == DuelStatus.pending) {
      duel.status = DuelStatus.rejected;
      duel.updatedAt = DateTime.now();

      await db.writeTxn(() async {
        await db.duelEntitys.put(duel);
      });
      ref.invalidateSelf();
      ref.read(syncServiceProvider.notifier).syncDuels();
    }
  }

  Future<void> claimVictory(int duelId) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    final duel = await db.duelEntitys.get(duelId);

    if (duel != null && duel.status == DuelStatus.active) {
      // Mark as completed, waiting for parent?
      // For MVP, trusting the child or marking as 'completed' with winner set.
      duel.status = DuelStatus.completed;
      duel.winnerId = user?.id.toString();
      duel.updatedAt = DateTime.now();

      await db.writeTxn(() async {
        await db.duelEntitys.put(duel);
      });
      ref.invalidateSelf();
      ref.read(syncServiceProvider.notifier).syncDuels();
    }
  }
}
