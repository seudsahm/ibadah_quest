import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/quests/logic/quest_controller.dart';
import 'package:ibadah_quest/features/quests/providers/quest_provider.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/features/gamification/bosses/concrete_bosses.dart';
import 'package:ibadah_quest/presentation/screens/battles/boss_battle_screen.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userStreamProvider);
    final questsAsync = ref.watch(questsStreamProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.p16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Header
              userAsync.when(
                data: (user) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('As-salamu alaykum,', style: AppStyles.caption),
                    const SizedBox(height: AppDimens.p8),
                    Text(user?.name ?? 'Musafir', style: AppStyles.h1),
                    const SizedBox(height: AppDimens.p4),
                    Row(
                      children: [
                        Text('Level ${user?.level ?? 1}', style: AppStyles.h2),
                        const SizedBox(width: AppDimens.p12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('${user?.xp ?? 0} XP',
                              style: AppStyles.caption),
                        ),
                      ],
                    ),
                  ],
                ),
                loading: () =>
                    const Text('Loading user...', style: AppStyles.caption),
                error: (err, stack) => Text('Error: $err',
                    style: AppStyles.caption.copyWith(color: Colors.red)),
              ),

              const SizedBox(height: AppDimens.p32),

              // Quest List
              const Text('Active Quests', style: AppStyles.h2),
              const SizedBox(height: AppDimens.p12),

              Expanded(
                child: questsAsync.when(
                  data: (quests) {
                    if (quests.isEmpty) {
                      return const GlassCard(
                          child: Text("No active quests. Rest well!",
                              style: AppStyles.body));
                    }
                    return ListView.builder(
                      itemCount: quests.length,
                      itemBuilder: (context, index) {
                        final quest = quests[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppDimens.p12),
                          child: GlassCard(
                            padding: EdgeInsets.zero,
                            child: ListTile(
                              onTap: () {
                                ref
                                    .read(questControllerProvider.notifier)
                                    .completeQuest(quest);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          'Completed ${quest.title}! +${quest.xpReward} XP')),
                                );
                              },
                              title: Text(quest.title,
                                  style: AppStyles.h2.copyWith(fontSize: 16)),
                              subtitle: Text('${quest.xpReward} XP',
                                  style: AppStyles.caption),
                              trailing: const Icon(Icons.check_circle_outline,
                                  color: Colors.white70),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),
                            ),
                          ),
                        );
                      },
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, stack) =>
                      Text('Error loading quests: $err', style: AppStyles.body),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.redAccent,
        icon: const Icon(Icons.flash_on, color: Colors.white),
        label: const Text('FIGHT NAFS',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => BossBattleScreen(boss: SleepGiant())),
          );
        },
      ),
    );
  }
}
