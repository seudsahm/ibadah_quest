import 'package:flutter_test/flutter_test.dart';

// TODO: Implement in features/gamification/logic/garden_manager.dart
enum GardenItemType { tree, flower, river }

class GardenItem {
  final GardenItemType type;
  final String assetPath;
  GardenItem(this.type, this.assetPath);
}

class GardenManager {
  List<GardenItem> getItemsForDeeds(int totalDeeds) {
    List<GardenItem> items = [];

    // Logic: 1 Tree for every 10 deeds
    int trees = totalDeeds ~/ 10;
    for (int i = 0; i < trees; i++) {
      items.add(GardenItem(GardenItemType.tree, 'assets/rive/tree_1.riv'));
    }

    // Logic: 1 Flower for remainder
    int flowers = totalDeeds % 10;
    for (int i = 0; i < flowers; i++) {
      items.add(GardenItem(GardenItemType.flower, 'assets/rive/flower_1.riv'));
    }

    return items;
  }
}

void main() {
  group('Jannah Garden Logic', () {
    test('Converts deeds to visual items correctly', () {
      final manager = GardenManager();

      // Case: 25 Deeds -> 2 Trees, 5 Flowers
      final items = manager.getItemsForDeeds(25);

      final trees = items.where((i) => i.type == GardenItemType.tree).length;
      final flowers = items
          .where((i) => i.type == GardenItemType.flower)
          .length;

      expect(trees, 2);
      expect(flowers, 5);
      expect(items.length, 7);
    });
  });
}
