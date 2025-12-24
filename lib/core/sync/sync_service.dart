import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/core/sync/device_id_service.dart';
import 'package:ibadah_quest/core/sync/supabase_client_provider.dart';
import 'package:ibadah_quest/core/sync/sync_status.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/reward_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/redemption_entity.dart';
import 'package:ibadah_quest/features/social/data/models/duel_entity.dart';
import 'package:isar/isar.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_service.g.dart';

/// Service to synchronize local Isar data with Supabase.
/// Implements a Last-Write-Wins (LWW) conflict resolution strategy.
@Riverpod(keepAlive: true)
class SyncService extends _$SyncService {
  @override
  SyncStatus build() {
    return SyncStatus.idle;
  }

  /// Pushes all unsynced local users to the cloud.
  /// Returns the number of records synced.
  Future<int> pushUsers() async {
    // Guard: Skip if Supabase isn't ready
    if (!isSupabaseReady()) {
      debugPrint('SyncService: Supabase not ready, skipping pushUsers');
      return 0;
    }

    state = SyncStatus.syncing;
    try {
      final db = await ref.read(localDbProvider.future);
      final deviceId = await ref.read(deviceIdServiceProvider.future);
      final supabase = ref.read(supabaseClientProvider);

      // In a full implementation, we'd query for isSynced == false.
      // For now, we push all users.
      final users = await db.userEntitys.where().findAll();

      int syncedCount = 0;
      for (final user in users) {
        final record = {
          'local_id': user.id,
          'device_guid': deviceId,
          'name': user.name,
          'xp': user.xp,
          'level': user.level,
          'coins': user.coins,
          'current_streak': user.currentStreak,
          'last_log_date': user.lastLogDate?.toIso8601String(),
          'family_id': user.familyId,
          'role': user.role.name,
          'hashed_pin': user.hashedPin, // For child PIN verification
          'updated_at': DateTime.now().toIso8601String(),
        };

        await supabase
            .from('users')
            .upsert(record, onConflict: 'device_guid,local_id');
        syncedCount++;
      }

      state = SyncStatus.success;
      debugPrint('SyncService: Pushed $syncedCount users to cloud.');
      return syncedCount;
    } catch (e) {
      state = SyncStatus.error;
      debugPrint('SyncService: Push failed: $e');
      rethrow;
    }
  }

  /// Finds a family ID by a 6-digit invite code.
  /// Returns null if no family found.
  /// Finds a family ID by a 6-digit invite code.
  /// Returns null if no family found.
  Future<String?> findFamilyByCode(String code) async {
    debugPrint('SyncService.findFamilyByCode: Started with code=$code');

    // Guard: Skip if Supabase isn't ready
    final ready = isSupabaseReady();
    debugPrint('SyncService.findFamilyByCode: isSupabaseReady=$ready');

    if (!ready) {
      debugPrint('SyncService: Supabase not ready, skipping findFamilyByCode');
      return null;
    }

    try {
      debugPrint('SyncService.findFamilyByCode: Getting Supabase client...');
      final supabase = ref.read(supabaseClientProvider);
      debugPrint('SyncService.findFamilyByCode: Got client, querying...');

      // We search for ANY user whose family_id starts with this code
      // Note: In a real app, we'd have a 'families' table with 'invite_code'.
      // For this MVP, we query the users table directly.
      final response = await supabase
          .from('users')
          .select('family_id')
          .ilike('family_id', '$code%')
          .limit(1)
          .timeout(const Duration(seconds: 10));

      debugPrint(
          'SyncService.findFamilyByCode: Query completed, response=$response');
      if (response.isEmpty) {
        debugPrint('SyncService.findFamilyByCode: No family found');
        return null;
      }
      final result = response.first['family_id'] as String?;
      debugPrint('SyncService.findFamilyByCode: Returning familyId=$result');
      return result;
    } catch (e) {
      debugPrint('SyncService: Error finding family: $e');
      if (e is TimeoutException) {
        debugPrint('SyncService: TIMEOUT occurred after 10 seconds');
      }
      return null;
    }
  }

