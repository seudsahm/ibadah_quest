import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/dhikr/logic/tasbeeh_controller.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

class TasbeehScreen extends ConsumerWidget {
  const TasbeehScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tasbeehControllerProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Digital Tasbeeh', style: AppStyles.h2),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.list, color: Colors.white),
            onSelected: (title) =>
                ref.read(tasbeehControllerProvider.notifier).switchDhikr(title),
            itemBuilder: (context) => [
              'SubhanAllah',
              'Alhamdulillah',
              'AllahuAkbar',
              'La ilaha illallah',
            ].map((s) => PopupMenuItem(value: s, child: Text(s))).toList(),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () =>
                ref.read(tasbeehControllerProvider.notifier).reset(),
          ),
        ],
      ),
      body: state.when(
        data: (dhikr) {
          if (dhikr == null) return const Center(child: Text('Loading...'));

          final progress = dhikr.currentCount / dhikr.targetCount;

          return GestureDetector(
            onTap: () =>
                ref.read(tasbeehControllerProvider.notifier).increment(),
            behavior: HitTestBehavior.opaque,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(dhikr.title, style: AppStyles.h1),
                  const SizedBox(height: AppDimens.p32),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 250,
                        height: 250,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 12,
                          backgroundColor: Colors.white10,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.greenAccent),
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '${dhikr.currentCount}',
                            style: AppStyles.h1.copyWith(fontSize: 80),
                          ),
                          Text(
                            '/ ${dhikr.targetCount}',
                            style: AppStyles.caption,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimens.p64),
                  const GlassCard(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Text(
                      'Tap anywhere to count',
                      style: AppStyles.body,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
