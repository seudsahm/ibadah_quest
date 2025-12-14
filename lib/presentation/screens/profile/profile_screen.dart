import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/config/app_constants.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/core/providers/season_provider.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/presentation/screens/reports/legacy_scroll_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userStreamProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.p16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('My Profile', style: AppStyles.h1),
              const SizedBox(height: AppDimens.p24),

              // User Card
              GlassCard(
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.person, size: 32, color: Colors.white),
                    ),
                    const SizedBox(width: AppDimens.p16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        userAsync.when(
                          data: (user) => Text(user?.name ?? 'Musafir',
                              style: AppStyles.h2),
                          loading: () =>
                              const Text('Loading...', style: AppStyles.body),
                          error: (_, __) =>
                              const Text('Error', style: AppStyles.body),
                        ),
                        Text('Member since 1445 AH', style: AppStyles.caption),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimens.p32),
              const Text('Settings', style: AppStyles.h2),
              const SizedBox(height: AppDimens.p12),

              GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.palette_outlined,
                          color: Colors.white70),
                      title: const Text('Appearance', style: AppStyles.body),
                      subtitle: const Text('Current Season: Default',
                          style: AppStyles.caption),
                      trailing: const Icon(Icons.chevron_right,
                          color: Colors.white54),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            backgroundColor: Colors.indigo.shade900,
                            title: const Text('Select Season',
                                style: AppStyles.h2),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  title: const Text('Default Season',
                                      style: AppStyles.body),
                                  leading: const Icon(Icons.wb_sunny,
                                      color: Colors.amber),
                                  onTap: () {
                                    ref
                                        .read(seasonProvider.notifier)
                                        .setSeason(SeasonID.season_default);
                                    Navigator.pop(context);
                                  },
                                ),
                                ListTile(
                                  title: const Text('Ramadan Mode',
                                      style: AppStyles.body),
                                  leading: const Icon(Icons.nightlight_round,
                                      color: Colors.cyanAccent),
                                  onTap: () {
                                    ref
                                        .read(seasonProvider.notifier)
                                        .setSeason(SeasonID.season_ramadan);
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const Divider(color: Colors.white24, height: 1),
                    ListTile(
                      leading: const Icon(Icons.sync, color: Colors.white70),
                      title: const Text('Family Sync', style: AppStyles.body),
                      trailing: const Icon(Icons.chevron_right,
                          color: Colors.white54),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            backgroundColor: Colors.indigo.shade900,
                            title: const Text('Family Sync (Beta)',
                                style: AppStyles.h2),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Sync your progress with family members nearby without internet.',
                                  style: AppStyles.body,
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton.icon(
                                  icon: const Icon(Icons.wifi_tethering),
                                  label: const Text('Broadcast My Stats'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.purpleAccent,
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              'Broadcasting... (Simulation)')),
                                    );
                                  },
                                ),
                                const SizedBox(height: 8),
                                OutlinedButton.icon(
                                  icon: const Icon(Icons.search),
                                  label: const Text('Find Family'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.white70,
                                    side:
                                        const BorderSide(color: Colors.white24),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content:
                                              Text('Scanning... (Simulation)')),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const Divider(color: Colors.white24, height: 1),
                    ListTile(
                      leading:
                          const Icon(Icons.history_edu, color: Colors.white70),
                      title: const Text('Legacy Scroll (Report)',
                          style: AppStyles.body),
                      trailing: const Icon(Icons.chevron_right,
                          color: Colors.white54),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const LegacyScrollScreen()),
                        );
                      },
                    ),
                    const Divider(color: Colors.white24, height: 1),
                    ListTile(
                      leading:
                          const Icon(Icons.info_outline, color: Colors.white70),
                      title: const Text('About', style: AppStyles.body),
                      subtitle: Text('Version ${AppConstants.appVersion}',
                          style: AppStyles.caption),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
