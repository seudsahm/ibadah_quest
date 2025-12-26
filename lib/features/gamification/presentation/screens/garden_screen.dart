import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/features/garden/presentation/widgets/jannah_garden_widget.dart';

class GardenScreen extends ConsumerWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.p16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Jannah Garden', style: AppStyles.h1),
              const SizedBox(height: AppDimens.p8),
              const Text('Visualizing your spiritual growth',
                  style: AppStyles.caption),
              const SizedBox(height: AppDimens.p16),
              // Animated Jannah Garden (F29)
              const Expanded(
                child: JannahGardenWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
