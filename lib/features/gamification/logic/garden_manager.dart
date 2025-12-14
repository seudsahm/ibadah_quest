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