  /// Pulls all users from the cloud for a given family and merges with local.
  Future<List<UserEntity>> pullUsers(String familyId) async {
    // Guard: Skip if Supabase isn't ready
    if (!isSupabaseReady()) {
      debugPrint('SyncService: Supabase not ready, skipping pullUsers');
      return [];
    }

    state = SyncStatus.syncing;
    try {
      final db = await ref.read(localDbProvider.future);
      final supabase = ref.read(supabaseClientProvider);

      final response = await supabase
          .from('users')
          .select()
          .eq('family_id', familyId)
          .timeout(const Duration(seconds: 15));

      final remoteUsers = response as List<dynamic>;
      final List<UserEntity> newUsers = [];

      await db.writeTxn(() async {
        for (final remote in remoteUsers) {
          // Parse remote user
          final remoteUser = UserEntity()
            ..name = remote['name']
            ..xp = remote['xp'] ?? 0
            ..level = remote['level'] ?? 1
            ..coins = remote['coins'] ?? 0
            ..role =
                (remote['role'] == 'admin') ? UserRole.admin : UserRole.member
            ..familyId = remote['family_id']
            ..hashedPin = remote['hashed_pin']
            ..currentStreak = remote['current_streak'] ?? 0
            ..lastLogDate = remote['last_log_date'] != null
                ? DateTime.tryParse(remote['last_log_date'])
                : null;

          // Check if exists locally
          // For now, we just insert/update based on name/family match?
          // Since Isar ID is local-only, we might duplicate users if we aren't careful.
          // Strategy: Since this is "Adopting", we blindly add them all for now.
          // Ideally, we loop through local users and update if names match.

          await db.userEntitys.put(remoteUser);
          newUsers.add(remoteUser);
        }
      });

      state = SyncStatus.success;
      debugPrint('SyncService: Pulled ${newUsers.length} users from cloud.');
      return newUsers;
    } catch (e) {
      state = SyncStatus.error;
      debugPrint('SyncService: Pull failed: $e');
      rethrow;
    }
  }

  /// Fetches child accounts from cloud (role != admin) WITHOUT saving to local DB.
  /// Used for the secure child selection flow.
  Future<List<Map<String, dynamic>>> fetchChildAccounts(String familyId) async {
    if (!isSupabaseReady()) {
      debugPrint(
          'SyncService: Supabase not ready, skipping fetchChildAccounts');
      return [];
    }

    try {
      final supabase = ref.read(supabaseClientProvider);

      // Fetch only children (role != 'admin')
      final response = await supabase
          .from('users')
          .select(
              'name, hashed_pin, xp, level, coins, current_streak, last_log_date, family_id, role')
          .eq('family_id', familyId)
          .neq('role', 'admin') // Only children, not parent
          .timeout(const Duration(seconds: 10));

      debugPrint('SyncService: Fetched ${response.length} child accounts');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      debugPrint('SyncService: Error fetching child accounts: $e');
      return [];
    }
  }

  /// Saves a single child account to the local database after PIN verification.
  Future<UserEntity?> activateChildAccount(
      Map<String, dynamic> childData) async {
    try {
      final db = await ref.read(localDbProvider.future);

      final user = UserEntity()
        ..name = childData['name']
        ..xp = childData['xp'] ?? 0
        ..level = childData['level'] ?? 1
        ..coins = childData['coins'] ?? 0
        ..role = UserRole.member
        ..familyId = childData['family_id']
        ..hashedPin = childData['hashed_pin']
        ..currentStreak = childData['current_streak'] ?? 0
        ..lastLogDate = childData['last_log_date'] != null
            ? DateTime.tryParse(childData['last_log_date'])
            : null;

      await db.writeTxn(() async {
        await db.userEntitys.put(user);
      });

      debugPrint('SyncService: Activated child account: ${user.name}');
      return user;
    } catch (e) {
      debugPrint('SyncService: Error activating child account: $e');
      return null;
    }
  }

  // --- SHOP SYNC ---

  Future<void> syncShopData() async {
    try {
      await pushRewards();
      await pushRedemptions();
      final user = ref.read(familyServiceProvider).value;
      if (user?.familyId != null) {
        await pullShopData(user!.familyId!);
      }
    } catch (e) {
      debugPrint('SyncService: Shop Sync Error: $e');
    }
  }

  Future<void> pullShopData(String familyId) async {
    await pullRewards(familyId);
    await pullRedemptions(familyId);
  }

