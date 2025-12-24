import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:ibadah_quest/core/sync/sync_status.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

/// Displays a family leaderboard showing XP rankings.
class LeaderboardScreen extends ConsumerWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final syncStatus = ref.watch(syncServiceProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.p16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: AppDimens.p8),
                    const Text('Family Leaderboard', style: AppStyles.h1),
                  ],
                ),
                const SizedBox(height: AppDimens.p8),
                _buildSyncStatusBanner(syncStatus, ref),
                const SizedBox(height: AppDimens.p24),
                Expanded(
                  child: FutureBuilder<List<UserEntity>>(
                    future: ref
                        .read(familyServiceProvider.notifier)
                        .getAllProfiles(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final users = List<UserEntity>.from(snapshot.data!);
                      users.sort((a, b) => b.xp.compareTo(a.xp));

                      return ListView.separated(
                        itemCount: users.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: AppDimens.p12),
                        itemBuilder: (context, index) {
                          return _buildLeaderboardCard(users[index], index + 1);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSyncStatusBanner(SyncStatus status, WidgetRef ref) {
    Color color;
    String text;
    IconData icon;

    switch (status) {
      case SyncStatus.idle:
        color = Colors.grey;
        text = 'Tap to sync with cloud';
        icon = Icons.cloud_queue;
        break;
      case SyncStatus.syncing:
        color = Colors.blue;
        text = 'Syncing...';
        icon = Icons.sync;
        break;
      case SyncStatus.success:
        color = Colors.green;
        text = 'Synced!';
        icon = Icons.cloud_done;
        break;
      case SyncStatus.error:
        color = Colors.red;
        text = 'Sync failed. Tap to retry.';
        icon = Icons.cloud_off;
        break;
    }

    return GestureDetector(
      onTap: status != SyncStatus.syncing
          ? () async {
              try {
                await ref.read(syncServiceProvider.notifier).pushUsers();
              } catch (_) {}
            }
          : null,
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(text, style: AppStyles.caption.copyWith(color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardCard(UserEntity user, int rank) {
    final isTop3 = rank <= 3;
    final medalColor = rank == 1
        ? Colors.amber
        : rank == 2
            ? Colors.grey.shade300
            : rank == 3
                ? Colors.brown.shade300
                : Colors.transparent;

    return GlassCard(
      padding: const EdgeInsets.all(AppDimens.p16),
      child: Row(
        children: [
          // Rank
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isTop3 ? medalColor.withOpacity(0.3) : Colors.white12,
              border: Border.all(color: isTop3 ? medalColor : Colors.white24),
            ),
            child: Center(
              child: Text(
                '$rank',
                style: AppStyles.h2.copyWith(
                  color: isTop3 ? medalColor : Colors.white70,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppDimens.p16),
          // User info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name, style: AppStyles.h2),
                Text('Level ${user.level}', style: AppStyles.caption),
              ],
            ),
          ),
          // XP
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${user.xp}',
                  style: AppStyles.h1.copyWith(color: Colors.amber)),
              const Text('XP', style: AppStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
