import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';

class ProfileSwitcherScreen extends ConsumerStatefulWidget {
  const ProfileSwitcherScreen({super.key});

  @override
  ConsumerState<ProfileSwitcherScreen> createState() =>
      _ProfileSwitcherScreenState();
}

class _ProfileSwitcherScreenState extends ConsumerState<ProfileSwitcherScreen> {
  final TextEditingController _pinController = TextEditingController();

  Future<void> _handleProfileSwitch(UserEntity user) async {
    // Check PIN for both Admin AND Members (if they have one)
    if ((user.role == UserRole.admin || user.role == UserRole.member) &&
        user.hashedPin != null) {
      final pin = await _showPinDialog(user.name);
      if (pin != null) {
        try {
          await ref
              .read(familyServiceProvider.notifier)
              .switchProfile(user.id, pin: pin);
          if (mounted) Navigator.pop(context);
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(e.toString())));
          }
        }
      }
    } else {
      await ref.read(familyServiceProvider.notifier).switchProfile(user.id);
      if (mounted) Navigator.pop(context);
    }
  }

  Future<String?> _showPinDialog(String name) async {
    _pinController.clear();
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Enter PIN for $name',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: TextField(
          controller: _pinController,
          obscureText: true,
          keyboardType: TextInputType.number,
          maxLength: 4,
          style: GoogleFonts.outfit(
              fontSize: 24, letterSpacing: 8, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            hintText: '••••',
            hintStyle: GoogleFonts.outfit(color: Colors.grey),
            filled: true,
            fillColor: Colors.grey.shade50,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none),
            counterText: '',
          ),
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
            onPressed: () => Navigator.pop(context, _pinController.text),
            child:
                Text('Verify', style: GoogleFonts.outfit(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // New: Show Family Invite Code
  void _showInviteCode(BuildContext context, String familyId) {
    // Code is first 6 chars of UUID (as per SyncService logic)
    final code = familyId.substring(0, 6).toUpperCase();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.phonelink_setup, color: NoorPalette.divineGold),
            const SizedBox(width: 8),
            Text("Connect Device",
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Enter this code on the Child's device:",
                style: GoogleFonts.outfit(color: Colors.grey.shade600)),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                  color: NoorPalette.emeraldInk.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: NoorPalette.emeraldInk.withOpacity(0.2))),
              child: SelectableText(
                code,
                style: GoogleFonts.outfit(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                    color: NoorPalette.emeraldInk),
              ),
            ),
            const SizedBox(height: 16),
            Text("Tap 'Seeker (Child)' on the new device.",
                style: GoogleFonts.outfit(
                    fontSize: 12, color: Colors.grey.shade400)),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child:
                  Text("Done", style: GoogleFonts.outfit(color: Colors.grey))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(familyServiceProvider).value;
    final isAdmin = currentUser?.role == UserRole.admin;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Slate 50
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  if (isAdmin && currentUser?.familyId != null)
                    TextButton.icon(
                      onPressed: () =>
                          _showInviteCode(context, currentUser!.familyId!),
                      icon: const Icon(Icons.qr_code,
                          size: 20, color: NoorPalette.divineGold),
                      label: Text("Connect Device",
                          style: GoogleFonts.outfit(
                              color: NoorPalette.divineGold,
                              fontWeight: FontWeight.bold)),
                      style: TextButton.styleFrom(
                          backgroundColor:
                              NoorPalette.divineGold.withOpacity(0.1),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20))),
                    )
                ],
              ),
            ),

            const SizedBox(height: 10),
            Text('Who is Questing?',
                style: GoogleFonts.amiri(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: NoorPalette.emeraldInk)),
            Text('Select a profile to continue',
                style: GoogleFonts.outfit(color: Colors.grey)),
            const SizedBox(height: 32),

            Expanded(
              child: FutureBuilder<List<UserEntity>>(
                future:
                    ref.read(familyServiceProvider.notifier).getAllProfiles(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData)
                    return const Center(
                        child: CircularProgressIndicator(
                            color: NoorPalette.divineGold));

                  return GridView.builder(
                    padding: const EdgeInsets.all(24),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 24,
                      mainAxisSpacing: 24,
                      childAspectRatio: 0.85,
                    ),
                    // Only show "Add" button if Admin
                    itemCount: snapshot.data!.length + (isAdmin ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == snapshot.data!.length) {
                        return _buildAddProfileButton();
                      }
                      return _buildProfileCard(snapshot.data![index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard(UserEntity user) {
    final isActive = user.id == ref.read(familyServiceProvider).value?.id;

    return GestureDetector(
      onTap: () => _handleProfileSwitch(user),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 5))
            ],
            border: Border.all(
                color: isActive
                    ? NoorPalette.emeraldInk
                    : (user.role == UserRole.admin
                        ? NoorPalette.divineGold.withOpacity(0.3)
                        : Colors.transparent),
                width: isActive ? 2 : 1)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: user.role == UserRole.admin
                  ? NoorPalette.emeraldInk
                  : Colors.indigo.shade50,
              child: Text(user.name.substring(0, 1).toUpperCase(),
                  style: GoogleFonts.amiri(
                      fontSize: 32,
                      color: user.role == UserRole.admin
                          ? NoorPalette.divineGold
                          : Colors.indigo,
                      fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
            Text(user.name,
                style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B))),
            if (user.role == UserRole.admin)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child:
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Icon(Icons.shield,
                      size: 12, color: NoorPalette.divineGold),
                  const SizedBox(width: 4),
                  Text("Guardian",
                      style: GoogleFonts.outfit(
                          fontSize: 10, color: NoorPalette.divineGold))
                ]),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddProfileButton() {
    return GestureDetector(
      onTap: () => _showAddProfileDialog(),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: Colors.grey.withOpacity(0.3), style: BorderStyle.solid),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 40, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text('Add Child', style: GoogleFonts.outfit(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddProfileDialog() async {
    final nameController = TextEditingController();
    final pinController = TextEditingController();

    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('New Profile',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              autofocus: true,
              style: GoogleFonts.outfit(),
              decoration: InputDecoration(
                  labelText: 'Child Name',
                  labelStyle: GoogleFonts.outfit(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none)),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              maxLength: 4,
              obscureText: true,
              style: GoogleFonts.outfit(letterSpacing: 4),
              decoration: InputDecoration(
                labelText: 'Assign PIN (Optional)',
                labelStyle: GoogleFonts.outfit(color: Colors.grey),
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
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel',
                  style: GoogleFonts.outfit(color: Colors.grey))),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: NoorPalette.emeraldInk),
              onPressed: () => Navigator.pop(context,
                  {'name': nameController.text, 'pin': pinController.text}),
              child: Text('Create',
                  style: GoogleFonts.outfit(color: Colors.white))),
        ],
      ),
    );

    if (result != null && result['name']!.isNotEmpty) {
      final pin = result['pin']!.isEmpty ? null : result['pin'];
      await ref
          .read(familyServiceProvider.notifier)
          .createChildProfile(result['name']!, pin: pin);
      setState(() {});
    }
  }
}