  Future<int> pushRewards() async {
    try {
      final db = await ref.read(localDbProvider.future);
      final deviceId = await ref.read(deviceIdServiceProvider.future);
      final supabase = ref.read(supabaseClientProvider);

      final rewards = await db.rewardEntitys.where().findAll();

      int count = 0;
      for (final r in rewards) {
        final record = {
          'local_id': r.id,
          'device_guid': deviceId,
          'family_id': r.familyId,
          'title': r.title,
          'cost': r.cost,
          'icon_path': r.iconPath,
          'is_visible': r.isVisible,
          'updated_at': DateTime.now().toIso8601String(),
        };

        await supabase
            .from('rewards')
            .upsert(record, onConflict: 'device_guid,local_id');
        count++;
      }
      return count;
    } catch (e) {
      debugPrint('SyncService: Push Rewards Error: $e');
      return 0;
    }
  }

  Future<int> pushRedemptions() async {
    try {
      final db = await ref.read(localDbProvider.future);
      final deviceId = await ref.read(deviceIdServiceProvider.future);
      final supabase = ref.read(supabaseClientProvider);

      final redemptions = await db.redemptionEntitys.where().findAll();

      int count = 0;
      for (final r in redemptions) {
        final record = {
          'local_id': r.id,
          'device_guid': deviceId,
          'family_id': r.familyId,
          'child_id': r.childId,
          'child_name': r.childName,
          'reward_title': r.rewardTitle,
          'cost_snapshot': r.costSnapshot,
          'reward_id': r.rewardId,
          'status': r.status.name,
          'request_date': r.requestDate.toIso8601String(),
          'action_date': r.actionDate?.toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        };

        await supabase
            .from('redemptions')
            .upsert(record, onConflict: 'device_guid,local_id');
        count++;
      }
      return count;
    } catch (e) {
      debugPrint('SyncService: Push Redemptions Error: $e');
      return 0;
    }
  }

  Future<void> pullRewards(String familyId) async {
    try {
      final db = await ref.read(localDbProvider.future);
      final supabase = ref.read(supabaseClientProvider);

      final response = await supabase
          .from('rewards')
          .select()
          .eq('family_id', familyId)
          .timeout(const Duration(seconds: 10));

      final remoteRewards = response as List<dynamic>;

      await db.writeTxn(() async {
        for (final remote in remoteRewards) {
          // Check if reward already exists by title (simple deduplication for now)
          // In a robust system, we'd use a UUID shared across devices.
          final existing = await db.rewardEntitys
              .filter()
              .familyIdEqualTo(familyId)
              .titleEqualTo(remote['title'])
              .findFirst();

          if (existing != null) {
            // Update existing
            existing.cost = remote['cost'];
            existing.iconPath = remote['icon_path'] ?? '';
            existing.isVisible = remote['is_visible'] ?? true;
            existing.updatedAt = DateTime.tryParse(remote['updated_at'] ?? '');
            await db.rewardEntitys.put(existing);
          } else {
            // Create new
            final r = RewardEntity()
              ..familyId = remote['family_id']
              ..title = remote['title']
              ..cost = remote['cost']
              ..iconPath = remote['icon_path'] ?? ''
              ..isVisible = remote['is_visible'] ?? true
              ..updatedAt = DateTime.tryParse(remote['updated_at'] ?? '');
            await db.rewardEntitys.put(r);
          }
        }
      });
    } catch (e) {
      debugPrint('SyncService: Pull Rewards Error: $e');
    }
  }

