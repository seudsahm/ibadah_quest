import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/social/logic/duel_service.dart';
import 'package:isar/isar.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';

class CreateDuelScreen extends ConsumerStatefulWidget {
  const CreateDuelScreen({super.key});

  @override
  ConsumerState<CreateDuelScreen> createState() => _CreateDuelScreenState();
}

class _CreateDuelScreenState extends ConsumerState<CreateDuelScreen> {
  final _titleController = TextEditingController();
  final _coinsController = TextEditingController(text: '10');
  String? _selectedOpponentId;

  @override
  Widget build(BuildContext context) {
    // We need the list of siblings. SyncService fetchChildAccounts returns list of maps?
    // Or we can query LocalDB for users in same family.
    // Let's rely on syncService.fetchChildAccounts for now or FamilyService if accessible.
    // Actually, getting all users from LocalDB is safer offline.

    final currentUser = ref.watch(familyServiceProvider).value;

    return Scaffold(
      backgroundColor: Colors.indigo.shade900,
      appBar: AppBar(
        title: const Text('New Duel', style: AppStyles.h2),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.p16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Challenge a sibling!',
              style: AppStyles.h3,
            ),
            const SizedBox(height: 16),
            FutureBuilder<List<Map<String, dynamic>>>(
              future: _fetchSiblings(ref, currentUser?.familyId),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const LinearProgressIndicator();
                }
                final siblings = snapshot.data!;
                if (siblings.isEmpty) {
                  return const Text('No siblings found.');
                }

                return DropdownButtonFormField<String>(
                  value: _selectedOpponentId,
                  dropdownColor: Colors.indigo.shade800,
                  style: AppStyles.body,
                  decoration: const InputDecoration(
                    labelText: 'Opponent',
                    labelStyle: TextStyle(color: Colors.white70),
                    border: OutlineInputBorder(),
                  ),
                  items: siblings.map((s) {
                    return DropdownMenuItem(
                      value: s['id'].toString(), // Local ID or Cloud ID?
                      // We need to match what we store. DuelEntity stores 'opponentId'.
                      // If we are offline, we prioritize Local ID? Not unique across devices?
                      // SyncService uses 'local_id' but usually we need 'device_guid' too.
                      // For now, let's assume 'name' is unique enough for display, but we need ID.
                      // Let's use name for now if ID is tricky, or just Local ID string.
                      child: Text(s['name'],
                          style: const TextStyle(color: Colors.white)),
                    );
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      _selectedOpponentId = val;
                    });
                  },
                );
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Challenge (e.g. Read Surah Mulk)',
                labelStyle: TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _coinsController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Reward (Coins)',
                labelStyle: TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: _submit,
              child: const Text('Send Challenge',
                  style: TextStyle(color: Colors.black, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Future<List<Map<String, dynamic>>> _fetchSiblings(
      WidgetRef ref, String? familyId) async {
    if (familyId == null) return [];

    final List<Map<String, dynamic>> combined = [];

    // 1. Fetch Local Siblings (Immediate feedback)
    try {
      final db = await ref.read(localDbProvider.future);
      final currentUser = ref.read(familyServiceProvider).value;
      final localUsers = await db.userEntitys
          .filter()
          .familyIdEqualTo(familyId)
          .roleEqualTo(UserRole.member)
          .findAll();

      for (final u in localUsers) {
        if (u.id != currentUser?.id) {
          combined.add({
            'id': u.id, // Local ID
            'name': u.name,
          });
        }
      }
    } catch (e) {
      debugPrint('CreateDuelScreen: Local fetch error: $e');
    }

    // 2. Fetch Cloud Siblings (Ensures we see others not on this device)
    try {
      final cloudUsers = await ref
          .read(syncServiceProvider.notifier)
          .fetchChildAccounts(familyId);

      for (final cu in cloudUsers) {
        // Simple deduplication by name for MVP
        if (!combined.any((l) => l['name'] == cu['name'])) {
          combined.add(cu);
        }
      }
    } catch (e) {
      debugPrint('CreateDuelScreen: Cloud fetch error: $e');
    }

    return combined;
  }

  void _submit() async {
    final title = _titleController.text.trim();
    final coins = int.tryParse(_coinsController.text.trim()) ?? 0;

    if (title.isNotEmpty && _selectedOpponentId != null && coins > 0) {
      await ref.read(duelServiceProvider.notifier).createDuel(
            title: title,
            opponentId: _selectedOpponentId!,
            rewardCoins: coins,
          );
      if (mounted) Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
    }
  }
}
