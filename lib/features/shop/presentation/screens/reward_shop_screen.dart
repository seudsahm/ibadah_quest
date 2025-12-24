import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/shop/logic/reward_service.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

class RewardShopScreen extends ConsumerWidget {
  const RewardShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userStreamProvider);
    final rewardsAsync = ref.watch(rewardServiceProvider);

    // Trigger sync when entering the shop
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(syncServiceProvider.notifier).syncShopData();
    });

    return Scaffold(
      backgroundColor: Colors.transparent, // Assumes background from MainLayout
      appBar: AppBar(
        title: const Text('Reward Shop', style: AppStyles.h2),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // Balance Display
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: GlassCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  children: [
                    const Icon(Icons.monetization_on,
                        color: Colors.amber, size: 20),
                    const SizedBox(width: 8),
                    userAsync.when(
                      data: (user) => Text('${user?.coins ?? 0}',
                          style: AppStyles.h3.copyWith(color: Colors.amber)),
                      loading: () => const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2)),
                      error: (_, __) => const Text('0'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: rewardsAsync.when(
        data: (rewards) {
          if (rewards.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.storefront, size: 64, color: Colors.white24),
                  SizedBox(height: 16),
                  Text('No rewards available yet!', style: AppStyles.body),
                  Text('Ask your parents to add some.',
                      style: AppStyles.caption),
                ],
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(AppDimens.p16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
            itemCount: rewards.length,
            itemBuilder: (context, index) {
              final reward = rewards[index];
              return GlassCard(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon placeholder (could be asset or emoji)
                    Text(
                      reward.iconPath.isNotEmpty ? reward.iconPath : '🎁',
                      style: const TextStyle(fontSize: 48),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      reward.title,
                      style: AppStyles.h3,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Consumer(
                      builder: (context, ref, child) {
                        final userCoins =
                            ref.watch(userStreamProvider).value?.coins ?? 0;
                        final canAfford = userCoins >= reward.cost;

                        return SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  canAfford ? Colors.indigoAccent : Colors.grey,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: canAfford
                                ? () => _confirmRedemption(context, ref,
                                    reward.title, reward.cost, reward.id)
                                : null,
                            child: Text('${reward.cost} Coins'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  void _confirmRedemption(BuildContext context, WidgetRef ref, String title,
      int cost, int rewardId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: const Text('Redeem Reward?', style: AppStyles.h2),
        content: Text(
          'Spend $cost coins for "$title"?\n\nYour parent will need to approve this.',
          style: AppStyles.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context); // Close dialog
              try {
                await ref
                    .read(rewardServiceProvider.notifier)
                    .requestRedemption(rewardId);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text(
                            'Redemption Requested! Waiting for approval.')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: const Text('Redeem'),
          ),
        ],
      ),
    );
  }
}
