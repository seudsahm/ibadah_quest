import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/presentation/screens/main_screen.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/config/app_constants.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:uuid/uuid.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/backgrounds/default.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.mosque, size: 80, color: Colors.white),
                  const SizedBox(height: 24),
                  const Text(
                    'Welcome to Ibadah Quest',
                    style: AppStyles.h1,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Begin your journey towards Jannah.',
                    style: AppStyles.body,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 64),

                  // Parent Option
                  _RoleButton(
                    icon: Icons.shield,
                    title: 'Create Family',
                    subtitle: 'I am a Parent',
                    color: Colors.amber,
                    onTap: () => _createFamily(context, ref),
                  ),
                  const SizedBox(height: 16),

                  // Child Option
                  _RoleButton(
                    icon: Icons.child_care,
                    title: 'Join Family',
                    subtitle: 'I am a Child',
                    color: Colors.cyanAccent,
                    onTap: () => _showJoinDialog(context, ref),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _createFamily(BuildContext context, WidgetRef ref) async {
    final db = await ref.read(localDbProvider.future);
    final familyId = const Uuid().v4();

    // Create Admin User
    final parent = UserEntity()
      ..name = 'Parent'
      ..role = UserRole.admin
      ..familyId = familyId
      ..xp = 0
      ..level = 1;

    await db.writeTxn(() async {
      await db.userEntitys.put(parent);
    });

    // Ensure family is created in cloud so child can find it
    try {
      await ref.read(syncServiceProvider.notifier).pushUsers();
    } catch (e) {
      debugPrint('Initial Cloud Sync failed: $e');
      // We continue anyway, hoping sync happens later or user retries
    }

    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    }
  }

  void _showJoinDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: const Text('Join Family', style: AppStyles.h2),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter the Invite Code from the Parent device to retrieve your profile.',
              style: AppStyles.body,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.black26,
                hintText: 'Enter 6-digit Code',
                hintStyle: TextStyle(color: Colors.white54),
                border: OutlineInputBorder(),
              ),
              style: const TextStyle(color: Colors.white),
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
              Navigator.pop(context); // Close input dialog
              final code = controller.text.trim().toUpperCase();
              if (code.length < 6) return;
              await _handleJoinFamily(context, ref, code);
            },
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleJoinFamily(
      BuildContext context, WidgetRef ref, String code) async {
    // Capture navigator early before async gap
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    // Show Loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      debugPrint('OnboardingScreen: Starting join family with code: $code');
      final syncService = ref.read(syncServiceProvider.notifier);

      // 1. Find Family ID
      final familyId = await syncService.findFamilyByCode(code);
      if (familyId == null) {
        navigator.pop(); // Hide loading
        scaffoldMessenger.showSnackBar(
            const SnackBar(content: Text('Invalid Invite Code.')));
        return;
      }

      // 2. Fetch ONLY child accounts (not parent)
      debugPrint('OnboardingScreen: Fetching child accounts...');
      final children = await syncService.fetchChildAccounts(familyId);

      // Hide loading dialog
      navigator.pop();

      if (children.isEmpty) {
        scaffoldMessenger.showSnackBar(const SnackBar(
            content: Text('No child accounts found in this family.')));
        return;
      }

      // 3. Show child selection dialog with PIN verification
      // Use navigator.context instead of the stale context
      debugPrint(
          'OnboardingScreen: Showing child selection dialog for ${children.length} children');
      await _showChildSelectionDialog(
          navigator.context, ref, children, syncService, navigator);
    } catch (e) {
      debugPrint('OnboardingScreen: Error: $e');
      try {
        navigator.pop();
      } catch (_) {}
      scaffoldMessenger.showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  Future<void> _showChildSelectionDialog(
    BuildContext context,
    WidgetRef ref,
    List<Map<String, dynamic>> children,
    SyncService syncService,
    NavigatorState navigator,
  ) async {
    debugPrint('_showChildSelectionDialog: children.length=${children.length}');
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: const Text('Who are you?', style: AppStyles.h2),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: children.length,
            itemBuilder: (context, index) {
              final child = children[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.amber.shade700,
                  child: Text(
                    (child['name'] as String? ?? '?')[0].toUpperCase(),
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(child['name'] ?? 'Unknown', style: AppStyles.body),
                subtitle: const Text('Tap to verify with PIN',
                    style: AppStyles.caption),
                onTap: () {
                  debugPrint('Child tapped: ${child['name']}');
                  _showPinVerificationDialog(
                    dialogContext,
                    ref,
                    child,
                    syncService,
                    navigator,
                  );
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  Future<void> _showPinVerificationDialog(
    BuildContext context,
    WidgetRef ref,
    Map<String, dynamic> childData,
    SyncService syncService,
    NavigatorState navigator,
  ) async {
    debugPrint('_showPinVerificationDialog: Opening for ${childData['name']}');
    final pinController = TextEditingController();
    final childName = childData['name'] ?? 'Child';
    final storedPin = childData['hashed_pin'] as String?;
    debugPrint('_showPinVerificationDialog: storedPin=$storedPin');

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (pinContext) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: Text('Enter PIN for $childName', style: AppStyles.h2),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Ask your parent for your special PIN to log in.',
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
                hintText: '••••',
                hintStyle: TextStyle(color: Colors.white38),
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
              final enteredPin = pinController.text.trim();
              debugPrint('PIN Verify: entered=$enteredPin, stored=$storedPin');

              // Verify PIN (simple comparison for now - should use hash in production)
              if (storedPin == null || storedPin.isEmpty) {
                // No PIN set - allow access (parent should set PINs)
                debugPrint('PIN Verify: No PIN set, allowing access');
                Navigator.pop(pinContext); // Close PIN dialog
                Navigator.pop(context); // Close selection dialog
                await _activateAndNavigate(syncService, childData, navigator);
              } else if (enteredPin == storedPin) {
                // PIN matches!
                debugPrint('PIN Verify: PIN matches! Navigating...');
                Navigator.pop(pinContext);
                Navigator.pop(context);
                await _activateAndNavigate(syncService, childData, navigator);
              } else {
                // Wrong PIN
                debugPrint('PIN Verify: Wrong PIN');
                ScaffoldMessenger.of(pinContext).showSnackBar(
                  const SnackBar(
                    content: Text('Wrong PIN. Ask your parent for help.'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: const Text('Verify'),
          ),
        ],
      ),
    );
  }

  Future<void> _activateAndNavigate(
    SyncService syncService,
    Map<String, dynamic> childData,
    NavigatorState navigator,
  ) async {
    debugPrint(
        '_activateAndNavigate: Starting activation for ${childData['name']}');
    final user = await syncService.activateChildAccount(childData);
    debugPrint(
        '_activateAndNavigate: activateChildAccount returned user=${user?.name}');
    if (user != null) {
      debugPrint('_activateAndNavigate: Navigating to MainScreen...');
      navigator.pushReplacement(
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    } else {
      debugPrint('_activateAndNavigate: User is null, navigation skipped!');
    }
  }
}

class _RoleButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _RoleButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppStyles.h2.copyWith(color: color)),
                Text(subtitle, style: AppStyles.caption),
              ],
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: color),
          ],
        ),
      ),
    );
  }
}
