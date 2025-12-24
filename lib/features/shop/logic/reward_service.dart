import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/core/utils/logging_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:ibadah_quest/features/shop/data/models/redemption_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/reward_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reward_service.g.dart';

@Riverpod(keepAlive: true)
class RewardService extends _$RewardService {
  @override
  Future<List<RewardEntity>> build() async {
    // Trigger sync on init
    ref.read(syncServiceProvider.notifier).syncShopData();
    return _fetchRewards();
  }

  Future<List<RewardEntity>> _fetchRewards() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user?.familyId == null) return [];

    return await db.rewardEntitys
        .filter()
        .familyIdEqualTo(user!.familyId!)
        .isVisibleEqualTo(true)
        .isVisibleEqualTo(true)
        .findAll();
  }

  Future<void> addReward(String title, int cost, String iconPath) async {
    final user = ref.read(familyServiceProvider).value;
    if (user?.role != UserRole.admin) {
      throw Exception('Only admins can add rewards');
    }

    final db = await ref.read(localDbProvider.future);
    final reward = RewardEntity()
      ..title = title
      ..cost = cost
      ..iconPath = iconPath
      ..familyId = user!.familyId!
      ..updatedAt = DateTime.now();

    await db.writeTxn(() async {
      await db.rewardEntitys.put(reward);
    });

    ref.invalidateSelf();
  }

  Future<void> deleteReward(int id) async {
    final db = await ref.read(localDbProvider.future);

    final reward = await db.rewardEntitys.get(id);
    if (reward != null) {
      reward.isVisible = false;
      reward.updatedAt = DateTime.now();

      await db.writeTxn(() async {
        await db.rewardEntitys.put(reward);
      });

      // Trigger Sync
      ref.read(syncServiceProvider.notifier).syncShopData();

      ref.invalidateSelf();
    }
  }

  /// Requests a redemption. Deducts coins temporarily (Optimistic UI).
  Future<void> requestRedemption(int rewardId) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;

    if (user == null) throw Exception('No active user');

    final reward = await db.rewardEntitys.get(rewardId);
    if (reward == null) throw Exception('Reward not found');

    if (user.coins < reward.cost) {
      throw Exception('Insufficient coins');
    }

    // 1. Create Redemption Request
    final redemption = RedemptionEntity()
      ..childId = user.id.toString()
      ..childName = user.name
      ..familyId = user.familyId!
      ..rewardId = reward.id
      ..rewardTitle = reward.title
      ..costSnapshot = reward.cost
      ..status = RedemptionStatus.pending
      ..requestDate = DateTime.now()
      ..updatedAt = DateTime.now();

    // 2. Optimistic Deduction (Update User)
    await db.writeTxn(() async {
      user.coins -= reward.cost;
      await db.userEntitys.put(user);
      await db.redemptionEntitys.put(redemption);
    });

    // 3. Trigger Sync
    ref.read(syncServiceProvider.notifier).syncShopData();

    // Log it
    ref
        .read(loggingServiceProvider)
        .log('Shop: Redemption Requested - ${reward.title}');

    ref.invalidate(familyServiceProvider);
  }

  Future<List<RedemptionEntity>> getPendingRedemptions() async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user?.familyId == null) return [];

    return await db.redemptionEntitys
        .filter()
        .familyIdEqualTo(user!.familyId!)
        .statusEqualTo(RedemptionStatus.pending)
        .findAll();
  }

  Future<void> approveRedemption(int redemptionId) async {
    final db = await ref.read(localDbProvider.future);
    final user = ref.read(familyServiceProvider).value;
    if (user?.role != UserRole.admin)
      throw Exception('Admin only'); // Double check

    final redemption = await db.redemptionEntitys.get(redemptionId);
    if (redemption == null) return;

    redemption.status = RedemptionStatus.approved;
    redemption.actionDate = DateTime.now();
    redemption.updatedAt = DateTime.now();

    await db.writeTxn(() async {
      await db.redemptionEntitys.put(redemption);
    });

    // Trigger Sync
    ref.read(syncServiceProvider.notifier).syncShopData();

    ref.invalidateSelf();
  }

  Future<void> rejectRedemption(int redemptionId) async {
    final db = await ref.read(localDbProvider.future);
    final adminUser = ref.read(familyServiceProvider).value;
    if (adminUser?.role != UserRole.admin) throw Exception('Admin only');

    final redemption = await db.redemptionEntitys.get(redemptionId);
    if (redemption == null) return;

    // Refund coins to the child
    // Attempt multiple strategies to find child
    // 1. By ID (if on same device)
    // 2. By Name + FamilyID (cross-device sync)

    UserEntity? childUser;

    final childLocalId = int.tryParse(redemption.childId);
    if (childLocalId != null) {
      childUser = await db.userEntitys.get(childLocalId);
    }

    if (childUser == null) {
      // Fallback: Find by name
      childUser = await db.userEntitys
          .filter()
          .familyIdEqualTo(redemption.familyId)
          .nameEqualTo(redemption.childName)
          .findFirst();
    }

    await db.writeTxn(() async {
      redemption.status = RedemptionStatus.rejected;
      redemption.actionDate = DateTime.now();
      redemption.updatedAt = DateTime.now();
      await db.redemptionEntitys.put(redemption);

      if (childUser != null) {
        childUser.coins += redemption.costSnapshot;
        await db.userEntitys.put(childUser);
      } else {
        debugPrint(
            'Warning: Could not refund coins. Child user not found locally.');
      }
    });

    // Trigger Sync
    ref.read(syncServiceProvider.notifier).syncShopData();

    ref.invalidateSelf();
    // Also invalidate family provider to refresh child UI if they are logged in or if we view them
    ref.invalidate(familyServiceProvider);
  }
}

@riverpod
Stream<List<RedemptionEntity>> pendingRedemptions(
    PendingRedemptionsRef ref) async* {
  final db = await ref.read(localDbProvider.future);
  final user = ref.read(familyServiceProvider).value;
  if (user?.familyId == null) {
    yield [];
    return;
  }

  yield* db.redemptionEntitys
      .filter()
      .familyIdEqualTo(user!.familyId!)
      .statusEqualTo(RedemptionStatus.pending)
      .watch(fireImmediately: true);
}
