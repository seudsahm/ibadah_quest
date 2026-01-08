import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/presentation/navigation/main_navigation_shell.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:uuid/uuid.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Slate 50
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              // Branding
              Center(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: NoorPalette.emeraldInk.withOpacity(0.1),
                            blurRadius: 20,
                            spreadRadius: 5)
                      ]),
                  child: Icon(Icons.mosque,
                      size: 80, color: NoorPalette.emeraldInk),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Ibadah Quest',
                style: GoogleFonts.amiri(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: NoorPalette.emeraldInk),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Begin your journey towards Jannah.',
                style: GoogleFonts.outfit(
                    fontSize: 16, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const Spacer(),

              // Parent Option
              _RoleCard(
                icon: Icons.shield_outlined,
                title: 'Guardian (Parent)',
                subtitle: 'Create a new family & manage children',
                color: NoorPalette.divineGold,
                onTap: () => _createFamily(context, ref),
              ),
              const SizedBox(height: 16),

              // Child Option
              _RoleCard(
                icon: Icons.child_care,
                title: 'Seeker (Child)',
                subtitle: 'Join an existing family with a code',
                color: const Color(0xFF0EA5E9), // Sky Blue
                onTap: () => _showJoinDialog(context, ref),
              ),

              const Spacer(),
              Text("Bismillah",
                  style: GoogleFonts.amiri(color: Colors.grey.shade400),
                  textAlign: TextAlign.center),
              const SizedBox(height: 20),
            ],
          ),
        ),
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

    try {
      await ref.read(syncServiceProvider.notifier).pushUsers();
    } catch (e) {
      debugPrint('Initial Cloud Sync failed: $e');
    }

    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainNavigationShell()),
      );
    }
  }

  void _showJoinDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Join Family',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: NoorPalette.emeraldInk)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter the Invite Code from the Parent device.',
              style: GoogleFonts.outfit(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              style: GoogleFonts.outfit(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade50,
                hintText: 'CODE',
                hintStyle: GoogleFonts.outfit(color: Colors.grey.shade400),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                Text('Cancel', style: GoogleFonts.outfit(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: NoorPalette.emeraldInk,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10))),
            onPressed: () async {
              Navigator.pop(context); // Close input dialog
              final code = controller.text.trim().toUpperCase();
              if (code.length < 6) return;
              await _handleJoinFamily(context, ref, code);
            },
            child: Text('Join', style: GoogleFonts.outfit(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _handleJoinFamily(
      BuildContext context, WidgetRef ref, String code) async {
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
          child: CircularProgressIndicator(color: NoorPalette.emeraldInk)),
    );

    try {
      final syncService = ref.read(syncServiceProvider.notifier);
      final familyId = await syncService.findFamilyByCode(code);

      if (familyId == null) {
        navigator.pop(); // Hide loading
        scaffoldMessenger.showSnackBar(SnackBar(
            content:
                Text('Invalid Invite Code.', style: GoogleFonts.outfit())));
        return;
      }

      final children = await syncService.fetchChildAccounts(familyId);
      navigator.pop(); // Hide loading

      if (children.isEmpty) {
        scaffoldMessenger.showSnackBar(SnackBar(
            content: Text('No child accounts found in this family.',
                style: GoogleFonts.outfit())));
        return;
      }

      await _showChildSelectionDialog(
          navigator.context, ref, children, syncService, navigator);
    } catch (e) {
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
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Who are you?',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: NoorPalette.emeraldInk)),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: children.length,
            separatorBuilder: (ctx, i) => const Divider(),
            itemBuilder: (context, index) {
              final child = children[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.shade50,
                  child: Text(
                    (child['name'] as String? ?? '?')[0].toUpperCase(),
                    style: GoogleFonts.amiri(
                        color: Colors.blue.shade800,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(child['name'] ?? 'Unknown',
                    style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                subtitle: Text('Tap to verify',
                    style:
                        GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                onTap: () {
                  _showPinVerificationDialog(
                      dialogContext, ref, child, syncService, navigator);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child:
                Text('Cancel', style: GoogleFonts.outfit(color: Colors.grey)),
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
    final pinController = TextEditingController();
    final childName = childData['name'] ?? 'Child';
    final storedPin = childData['hashed_pin'] as String?;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (pinContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Enter PIN for $childName',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Ask your parent for your special PIN.',
                style: GoogleFonts.outfit(color: Colors.grey),
                textAlign: TextAlign.center),
            const SizedBox(height: 16),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                  fontSize: 24, letterSpacing: 8, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                hintText: '••••',
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.grey.shade50,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
                counterText: '',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(pinContext),
            child:
                Text('Cancel', style: GoogleFonts.outfit(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: NoorPalette.emeraldInk),
            onPressed: () async {
              final enteredPin = pinController.text.trim();
              if (storedPin == null ||
                  storedPin.isEmpty ||
                  enteredPin == storedPin) {
                Navigator.pop(pinContext);
                Navigator.pop(context);
                await _activateAndNavigate(syncService, childData, navigator);
              } else {
                ScaffoldMessenger.of(pinContext).showSnackBar(const SnackBar(
                    content: Text('Wrong PIN. Ask your parent for help.'),
                    backgroundColor: Colors.red));
              }
            },
            child:
                Text('Verify', style: GoogleFonts.outfit(color: Colors.white)),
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
    final user = await syncService.activateChildAccount(childData);
    if (user != null) {
      navigator.pushReplacement(
          MaterialPageRoute(builder: (_) => const MainNavigationShell()));
    }
  }
}

class _RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 5))
            ],
            border: Border.all(color: color.withOpacity(0.3), width: 1.5)),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B))),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: GoogleFonts.outfit(
                          fontSize: 12, color: Colors.grey.shade500)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
