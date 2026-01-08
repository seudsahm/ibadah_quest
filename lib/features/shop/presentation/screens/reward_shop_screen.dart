import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/shop/logic/reward_service.dart';

class RewardShopScreen extends ConsumerWidget {
  const RewardShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userStreamProvider);
    final rewardsAsync = ref.watch(rewardServiceProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(syncServiceProvider.notifier).syncShopData();
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text('Reward Shop',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1E293B)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade200)),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on,
                      color: NoorPalette.divineGold, size: 20),
                  const SizedBox(width: 8),
                  userAsync.when(
                    data: (user) => Text('${user?.coins ?? 0}',
                        style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E293B))),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const Text('0'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: rewardsAsync.when(
        data: (rewards) {
          if (rewards.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100, shape: BoxShape.circle),
                    child: Icon(Icons.storefront,
                        size: 48, color: Colors.grey.shade400),
                  ),
                  const SizedBox(height: 16),
                  Text('Shelves seem empty...',
                      style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B))),
                  Text('Ask your parents to add items!',
                      style: GoogleFonts.outfit(color: Colors.grey)),
                ],
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            itemCount: rewards.length,
            itemBuilder: (context, index) {
              final reward = rewards[index];
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 5))
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(reward.iconPath.isNotEmpty ? reward.iconPath : '🎁',
                        style: const TextStyle(fontSize: 48)),
                    const SizedBox(height: 16),
                    Text(reward.title,
                        style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E293B)),
                        textAlign: TextAlign.center,
                        maxLines: 2),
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
                                backgroundColor: canAfford
                                    ? NoorPalette.emeraldInk
                                    : Colors.grey.shade300,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12))),
                            onPressed: canAfford
                                ? () => _confirmRedemption(context, ref,
                                    reward.title, reward.cost, reward.id)
                                : null,
                            child: Text('${reward.cost} Coins',
                                style: GoogleFonts.outfit()),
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
        loading: () => const Center(
            child: CircularProgressIndicator(color: NoorPalette.emeraldInk)),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  void _confirmRedemption(BuildContext context, WidgetRef ref, String title,
      int cost, int rewardId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Redeem Reward?',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: Text(
            'Spend $cost coins for "$title"?\n\nYour parent will need to approve this.',
            style: GoogleFonts.outfit()),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel',
                  style: GoogleFonts.outfit(color: Colors.grey))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: NoorPalette.emeraldInk),
            onPressed: () async {
              Navigator.pop(context);
              try {
                await ref
                    .read(rewardServiceProvider.notifier)
                    .requestRedemption(rewardId);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(
                          'Redemption Requested! Waiting for approval.',
                          style: GoogleFonts.outfit())));
                }
              } catch (e) {
                if (context.mounted)
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text('Error: $e')));
              }
            },
            child:
                Text('Redeem', style: GoogleFonts.outfit(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
