import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';

part 'avatar_service.g.dart';

class AvatarItem {
  final String id;
  final String category;
  final String name;
  final String icon;
  final String color;
  final int cost;
  final bool unlockedByDefault;
  final String? description;
  final String? unlockCondition;

  AvatarItem({
    required this.id,
    required this.category,
    required this.name,
    required this.icon,
    required this.color,
    required this.cost,
    this.unlockedByDefault = false,
    this.description,
    this.unlockCondition,
  });

  factory AvatarItem.fromJson(Map<String, dynamic> json) {
    return AvatarItem(
      id: json['id'] as String,
      category: json['category'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
      cost: json['cost'] as int,
      unlockedByDefault: json['unlocked_by_default'] as bool? ?? false,
      description: json['description'] as String?,
      unlockCondition: json['unlock_condition'] as String?,
    );
  }
}

class AvatarConfig {
  final String? baseId;
  final String? hatId;
  final String? borderId;
  final String? backgroundId;
  final String? titleId;
  final String? effectId;

  AvatarConfig({
    this.baseId,
    this.hatId,
    this.borderId,
    this.backgroundId,
    this.titleId,
    this.effectId,
  });

  Map<String, String?> toMap() => {
        'base': baseId,
        'hat': hatId,
        'border': borderId,
        'background': backgroundId,
        'title': titleId,
        'effect': effectId,
      };

  factory AvatarConfig.fromMap(Map<String, dynamic> map) {
    return AvatarConfig(
      baseId: map['base'] as String?,
      hatId: map['hat'] as String?,
      borderId: map['border'] as String?,
      backgroundId: map['background'] as String?,
      titleId: map['title'] as String?,
      effectId: map['effect'] as String?,
    );
  }

  AvatarConfig copyWith({
    String? baseId,
    String? hatId,
    String? borderId,
    String? backgroundId,
    String? titleId,
    String? effectId,
  }) {
    return AvatarConfig(
      baseId: baseId ?? this.baseId,
      hatId: hatId ?? this.hatId,
      borderId: borderId ?? this.borderId,
      backgroundId: backgroundId ?? this.backgroundId,
      titleId: titleId ?? this.titleId,
      effectId: effectId ?? this.effectId,
    );
  }
}

class AvatarState {
  final List<AvatarItem> allItems;
  final Set<String> ownedItemIds;
  final AvatarConfig currentConfig;
  final int barakahCoins;

  AvatarState({
    required this.allItems,
    required this.ownedItemIds,
    required this.currentConfig,
    required this.barakahCoins,
  });

  List<AvatarItem> getItemsByCategory(String category) =>
      allItems.where((item) => item.category == category).toList();

  bool isOwned(String itemId) => ownedItemIds.contains(itemId);

  AvatarItem? getItemById(String id) =>
      allItems.where((item) => item.id == id).firstOrNull;
}

@riverpod
class AvatarService extends _$AvatarService {
  static const String _ownedKey = 'owned_avatar_items';
  static const String _configKey = 'avatar_config';

  @override
  FutureOr<AvatarState> build() async {
    final items = await _loadItems();
    final ownedIds = await _getOwnedIds();
    final config = await _getConfig();

    // Get user's barakah coins
    final user = ref.watch(userStreamProvider).valueOrNull;
    final coins = user?.gold ?? 0;

    // Add default unlocked items to owned
    for (final item in items.where((i) => i.unlockedByDefault)) {
      ownedIds.add(item.id);
    }

    return AvatarState(
      allItems: items,
      ownedItemIds: ownedIds,
      currentConfig: config,
      barakahCoins: coins,
    );
  }

  Future<List<AvatarItem>> _loadItems() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/avatar_items.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => AvatarItem.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<Set<String>> _getOwnedIds() async {
    final prefs = await SharedPreferences.getInstance();
    final owned = prefs.getStringList(_ownedKey) ?? [];
    return owned.toSet();
  }

  Future<AvatarConfig> _getConfig() async {
    final prefs = await SharedPreferences.getInstance();
    final configJson = prefs.getString(_configKey);
    if (configJson == null) {
      return AvatarConfig(baseId: 'avatar_base_male');
    }
    return AvatarConfig.fromMap(json.decode(configJson));
  }

  Future<bool> purchaseItem(String itemId) async {
    final currentState = state.valueOrNull;
    if (currentState == null) return false;

    final item = currentState.getItemById(itemId);
    if (item == null) return false;
    if (currentState.isOwned(itemId)) return false;
    if (currentState.barakahCoins < item.cost) return false;

    // Deduct coins
    await ref.read(userStreamProvider.notifier).spendGold(item.cost);

    // Add to owned
    final prefs = await SharedPreferences.getInstance();
    final owned = prefs.getStringList(_ownedKey) ?? [];
    owned.add(itemId);
    await prefs.setStringList(_ownedKey, owned);

    ref.invalidateSelf();
    return true;
  }

  Future<void> equipItem(String itemId) async {
    final currentState = state.valueOrNull;
    if (currentState == null) return;
    if (!currentState.isOwned(itemId)) return;

    final item = currentState.getItemById(itemId);
    if (item == null) return;

    // Update config based on category
    AvatarConfig newConfig;
    switch (item.category) {
      case 'base':
        newConfig = currentState.currentConfig.copyWith(baseId: itemId);
        break;
      case 'hat':
        newConfig = currentState.currentConfig.copyWith(hatId: itemId);
        break;
      case 'border':
        newConfig = currentState.currentConfig.copyWith(borderId: itemId);
        break;
      case 'background':
        newConfig = currentState.currentConfig.copyWith(backgroundId: itemId);
        break;
      case 'title':
        newConfig = currentState.currentConfig.copyWith(titleId: itemId);
        break;
      case 'effect':
        newConfig = currentState.currentConfig.copyWith(effectId: itemId);
        break;
      default:
        return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_configKey, json.encode(newConfig.toMap()));

    ref.invalidateSelf();
  }

  Future<void> unequipCategory(String category) async {
    final currentState = state.valueOrNull;
    if (currentState == null) return;

    AvatarConfig newConfig;
    switch (category) {
      case 'hat':
        newConfig = AvatarConfig(
          baseId: currentState.currentConfig.baseId,
          borderId: currentState.currentConfig.borderId,
          backgroundId: currentState.currentConfig.backgroundId,
          titleId: currentState.currentConfig.titleId,
          effectId: currentState.currentConfig.effectId,
        );
        break;
      default:
        return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_configKey, json.encode(newConfig.toMap()));

    ref.invalidateSelf();
  }
}
