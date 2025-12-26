import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/features/avatar/logic/avatar_service.dart';

class AvatarCustomizationScreen extends ConsumerWidget {
  const AvatarCustomizationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(avatarServiceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Avatar Shop", style: AppStyles.h2),
        centerTitle: true,
      ),
      body: stateAsync.when(
        data: (state) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar Preview
              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.purple.shade400, Colors.blue.shade400],
                    ),
                    border: Border.all(
                      color: state.currentConfig.borderId != null
                          ? _parseColor(state
                                  .getItemById(state.currentConfig.borderId!)
                                  ?.color ??
                              '#FFD700')
                          : Colors.white24,
                      width: 4,
                    ),
                  ),
                  child:
                      const Icon(Icons.person, size: 60, color: Colors.white),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.monetization_on,
                          color: Colors.amber, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        "${state.barakahCoins} Barakah Coins",
                        style: const TextStyle(
                            color: Colors.amber, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Categories
              _buildCategorySection(context, ref, state, "Borders", "border"),
              _buildCategorySection(
                  context, ref, state, "Backgrounds", "background"),
              _buildCategorySection(context, ref, state, "Hats", "hat"),
              _buildCategorySection(context, ref, state, "Titles", "title"),
              _buildCategorySection(context, ref, state, "Effects", "effect"),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Error: $err")),
      ),
    );
  }

  Widget _buildCategorySection(
    BuildContext context,
    WidgetRef ref,
    AvatarState state,
    String title,
    String category,
  ) {
    final items = state.getItemsByCategory(category);
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppStyles.h3),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              final isOwned = state.isOwned(item.id);
              final isEquipped = _isEquipped(state, item);
              final color = _parseColor(item.color);

              return GestureDetector(
                onTap: () => _handleItemTap(context, ref, state, item),
                child: Container(
                  width: 80,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: isEquipped ? color.withOpacity(0.3) : Colors.white10,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isEquipped
                          ? color
                          : (isOwned ? Colors.white24 : Colors.white10),
                      width: isEquipped ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(_getIcon(item.icon), color: color, size: 32),
                      const SizedBox(height: 4),
                      Text(
                        item.name,
                        style: AppStyles.caption.copyWith(fontSize: 10),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (!isOwned && item.cost > 0)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.monetization_on,
                                size: 12, color: Colors.amber),
                            Text("${item.cost}",
                                style: const TextStyle(
                                    color: Colors.amber, fontSize: 10)),
                          ],
                        )
                      else if (isOwned && !isEquipped)
                        const Text("Owned",
                            style: TextStyle(
                                color: Colors.greenAccent, fontSize: 9)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  void _handleItemTap(
      BuildContext context, WidgetRef ref, AvatarState state, AvatarItem item) {
    if (state.isOwned(item.id)) {
      // Equip
      ref.read(avatarServiceProvider.notifier).equipItem(item.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${item.name} equipped!")),
      );
    } else if (item.cost > 0 && state.barakahCoins >= item.cost) {
      // Purchase dialog
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: const Color(0xFF1E1E2C),
          title: Text("Purchase ${item.name}?", style: AppStyles.h2),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_getIcon(item.icon),
                  color: _parseColor(item.color), size: 48),
              const SizedBox(height: 12),
              if (item.description != null)
                Text(item.description!, style: AppStyles.body),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.monetization_on, color: Colors.amber),
                  const SizedBox(width: 8),
                  Text("${item.cost} Barakah Coins",
                      style: const TextStyle(color: Colors.amber)),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                final success = await ref
                    .read(avatarServiceProvider.notifier)
                    .purchaseItem(item.id);
                Navigator.pop(context);
                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${item.name} purchased!")),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
              child:
                  const Text("Purchase", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      );
    } else if (item.cost > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Not enough Barakah Coins!")),
      );
    } else if (item.unlockCondition != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Unlock: ${item.unlockCondition}")),
      );
    }
  }

  bool _isEquipped(AvatarState state, AvatarItem item) {
    final config = state.currentConfig;
    switch (item.category) {
      case 'base':
        return config.baseId == item.id;
      case 'hat':
        return config.hatId == item.id;
      case 'border':
        return config.borderId == item.id;
      case 'background':
        return config.backgroundId == item.id;
      case 'title':
        return config.titleId == item.id;
      case 'effect':
        return config.effectId == item.id;
      default:
        return false;
    }
  }

  Color _parseColor(String colorStr) {
    return Color(int.parse(colorStr.replaceFirst('#', '0xFF')));
  }

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'person':
        return Icons.person;
      case 'accessibility_new':
        return Icons.accessibility_new;
      case 'filter_frames':
        return Icons.filter_frames;
      case 'mosque':
        return Icons.mosque;
      case 'nights_stay':
        return Icons.nights_stay;
      case 'menu_book':
        return Icons.menu_book;
      case 'psychology':
        return Icons.psychology;
      case 'shield':
        return Icons.shield;
      case 'auto_awesome':
        return Icons.auto_awesome;
      default:
        return Icons.star;
    }
  }
}
