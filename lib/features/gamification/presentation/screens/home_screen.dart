import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:confetti/confetti.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/quests/logic/quest_controller.dart';
import 'package:ibadah_quest/features/quests/providers/quest_provider.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/features/gamification/bosses/concrete_bosses.dart';
import 'package:ibadah_quest/features/gamification/presentation/screens/boss_battle_screen.dart';
import 'package:ibadah_quest/features/quran/presentation/widgets/khitmah_planner_card.dart';
import 'package:ibadah_quest/core/services/qaylulah_service.dart';
import 'package:ibadah_quest/features/quests/presentation/screens/dua_screen.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';
import 'package:ibadah_quest/features/social/presentation/screens/duel_hub_screen.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/features/ramadan/presentation/widgets/suhoor_iftar_card.dart';
import 'package:ibadah_quest/features/ramadan/presentation/widgets/taraweeh_card.dart';
import 'package:ibadah_quest/features/ramadan/presentation/screens/fatwa_screen.dart';
import 'package:ibadah_quest/features/hajj/presentation/widgets/hajj_mode_card.dart';
import 'package:ibadah_quest/features/hajj/presentation/widgets/arafah_mode_card.dart';
import 'package:ibadah_quest/features/nafs/logic/nafs_battle_service.dart';
import 'package:ibadah_quest/features/nafs/presentation/screens/nafs_battle_screen.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/learning_hub_screen.dart';
import 'package:ibadah_quest/features/salah/presentation/widgets/prayer_times_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(userStreamProvider);
    final questsAsync = ref.watch(questsStreamProvider);
    final season = ref.watch(seasonManagerProvider);

    // Trigger Confetti if Eid
    if (season == SeasonID.season_eid_fitr ||
        season == SeasonID.season_eid_adha) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_confettiController.state == ConfettiControllerState.stopped) {
          _confettiController.play();
        }
      });
    }

    // XP Multiplier Logic for Display
    String? xpBoostText;
    Color boostColor = Colors.transparent;

    if (season == SeasonID.season_ramadan) {
      xpBoostText = "2x XP (Ramadan)";
      boostColor = Colors.amber;
    } else if (season == SeasonID.season_eid_fitr ||
        season == SeasonID.season_eid_adha) {
      xpBoostText = "1.5x XP (Eid)";
      boostColor = Colors.greenAccent;
    } else if (season == SeasonID.season_sunnah) {
      xpBoostText = "1.25x XP (Sunnah)";
      boostColor = Colors.cyanAccent;
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimens.p16),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User Header
                  userAsync.when(
                    data: (UserEntity? user) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('As-salamu alaykum,',
                            style: AppStyles.caption),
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
                            if (xpBoostText != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: boostColor.withOpacity(0.2),
                                  border: Border.all(color: boostColor),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(xpBoostText,
                                    style: AppStyles.caption.copyWith(
                                        color: boostColor,
                                        fontWeight: FontWeight.bold)),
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
                      MaterialPageRoute(
                          builder: (_) => const DuaLibraryScreen()),
                    ),
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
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

                  // Prayer Times Card - All 5 Prayers
                  const PrayerTimesCard(),
                  const SizedBox(height: AppDimens.p16),

                  // Qaylulah Alarm Toggle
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

                  // Sha'ban Special UI
                  if (season == SeasonID.season_shaban) ...[
                    GlassCard(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Ramadan Readiness", style: AppStyles.h3),
                              Text("75%", style: AppStyles.caption),
                            ],
                          ),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: 0.75,
                            backgroundColor: Colors.white12,
                            color: Colors.indigoAccent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Perform daily warm-up quests to fill the bar!",
                            style: AppStyles.caption,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimens.p8),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: const Color(0xFF311B92),
                            title: const Text("Set Ramadan Intentions",
                                style: AppStyles.h2),
                            content: const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("What is your main goal for this Ramadan?",
                                    style: AppStyles.body),
                                SizedBox(height: 16),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "e.g., Complete Quran once...",
                                    filled: true,
                                    fillColor: Colors.white10,
                                    border: OutlineInputBorder(),
                                  ),
                                  style: AppStyles.body,
                                  maxLines: 3,
                                ),
                              ],
                            ),
                            actions: [
                              TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Cancel")),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.amber),
                                onPressed: () {
                                  Navigator.pop(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "Intention Set! May Allah accept it.")));
                                },
                                child: const Text("Commit",
                                    style: TextStyle(color: Colors.black)),
                              ),
                            ],
                          ),
                        );
                      },
                      child: GlassCard(
                        padding: const EdgeInsets.all(AppDimens.p12),
                        child: Row(
                          children: [
                            Icon(Icons.edit_note,
                                color: Colors.indigo.shade200),
                            const SizedBox(width: 12),
                            const Expanded(
                                child: Text("Set Intentions (Niyyah)",
                                    style: AppStyles.h3)),
                            const Icon(Icons.arrow_forward_ios,
                                size: 14, color: Colors.white54),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppDimens.p16),
                    const KhitmahPlannerCard(),
                  ],

                  // Ramadan Mode UI (F23, F24, F25)
                  if (season == SeasonID.season_ramadan) ...[
                    const SuhoorIftarCard(),
                    const SizedBox(height: AppDimens.p16),
                    const TaraweehCard(),
                    const SizedBox(height: AppDimens.p16),
                    // Fatwa Link
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const FatwaScreen()),
                      ),
                      child: GlassCard(
                        padding: const EdgeInsets.all(AppDimens.p12),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.amber.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.menu_book,
                                  color: Colors.amber, size: 20),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Ramadan Fatwa Collection",
                                      style: AppStyles.h3),
                                  Text("Learn and collect rulings",
                                      style: AppStyles.caption),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios,
                                size: 14, color: Colors.white54),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppDimens.p16),
                    // Khitmah Card also visible in Ramadan
                    const KhitmahPlannerCard(),
                  ],

                  // Hajj Mode UI (F26) - Dhul-Hijjah
                  if (season == SeasonID.season_eid_adha) ...[
                    const HajjModeCard(),
                    const SizedBox(height: AppDimens.p16),
                    const ArafahModeCard(),
                    const SizedBox(height: AppDimens.p16),
                  ],

                  // Nafs Battle Challenge (F28)
                  Consumer(
                    builder: (context, ref, _) {
                      final battlesAsync = ref.watch(nafsBattleServiceProvider);
                      return battlesAsync.when(
                        data: (battles) {
                          if (battles.isEmpty) return const SizedBox.shrink();
                          final randomBattle = ref
                              .read(nafsBattleServiceProvider.notifier)
                              .getRandomBattle();
                          if (randomBattle == null)
                            return const SizedBox.shrink();

                          return GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      NafsBattleScreen(battle: randomBattle)),
                            ),
                            child: GlassCard(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.deepPurple,
                                          Colors.purple.shade300
                                        ],
                                      ),
                                    ),
                                    child: const Icon(Icons.psychology,
                                        color: Colors.white, size: 28),
                                  ),
                                  const SizedBox(width: 16),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("Nafs Battle Challenge",
                                            style: AppStyles.h3),
                                        Text("Conquer your spiritual struggles",
                                            style: AppStyles.caption),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.amber.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Text("+50 XP",
                                        style: TextStyle(
                                            color: Colors.amber,
                                            fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      );
                    },
                  ),
                  const SizedBox(height: AppDimens.p16),

                  // Halal Duels Link
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const DuelHubScreen()),
                    ),
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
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
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Halal Duels', style: AppStyles.h3),
                                Text('Challenge your siblings!',
                                    style: AppStyles.caption),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right,
                              color: Colors.white54),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.p16),

                  // Learning Hub Link (Phase 8)
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LearningHubScreen()),
                    ),
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.school,
                                color: Colors.blue, size: 20),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Learning Hub", style: AppStyles.h3),
                                Text("Stories, Quizzes, & Scrapbook",
                                    style: AppStyles.caption),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right,
                              color: Colors.white54),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.p32),

                  // Ashura Special UI
                  if (season == SeasonID.season_ashura) ...[
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: const Color(0xFF263238),
                            title: const Text("The Day of Ashura",
                                style: AppStyles.h2),
                            content: const SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.waves,
                                      size: 48, color: Colors.cyanAccent),
                                  SizedBox(height: 16),
                                  Text(
                                    "On this day, Allah saved Musa (AS) and his people from Fir'aun.",
                                    style: AppStyles.body,
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 12),
                                  Text(
                                    "The Prophet ﷺ fasted on this day in gratitude, and we follow his Sunnah.",
                                    style: AppStyles.caption,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Close")),
                            ],
                          ),
                        );
                      },
                      child: GlassCard(
                        padding: const EdgeInsets.all(AppDimens.p16),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                  color: Colors.cyanAccent.withOpacity(0.2),
                                  shape: BoxShape.circle),
                              child: const Icon(Icons.history_edu,
                                  color: Colors.cyanAccent),
                            ),
                            const SizedBox(width: 16),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Story of Ashura", style: AppStyles.h3),
                                  Text("Learn why we fast today",
                                      style: AppStyles.caption),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios,
                                size: 14, color: Colors.white54),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppDimens.p16),
                  ],

                  // Quest List
                  const Text('Active Quests', style: AppStyles.h2),
                  const SizedBox(height: AppDimens.p12),
                  questsAsync.when(
                    data: (quests) {
                      if (quests.isEmpty) {
                        return const GlassCard(
                            child: Text("No active quests. Rest well!",
                                style: AppStyles.body));
                      }
                      return ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: quests.length,
                        itemBuilder: (context, index) {
                          final quest = quests[index];
                          return Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppDimens.p12),
                            child: GlassCard(
                              padding: EdgeInsets.zero,
                              child: ListTile(
                                onTap: () {
                                  ref
                                      .read(questControllerProvider.notifier)
                                      .completeQuest(quest);
                                  _confettiController.play();
                                  int earned = quest.xpReward;
                                  String bonusMsg = "";
                                  if (season == SeasonID.season_ramadan) {
                                    earned *= 2;
                                    bonusMsg = " (Ramadan 2x!)";
                                  } else if (season ==
                                          SeasonID.season_eid_fitr ||
                                      season == SeasonID.season_eid_adha) {
                                    earned = (earned * 1.5).round();
                                    bonusMsg = " (Eid Bonus!)";
                                  } else if (season == SeasonID.season_sunnah) {
                                    earned = (earned * 1.25).round();
                                    bonusMsg = " (Sunnah Bonus!)";
                                  }
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            'Completed ${quest.title}! +$earned XP$bonusMsg')),
                                  );
                                },
                                title: Text(quest.title,
                                    style: AppStyles.h2.copyWith(fontSize: 16)),
                                subtitle: Text(
                                    '${quest.xpReward} XP${xpBoostText != null ? " + Boost" : ""}',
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
                    error: (err, stack) => Text('Error loading quests: $err',
                        style: AppStyles.body),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple
              ],
            ),
          ),
        ],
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
