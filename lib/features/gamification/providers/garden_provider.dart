import 'package:ibadah_quest/features/gamification/logic/garden_manager.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'garden_provider.g.dart';

@riverpod
List<GardenItem> gardenItems(GardenItemsRef ref) {
  final userAsync = ref.watch(userStreamProvider);

  return userAsync.when(
    data: (user) {
      if (user == null) return [];
      // Use XP as proxy for "Deeds" for now
      // 10 XP = 1 Tree, Remainder = Flowers
      return GardenManager().getItemsForDeeds(user.xp);
    },
    loading: () => [],
    error: (_, __) => [],
  );
}
