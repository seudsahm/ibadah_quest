import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/gamification/providers/log_provider.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:intl/intl.dart';

class QuestLogScreen extends ConsumerWidget {
  const QuestLogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(recentLogsStreamProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.p16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Quest Log', style: AppStyles.h1),
              const SizedBox(height: AppDimens.p8),
              const Text('Your journey so far...', style: AppStyles.caption),
              const SizedBox(height: AppDimens.p24),
              Expanded(
                child: logsAsync.when(
                  data: (logs) {
                    if (logs.isEmpty) {
                      return const Center(
                          child: Text('No logs yet. Start an adventure!',
                              style: AppStyles.body));
                    }
                    return ListView.separated(
                      itemCount: logs.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: AppDimens.p12),
                      itemBuilder: (context, index) {
                        final log = logs[index];
                        return GlassCard(
                          padding: const EdgeInsets.all(AppDimens.p12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(_formatDate(log.timestamp),
                                      style: AppStyles.caption),
                                  const SizedBox(height: 4),
                                  Text('Completed Quest (ID: ${log.questId})',
                                      style:
                                          AppStyles.h2.copyWith(fontSize: 16)),
                                  // TODO: Join with QuestEntity name in DB logic later
                                ],
                              ),
                              Text('+${log.earnedXp} XP',
                                  style: AppStyles.h2
                                      .copyWith(color: Colors.amber)),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, stack) =>
                      Text('Error: $err', style: AppStyles.body),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('MMM d, h:mm a').format(date);
  }
}
