import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/gamification/logic/garden_manager.dart';
import 'package:ibadah_quest/features/gamification/providers/garden_provider.dart';
import 'package:ibadah_quest/presentation/theme/app_dimens.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';

class GardenScreen extends ConsumerWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(gardenItemsProvider);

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
              const Text('Visualizing your good deeds',
                  style: AppStyles.caption),
              const SizedBox(height: AppDimens.p24),
              Expanded(
                child: items.isEmpty
                    ? const Center(
                        child: Text('Earn XP to plant your garden!',
                            style: AppStyles.body))
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return _buildGardenItem(item);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGardenItem(GardenItem item) {
    IconData icon;
    Color color;

    switch (item.type) {
      case GardenItemType.tree:
        icon = Icons.park; // Tree icon
        color = Colors.greenAccent;
        break;
      case GardenItemType.flower:
        icon = Icons.local_florist; // Flower icon
        color = Colors.pinkAccent;
        break;
      case GardenItemType.river:
        icon = Icons.waves;
        color = Colors.blueAccent;
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Icon(icon, color: color, size: 32),
    );
  }
}