  Future<void> pullRedemptions(String familyId) async {
    try {
      final db = await ref.read(localDbProvider.future);
      final supabase = ref.read(supabaseClientProvider);

      final response = await supabase
          .from('redemptions')
          .select()
          .eq('family_id', familyId)
          .timeout(const Duration(seconds: 10));

      final remoteList = response as List<dynamic>;

      await db.writeTxn(() async {
        for (final remote in remoteList) {
          final r = RedemptionEntity()
            ..familyId = remote['family_id']
            ..childId = remote['child_id']
            ..childName = remote['child_name'] ?? 'Unknown'
            ..rewardTitle = remote['reward_title']
            ..costSnapshot = remote['cost_snapshot']
            ..rewardId = remote['reward_id'] ?? 0
            ..status = RedemptionStatus.values.firstWhere(
                (e) => e.name == remote['status'],
                orElse: () => RedemptionStatus.pending)
            ..requestDate = DateTime.tryParse(remote['request_date'] ?? '') ??
                DateTime.now()
            ..actionDate = DateTime.tryParse(remote['action_date'] ?? '')
            ..updatedAt = DateTime.tryParse(remote['updated_at'] ?? '');

          // Simplistic syncing (append mostly, unless we match exactly?)
          // Matching simply by timestamp + child + reward?
          // Or accept duplicates?

          // Let's try to find existing by requestDate (approx) + childId
          final existing = await db.redemptionEntitys
              .filter()
              .familyIdEqualTo(familyId)
              .childIdEqualTo(r.childId)
              .rewardTitleEqualTo(r.rewardTitle)
              .requestDateEqualTo(r.requestDate)
              .findFirst();

          if (existing != null) {
            existing.status = r.status;
            existing.actionDate = r.actionDate;
            await db.redemptionEntitys.put(existing);
          } else {
            await db.redemptionEntitys.put(r);
          }
        }
      });
    } catch (e) {
      debugPrint('SyncService: Pull Redemptions Error: $e');
    }
  }

  // --- DUELS SYNC ---
  Future<void> syncDuels() async {
    try {
      await pushDuels();
      final user = ref.read(familyServiceProvider).value;
      if (user?.familyId != null) {
        await pullDuels(user!.familyId!);
      }
    } catch (e) {
      debugPrint('SyncService: Duels Sync Error: $e');
    }
  }

  Future<int> pushDuels() async {
    try {
      final db = await ref.read(localDbProvider.future);
      final deviceId = await ref.read(deviceIdServiceProvider.future);
      final supabase = ref.read(supabaseClientProvider);

      final duels = await db.duelEntitys.where().findAll();

      int count = 0;
      for (final d in duels) {
        final record = {
          'local_id': d.id,
          'device_guid': deviceId,
          'family_id': d.familyId,
          'creator_id': d.creatorId,
          'opponent_id': d.opponentId,
          'title': d.title,
          'description': d.description,
          'reward_coins': d.rewardCoins,
          'status': d.status.name,
          'winner_id': d.winnerId,
          'created_at': d.createdAt.toIso8601String(),
          'updated_at': d.updatedAt?.toIso8601String(),
        };

        await supabase
            .from('duels')
            .upsert(record, onConflict: 'device_guid,local_id');
        count++;
      }
      return count;
    } catch (e) {
      debugPrint('SyncService: Push Duels Error: $e');
      return 0;
    }
  }

  Future<void> pullDuels(String familyId) async {
    try {
      final db = await ref.read(localDbProvider.future);
      final supabase = ref.read(supabaseClientProvider);

      final response = await supabase
          .from('duels')
          .select()
          .eq('family_id', familyId)
          .timeout(const Duration(seconds: 10));

      final remoteList = response as List<dynamic>;

      await db.writeTxn(() async {
        for (final remote in remoteList) {
          final d = DuelEntity()
            ..familyId = remote['family_id']
            ..creatorId = remote['creator_id']
            ..opponentId = remote['opponent_id']
            ..title = remote['title']
            ..description = remote['description']
            ..rewardCoins = remote['reward_coins'] ?? 0
            ..status = DuelStatus.values.firstWhere(
                (e) => e.name == remote['status'],
                orElse: () => DuelStatus.pending)
            ..winnerId = remote['winner_id']
            ..createdAt =
                DateTime.tryParse(remote['created_at'] ?? '') ?? DateTime.now()
            ..updatedAt = DateTime.tryParse(remote['updated_at'] ?? '');

          // Stable matching? Match by created_at + creator_id + title?
          // Or status update?
          // For now, matching by title + creator + created_at approximation?
          // Let's match by title + creatorId.

          final existing = await db.duelEntitys
              .filter()
              .familyIdEqualTo(familyId)
              .creatorIdEqualTo(d.creatorId)
              .titleEqualTo(d.title)
              .findFirst();

          if (existing != null) {
            // Update status/winner
            existing.status = d.status;
            existing.winnerId = d.winnerId;
            existing.updatedAt = d.updatedAt;
            await db.duelEntitys.put(existing);
          } else {
            await db.duelEntitys.put(d);
          }
        }
      });
      debugPrint('SyncService: Pulled ${remoteList.length} duels');
    } catch (e) {
      debugPrint('SyncService: Pull Duels Error: $e');
    }
  }
}
