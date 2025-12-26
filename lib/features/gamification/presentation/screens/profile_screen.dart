import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/config/app_constants.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/family/presentation/screens/profile_switcher_screen.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/social/presentation/screens/leaderboard_screen.dart';
import 'package:ibadah_quest/features/reports/presentation/screens/legacy_scroll_screen.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/core/sync/nearby_sync_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:ibadah_quest/features/shop/presentation/screens/reward_shop_screen.dart';
import 'package:ibadah_quest/features/shop/presentation/screens/reward_management_screen.dart';
import 'package:ibadah_quest/features/shop/logic/reward_service.dart';
import 'package:isar/isar.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userStreamProvider);
    final user = ref.watch(familyServiceProvider).value;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.p16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('My Profile', style: AppStyles.h1),
                const SizedBox(height: AppDimens.p24),

                // User Card
                GestureDetector(
                  onTap: () => _showSeasonDialog(context, ref),
                  child: GlassCard(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.white24,
                          child:
                              Icon(Icons.person, size: 40, color: Colors.white),
                        ),
                        const SizedBox(width: AppDimens.p16),
                        Expanded(
                          child: userAsync.when(
                            data: (user) => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(user?.name ?? 'Musafir',
                                    style: AppStyles.h2),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.amber.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text('Lvl ${user?.level ?? 1}',
                                          style: AppStyles.caption.copyWith(
                                              color: Colors.amberAccent)),
                                    ),
                                    const SizedBox(width: 8),
                                    Text('${user?.xp ?? 0} XP',
                                        style: AppStyles.caption),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                    '${user?.currentStreak ?? 0} Day Streak 🔥',
                                    style: AppStyles.caption
                                        .copyWith(color: Colors.orangeAccent)),
                              ],
                            ),
                            loading: () => const CircularProgressIndicator(),
                            error: (e, _) => Text('Error: $e'),
                          ),
                        ),
                        const Icon(Icons.settings_display_outlined,
                            color: Colors.white38),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppDimens.p32),

                // Switch Profile (F12)
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ProfileSwitcherScreen()),
                  ),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.people_outline,
                            color: Colors.cyanAccent),
                        const SizedBox(width: 12),
                        Text('Switch Profile',
                            style: AppStyles.h2
                                .copyWith(color: Colors.cyanAccent)),
                        const Spacer(),
                        const Icon(Icons.chevron_right,
                            color: Colors.cyanAccent),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppDimens.p16),

                // Leaderboard (Phase 3)
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const LeaderboardScreen()),
                  ),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.leaderboard,
                            color: Colors.amberAccent),
                        const SizedBox(width: 12),
                        Text('Family Leaderboard',
                            style: AppStyles.h2
                                .copyWith(color: Colors.amberAccent)),
                        const Spacer(),
                        const Icon(Icons.chevron_right,
                            color: Colors.amberAccent),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppDimens.p24),

                // Reward Shop (Phase 3.2)
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RewardShopScreen()),
                  ),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.storefront, color: Colors.greenAccent),
                        const SizedBox(width: 12),
                        Text('Reward Shop',
                            style: AppStyles.h2
                                .copyWith(color: Colors.greenAccent)),
                        const Spacer(),
                        Consumer(builder: (context, ref, _) {
                          final coins =
                              ref.watch(userStreamProvider).value?.coins ?? 0;
                          return Text('$coins 🪙', style: AppStyles.body);
                        }),
                        const SizedBox(width: 8),
                        const Icon(Icons.chevron_right,
                            color: Colors.greenAccent),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppDimens.p24),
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
                        onTap: () => _showSeasonDialog(context, ref),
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
                                    onPressed: () async {
                                      final user =
                                          ref.read(familyServiceProvider).value;
                                      if (user != null) {
                                        await ref
                                            .read(nearbySyncServiceProvider
                                                .notifier)
                                            .startAdvertising(user.name);
                                        if (context.mounted) {
                                          Navigator.pop(context);
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content: Text(
                                                    'Broadcasting... Searching for family.')),
                                          );
                                        }
                                      }
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                  OutlinedButton.icon(
                                    icon: const Icon(Icons.search),
                                    label: const Text('Find Family'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white70,
                                      side: const BorderSide(
                                          color: Colors.white24),
                                    ),
                                    onPressed: () async {
                                      await ref
                                          .read(nearbySyncServiceProvider
                                              .notifier)
                                          .startDiscovery();
                                      if (context.mounted) {
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  'Scanning... Ensure family is broadcasting.')),
                                        );
                                      }
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                  TextButton(
                                    onPressed: () => ref
                                        .read(
                                            nearbySyncServiceProvider.notifier)
                                        .stopAll(),
                                    child: const Text('Stop Sync',
                                        style:
                                            TextStyle(color: Colors.redAccent)),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const Divider(color: Colors.white24, height: 1),
                      // Only show Invite Code to Admins (Parents)
                      if (user?.role == UserRole.admin) ...[
                        Consumer(
                          builder: (context, ref, child) {
                            final pendingRequests =
                                ref.watch(pendingRedemptionsProvider).value ??
                                    [];
                            return ListTile(
                              leading: Stack(
                                children: [
                                  const Icon(Icons.local_mall_outlined,
                                      color: Colors.white70),
                                  if (pendingRequests.isNotEmpty)
                                    Positioned(
                                      right: 0,
                                      top: 0,
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 12,
                                          minHeight: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              title: const Text('Manage Shop',
                                  style: AppStyles.body),
                              trailing: const Icon(Icons.chevron_right,
                                  color: Colors.white54),
                              onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const RewardManagementScreen())),
                            );
                          },
                        ),
                        const Divider(color: Colors.white24, height: 1),
                        ListTile(
                          leading: const Icon(Icons.person_add,
                              color: Colors.white70),
                          title: const Text('Invite Family Member',
                              style: AppStyles.body),
                          trailing: const Icon(Icons.chevron_right,
                              color: Colors.white54),
                          onTap: () async {
                            // Force sync ensure parent data is in cloud
                            try {
                              await ref
                                  .read(syncServiceProvider.notifier)
                                  .pushUsers();
                            } catch (e) {
                              debugPrint('Sync failed during invite: $e');
                            }

                            final user = ref.read(familyServiceProvider).value;
                            if (user?.familyId == null) return;
                            // Generate simple 6-char code from UUID
                            final code =
                                user!.familyId!.substring(0, 6).toUpperCase();
                            if (context.mounted) {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  backgroundColor: Colors.indigo.shade900,
                                  title: const Text('Invite Code',
                                      style: AppStyles.h2),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text(
                                        'Share this code with your child to let them join your family.',
                                        style: AppStyles.body,
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 24),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 16, horizontal: 32),
                                        decoration: BoxDecoration(
                                          color: Colors.black26,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                              color: Colors.amber, width: 2),
                                        ),
                                        child: Text(
                                          code,
                                          style: AppStyles.h1.copyWith(
                                              color: Colors.amber,
                                              letterSpacing: 8),
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      const Text(
                                        'Enter this on the "Join Family" screen.',
                                        style: AppStyles.caption,
                                      ),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Close'),
                                    ),
                                  ],
                                ),
                              );
                            }
                          },
                        ),
                        const Divider(color: Colors.white24, height: 1),
                        // Manage Child PINs
                        ListTile(
                          leading: const Icon(Icons.pin_outlined,
                              color: Colors.white70),
                          title: const Text('Manage Child PINs',
                              style: AppStyles.body),
                          trailing: const Icon(Icons.chevron_right,
                              color: Colors.white54),
                          onTap: () => _showManageChildPinsDialog(context, ref),
                        ),
                        const Divider(color: Colors.white24, height: 1),
                      ],
                      ListTile(
                        leading: const Icon(Icons.history_edu,
                            color: Colors.white70),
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
                        leading: const Icon(Icons.info_outline,
                            color: Colors.white70),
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
      ),
    );
  }

  void _showManageChildPinsDialog(BuildContext context, WidgetRef ref) async {
    final db = await ref.read(localDbProvider.future);
    final currentUser = ref.read(familyServiceProvider).value;

    if (currentUser?.familyId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No family found')),
      );
      return;
    }

    // Get all children in the family (role != admin)
    final children = await db.userEntitys
        .filter()
        .familyIdEqualTo(currentUser!.familyId!)
        .roleEqualTo(UserRole.member)
        .findAll();

    if (children.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('No child accounts found. Create children first!')),
        );
      }
      return;
    }

    if (context.mounted) {
      showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: Colors.indigo.shade900,
          title: const Text('Manage Child PINs', style: AppStyles.h2),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: children.length,
              itemBuilder: (context, index) {
                final child = children[index];
                final hasPin =
                    child.hashedPin != null && child.hashedPin!.isNotEmpty;
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        hasPin ? Colors.green.shade700 : Colors.orange.shade700,
                    child: Icon(
                      hasPin ? Icons.lock : Icons.lock_open,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  title: Text(child.name, style: AppStyles.body),
                  subtitle: Text(
                    hasPin ? 'PIN is set ✓' : 'No PIN - Tap to set',
                    style: TextStyle(
                      color: hasPin
                          ? Colors.green.shade300
                          : Colors.orange.shade300,
                      fontSize: 12,
                    ),
                  ),
                  trailing: const Icon(Icons.edit, color: Colors.white54),
                  onTap: () => _showSetPinDialog(dialogContext, ref, child, db),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child:
                  const Text('Close', style: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
      );
    }
  }

  void _showSetPinDialog(
      BuildContext context, WidgetRef ref, UserEntity child, Isar db) {
    final pinController = TextEditingController();
    final confirmController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (pinContext) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: Text('Set PIN for ${child.name}', style: AppStyles.h2),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Create a 4-digit PIN that your child will use to log in on their device.',
              style: AppStyles.body,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white, fontSize: 24, letterSpacing: 8),
              decoration: InputDecoration(
                labelText: 'New PIN',
                labelStyle: const TextStyle(color: Colors.white54),
                hintText: '••••',
                hintStyle: const TextStyle(color: Colors.white38),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white24),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.amber.shade700),
                ),
                counterText: '',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: confirmController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white, fontSize: 24, letterSpacing: 8),
              decoration: InputDecoration(
                labelText: 'Confirm PIN',
                labelStyle: const TextStyle(color: Colors.white54),
                hintText: '••••',
                hintStyle: const TextStyle(color: Colors.white38),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white24),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.amber.shade700),
                ),
                counterText: '',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(pinContext),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700),
            onPressed: () async {
              final pin = pinController.text.trim();
              final confirm = confirmController.text.trim();

              if (pin.length != 4) {
                ScaffoldMessenger.of(pinContext).showSnackBar(
                  const SnackBar(
                      content: Text('PIN must be 4 digits'),
                      backgroundColor: Colors.red),
                );
                return;
              }

              if (pin != confirm) {
                ScaffoldMessenger.of(pinContext).showSnackBar(
                  const SnackBar(
                      content: Text('PINs do not match'),
                      backgroundColor: Colors.red),
                );
                return;
              }

              // Save the PIN (storing plain for MVP, should hash in production)
              child.hashedPin = pin;
              await db.writeTxn(() async {
                await db.userEntitys.put(child);
              });

              // Sync to cloud
              try {
                await ref.read(syncServiceProvider.notifier).pushUsers();
              } catch (e) {
                debugPrint('Failed to sync PIN: $e');
              }

              if (pinContext.mounted) {
                Navigator.pop(pinContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('PIN set for ${child.name}! ✓'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Save PIN'),
          ),
        ],
      ),
    );
  }

  void _showSeasonDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: const Text('Select Season', style: AppStyles.h2),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Default Season', style: AppStyles.body),
              leading: const Icon(Icons.wb_sunny, color: Colors.amber),
              onTap: () {
                ref
                    .read(seasonManagerProvider.notifier)
                    .setSeason(SeasonID.season_default);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Ramadan Mode', style: AppStyles.body),
              leading:
                  const Icon(Icons.nightlight_round, color: Colors.cyanAccent),
              onTap: () {
                ref
                    .read(seasonManagerProvider.notifier)
                    .setSeason(SeasonID.season_ramadan);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Eid al-Fitr', style: AppStyles.body),
              leading: const Icon(Icons.celebration, color: Colors.greenAccent),
              onTap: () {
                ref
                    .read(seasonManagerProvider.notifier)
                    .setSeason(SeasonID.season_eid_fitr);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Eid al-Adha', style: AppStyles.body),
              leading: const Icon(Icons.mosque, color: Colors.amberAccent),
              onTap: () {
                ref
                    .read(seasonManagerProvider.notifier)
                    .setSeason(SeasonID.season_eid_adha);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Weekly Sunnah', style: AppStyles.body),
              leading:
                  const Icon(Icons.wb_twilight, color: Colors.orangeAccent),
              onTap: () {
                ref
                    .read(seasonManagerProvider.notifier)
                    .setSeason(SeasonID.season_sunnah);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title:
                  const Text('Sha\'ban (Preparation)', style: AppStyles.body),
              leading: const Icon(Icons.hourglass_bottom,
                  color: Colors.indigoAccent),
              onTap: () {
                ref
                    .read(seasonManagerProvider.notifier)
                    .setSeason(SeasonID.season_shaban);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Ashura (Atonement)', style: AppStyles.body),
              leading: const Icon(Icons.waves, color: Colors.cyanAccent),
              onTap: () {
                ref
                    .read(seasonManagerProvider.notifier)
                    .setSeason(SeasonID.season_ashura);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
