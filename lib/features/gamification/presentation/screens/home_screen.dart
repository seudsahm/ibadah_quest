import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/quests/logic/quest_controller.dart';
import 'package:ibadah_quest/features/quests/providers/quest_provider.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/features/gamification/bosses/concrete_bosses.dart';
import 'package:ibadah_quest/features/gamification/presentation/screens/boss_battle_screen.dart';
import 'package:ibadah_quest/core/services/qaylulah_service.dart';
import 'package:ibadah_quest/features/quests/presentation/screens/dua_screen.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';
import 'package:ibadah_quest/features/social/presentation/screens/duel_hub_screen.dart';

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
                data: (UserEntity? user) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('As-salamu alaykum,', style: AppStyles.caption),
                    const SizedBox(height: AppDimens.p8),
                    Text(user?.name ?? 'Musafir', style: AppStyles.h1),
                    const SizedBox(height: AppDimens.p4),
                    Wrap(
                      spacing: AppDimens.p12,
                      runSpacing: AppDimens.p8,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 16),
                            const SizedBox(width: 4),
                            Text('Level ${user?.level ?? 1}',
                                style: AppStyles.h2),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.bolt,
                                color: Colors.orangeAccent, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${(user?.currentStreak ?? 0) > 9999 ? '999+' : user?.currentStreak ?? 0} Day Streak',
                              style: AppStyles.h2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimens.p8),
                    Wrap(
                      spacing: AppDimens.p8,
                      runSpacing: AppDimens.p8,
                      children: [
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
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.amber.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: Colors.amber.withOpacity(0.3)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.monetization_on,
                                  color: Colors.amber, size: 12),
                              const SizedBox(width: 4),
                              Text('${user?.coins ?? 0} Coins',
                                  style: AppStyles.caption
                                      .copyWith(color: Colors.amber)),
                            ],
                          ),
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
              const SizedBox(height: AppDimens.p16),

              // Du'as Link
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DuaScreen()),
                ),
                child: GlassCard(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.menu_book,
                          color: Colors.cyanAccent, size: 20),
                      const SizedBox(width: 8),
                      Text('Sacred Duʿāʾs',
                          style: AppStyles.caption
                              .copyWith(color: Colors.cyanAccent)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppDimens.p16),

              // Prayer Times Card
              ref.watch(nextPrayerInfoProvider).when(
                    data: (info) {
                      if (info == null) return const SizedBox.shrink();

                      return GlassCard(
                        padding: const EdgeInsets.all(AppDimens.p16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ref
                                      .read(prayerTimeServiceProvider.notifier)
                                      .getPrayerName(info.current),
                                  style: AppStyles.h2
                                      .copyWith(color: Colors.white70),
                                ),
                                const Text('Current Prayer',
                                    style: AppStyles.caption),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  ref
                                      .read(prayerTimeServiceProvider.notifier)
                                      .getPrayerName(info.next),
                                  style: AppStyles.h2.copyWith(
                                    color: info.isTomorrow
                                        ? Colors.orangeAccent
                                        : Colors.white,
                                  ),
                                ),
                                if (info.nextTime != null)
                                  Text(
                                    '${info.isTomorrow ? "Tomorrow" : "Next"} at ${info.nextTime!.hour.toString().padLeft(2, '0')}:${info.nextTime!.minute.toString().padLeft(2, '0')}',
                                    style: AppStyles.caption,
                                  ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                    loading: () => const LinearProgressIndicator(),
                    error: (err, _) => GlassCard(
                      padding: const EdgeInsets.all(AppDimens.p12),
                      child: Text(
                        'Location Error: $err',
                        style:
                            AppStyles.caption.copyWith(color: Colors.redAccent),
                      ),
                    ),
                  ),

              const SizedBox(height: AppDimens.p16),

              // Qaylulah Alarm Toggle (F10)
              ref.watch(qaylulahServiceProvider).when(
                    data: (enabled) => GlassCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: Row(
                        children: [
                          const Icon(Icons.bedtime_outlined,
                              color: Colors.indigoAccent),
                          const SizedBox(width: AppDimens.p12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Qaylulah Alarm', style: AppStyles.h2),
                                Text('Sunnah nap reminder',
                                    style: AppStyles.caption),
                              ],
                            ),
                          ),
                          Switch(
                            value: enabled,
                            onChanged: (val) => ref
                                .read(qaylulahServiceProvider.notifier)
                                .toggleAlarm(val),
                            activeColor: Colors.amber,
                          ),
                        ],
                      ),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),

              const SizedBox(height: AppDimens.p16),

              // Halal Duels Link
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DuelHubScreen()),
                ),
                child: GlassCard(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.shield,
                            color: Colors.amber, size: 24),
                      ),
                      const SizedBox(width: 16),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Halal Duels', style: AppStyles.h3),
                          Text('Challenge your siblings!',
                              style: AppStyles.caption),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.chevron_right, color: Colors.white54),
                    ],
                  ),
                ),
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
