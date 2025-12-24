import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

class ProfileSwitcherScreen extends ConsumerStatefulWidget {
  const ProfileSwitcherScreen({super.key});

  @override
  ConsumerState<ProfileSwitcherScreen> createState() =>
      _ProfileSwitcherScreenState();
}

class _ProfileSwitcherScreenState extends ConsumerState<ProfileSwitcherScreen> {
  final TextEditingController _pinController = TextEditingController();

  Future<void> _handleProfileSwitch(UserEntity user) async {
    if (user.role == UserRole.admin && user.hashedPin != null) {
      final pin = await _showPinDialog();
      if (pin != null) {
        try {
          await ref
              .read(familyServiceProvider.notifier)
              .switchProfile(user.id, pin: pin);
          if (mounted) Navigator.pop(context);
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(e.toString())),
            );
          }
        }
      }
    } else {
      await ref.read(familyServiceProvider.notifier).switchProfile(user.id);
      if (mounted) Navigator.pop(context);
    }
  }

  Future<String?> _showPinDialog() async {
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text('Admin PIN Required', style: AppStyles.h2),
        content: TextField(
          controller: _pinController,
          obscureText: true,
          keyboardType: TextInputType.number,
          maxLength: 4,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Enter 4-digit PIN',
            hintStyle: TextStyle(color: Colors.white54),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, _pinController.text),
            child: const Text('Verify'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: AppDimens.p32),
              const Text('Who is Questing?', style: AppStyles.h1),
              const SizedBox(height: AppDimens.p32),
              Expanded(
                child: FutureBuilder<List<UserEntity>>(
                  future:
                      ref.read(familyServiceProvider.notifier).getAllProfiles(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData)
                      return const Center(child: CircularProgressIndicator());

                    return GridView.builder(
                      padding: const EdgeInsets.all(AppDimens.p24),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 24,
                        mainAxisSpacing: 24,
                        childAspectRatio: 0.85,
                      ),
                      itemCount: snapshot.data!.length +
                          (ref.watch(familyServiceProvider).value?.role ==
                                  UserRole.admin
                              ? 1
                              : 0),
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
      ),
    );
  }

  Widget _buildProfileCard(UserEntity user) {
    return GestureDetector(
      onTap: () => _handleProfileSwitch(user),
      child: GlassCard(
        padding: const EdgeInsets.all(AppDimens.p16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.amber.withOpacity(0.2),
              child: const Icon(Icons.person, size: 40, color: Colors.amber),
            ),
            const SizedBox(height: AppDimens.p12),
            Text(user.name, style: AppStyles.h2),
            if (user.role == UserRole.admin)
              const Icon(Icons.security, size: 16, color: Colors.white54),
          ],
        ),
      ),
    );
  }

  Widget _buildAddProfileButton() {
    return GestureDetector(
      onTap: () => _showAddProfileDialog(),
      child: GlassCard(
        padding: const EdgeInsets.all(AppDimens.p16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add, size: 40, color: Colors.white54),
            const SizedBox(height: AppDimens.p12),
            Text('Add Child',
                style: AppStyles.caption.copyWith(color: Colors.white54)),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddProfileDialog() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text('New Profile', style: AppStyles.h2),
        content: TextField(
          controller: controller,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Enter Name',
            hintStyle: TextStyle(color: Colors.white54),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: const Text('Create')),
        ],
      ),
    );

    if (name != null && name.isNotEmpty) {
      await ref.read(familyServiceProvider.notifier).createChildProfile(name);
      setState(() {});
    }
  }
}
