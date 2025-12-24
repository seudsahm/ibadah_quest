import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/shop/logic/reward_service.dart';
import 'package:ibadah_quest/features/shop/data/models/reward_entity.dart';
import 'package:ibadah_quest/features/shop/data/models/redemption_entity.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';

class RewardManagementScreen extends ConsumerWidget {
  const RewardManagementScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor:
            Colors.transparent, // Assumes background from MainLayout
        appBar: AppBar(
          title: const Text('Shop Management', style: AppStyles.h2),
          backgroundColor: Colors.transparent,
          elevation: 0,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Approvals'),
              Tab(text: 'Manage Rewards'),
            ],
            labelColor: Colors.amber,
            unselectedLabelColor: Colors.white60,
            indicatorColor: Colors.amber,
          ),
        ),
        body: const TabBarView(
          children: [
            _ApprovalsTab(),
            _ManageRewardsTab(),
          ],
        ),
      ),
    );
  }
}

class _ApprovalsTab extends ConsumerWidget {
  const _ApprovalsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pendingAsync = ref.watch(pendingRedemptionsProvider);

    return pendingAsync.when(
      data: (redemptions) {
        if (redemptions.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_outline,
                    size: 64, color: Colors.white24),
                SizedBox(height: 16),
                Text('No pending requests!', style: AppStyles.body),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(AppDimens.p16),
          itemCount: redemptions.length,
          itemBuilder: (context, index) {
            final RedemptionEntity r = redemptions[index];
            return Card(
              color: Colors.white.withOpacity(0.05),
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.person, color: Colors.amber, size: 20),
                        const SizedBox(width: 8),
                        Text(r.childName, style: AppStyles.h3),
                        const Spacer(),
                        Text(
                          '${r.costSnapshot} Coins',
                          style: AppStyles.body.copyWith(color: Colors.amber),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Requested: ${r.rewardTitle}',
                      style: AppStyles.body,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => ref
                              .read(rewardServiceProvider.notifier)
                              .rejectRedemption(r.id),
                          child: const Text('Reject',
                              style: TextStyle(color: Colors.redAccent)),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade700,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () => ref
                              .read(rewardServiceProvider.notifier)
                              .approveRedemption(r.id),
                          child: const Text('Approve'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }
}

class _ManageRewardsTab extends ConsumerWidget {
  const _ManageRewardsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rewardsAsync = ref.watch(rewardServiceProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: () => _showAddRewardDialog(context, ref),
        child: const Icon(Icons.add, color: Colors.black),
      ),
      body: rewardsAsync.when(
        data: (rewards) {
          if (rewards.isEmpty) {
            return const Center(
                child: Text('No rewards created.', style: AppStyles.body));
          }
          return ListView.builder(
            itemCount: rewards.length,
            itemBuilder: (context, index) {
              final RewardEntity reward = rewards[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.white10,
                  child:
                      Text(reward.iconPath.isNotEmpty ? reward.iconPath : '🎁'),
                ),
                title: Text(reward.title, style: AppStyles.body),
                subtitle:
                    Text('${reward.cost} Coins', style: AppStyles.caption),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () => _confirmDelete(context, ref, reward),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }

  void _confirmDelete(
      BuildContext context, WidgetRef ref, RewardEntity reward) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: const Text('Delete Reward?', style: AppStyles.h2),
        content: Text('Are you sure you want to delete "${reward.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await ref
                  .read(rewardServiceProvider.notifier)
                  .deleteReward(reward.id);
            },
            child:
                const Text('Delete', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  void _showAddRewardDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final costController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: const Text('New Reward', style: AppStyles.h2),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Title',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: costController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Cost (Coins)',
                labelStyle: TextStyle(color: Colors.white70),
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final title = titleController.text.trim();
              final cost = int.tryParse(costController.text.trim());

              if (title.isNotEmpty && cost != null) {
                Navigator.pop(context);
                await ref
                    .read(rewardServiceProvider.notifier)
                    .addReward(title, cost, '🎁');
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
