import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/social/data/models/duel_entity.dart';
import 'package:ibadah_quest/features/social/logic/duel_service.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/features/social/presentation/screens/create_duel_screen.dart';

class DuelHubScreen extends ConsumerWidget {
  const DuelHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Halal Duels', style: AppStyles.h2),
          backgroundColor: Colors.transparent,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Active'),
              Tab(text: 'Pending'),
              Tab(text: 'History'),
            ],
            indicatorColor: Colors.amber,
            labelColor: Colors.amber,
            unselectedLabelColor: Colors.white60,
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.amber,
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const CreateDuelScreen()));
          },
          child: const Icon(Icons.add, color: Colors.black),
        ),
        body: const TabBarView(
          children: [
            _DuelList(status: DuelStatus.active),
            _DuelList(status: DuelStatus.pending),
            _DuelList(status: DuelStatus.completed), // Also rejected/cancelled
          ],
        ),
      ),
    );
  }
}

class _DuelList extends ConsumerWidget {
  final DuelStatus status;

  const _DuelList({required this.status});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final duelsAsync = ref.watch(duelServiceProvider);

    return duelsAsync.when(
      data: (allDuels) {
        final filtered = allDuels.where((d) {
          if (status == DuelStatus.completed) {
            return d.status == DuelStatus.completed ||
                d.status == DuelStatus.rejected;
          }
          return d.status == status;
        }).toList();

        if (filtered.isEmpty) {
          return Center(
            child: Text(
              status == DuelStatus.active
                  ? 'No active duels'
                  : status == DuelStatus.pending
                      ? 'No pending requests'
                      : 'No history',
              style: AppStyles.body,
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(AppDimens.p16),
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            final duel = filtered[index];
            return Card(
              color: Colors.white.withOpacity(0.05),
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text(duel.title, style: AppStyles.body),
                subtitle:
                    Text('${duel.rewardCoins} Coins', style: AppStyles.caption),
                trailing: _buildAction(ref, duel, context),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }

  Widget? _buildAction(WidgetRef ref, DuelEntity duel, BuildContext context) {
    if (duel.status == DuelStatus.pending) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.check, color: Colors.green),
            onPressed: () =>
                ref.read(duelServiceProvider.notifier).acceptDuel(duel.id),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.red),
            onPressed: () =>
                ref.read(duelServiceProvider.notifier).rejectDuel(duel.id),
          ),
        ],
      );
    }
    if (duel.status == DuelStatus.active) {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
        onPressed: () =>
            ref.read(duelServiceProvider.notifier).claimVictory(duel.id),
        child: const Text('I Won!', style: TextStyle(color: Colors.black)),
      );
    }
    return null;
  }
}
