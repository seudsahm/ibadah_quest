import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/hajj/logic/hajj_service.dart';

class ArafahModeCard extends ConsumerStatefulWidget {
  const ArafahModeCard({super.key});

  @override
  ConsumerState<ArafahModeCard> createState() => _ArafahModeCardState();
}

class _ArafahModeCardState extends ConsumerState<ArafahModeCard> {
  int _currentDuaIndex = 0;
  Timer? _duaRotationTimer;

  @override
  void initState() {
    super.initState();
    // Rotate du'a every 2 minutes
    _duaRotationTimer = Timer.periodic(const Duration(minutes: 2), (_) {
      if (mounted) {
        setState(() => _currentDuaIndex++);
      }
    });
  }

  @override
  void dispose() {
    _duaRotationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dataAsync = ref.watch(hajjServiceProvider);

    return dataAsync.when(
      data: (data) {
        if (!data.isArafahDay) {
          return const SizedBox.shrink();
        }

        final currentDua =
            ref.read(hajjServiceProvider.notifier).getNextDua(_currentDuaIndex);

        return GlassCard(
          padding: EdgeInsets.zero,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.amber.withOpacity(0.3),
                  Colors.orange.withOpacity(0.2),
                  Colors.deepOrange.withOpacity(0.1),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.wb_sunny,
                            color: Colors.amber, size: 28),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("يوم عرفة",
                                style: TextStyle(
                                  fontFamily: 'Amiri',
                                  fontSize: 20,
                                  color: Colors.white,
                                )),
                            Text("The Day of Arafah", style: AppStyles.h3),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.greenAccent.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.greenAccent),
                        ),
                        child: const Text(
                          "3x XP",
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Fasting Reminder
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.restaurant_menu,
                            color: Colors.orangeAccent, size: 20),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Fasting Today?", style: AppStyles.body),
                              Text(
                                "Fasting on Arafah expiates sins of the past and coming year",
                                style: AppStyles.caption,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Du'a Section
                  if (currentDua != null) ...[
                    const Row(
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.amber, size: 16),
                        SizedBox(width: 6),
                        Text("Du'ā of the Day", style: AppStyles.h3),
                      ],
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => _showDuaDialog(context, currentDua),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border:
                              Border.all(color: Colors.amber.withOpacity(0.3)),
                        ),
                        child: Column(
                          children: [
                            Text(
                              currentDua.arabic,
                              style: const TextStyle(
                                fontFamily: 'Amiri',
                                fontSize: 18,
                                color: Colors.white,
                                height: 1.6,
                              ),
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Recite ${currentDua.times}x",
                                  style: AppStyles.caption
                                      .copyWith(color: Colors.amber),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.touch_app,
                                    color: Colors.amber, size: 14),
                                const Text(" Tap for full du'ā",
                                    style: AppStyles.caption),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],

                  // View All Du'as Button
                  OutlinedButton.icon(
                    onPressed: () =>
                        _showAllDuasDialog(context, data.arafahDuas),
                    icon: const Icon(Icons.menu_book, size: 16),
                    label: const Text("View All Arafah Du'ās"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.amber,
                      side: const BorderSide(color: Colors.amber),
                      minimumSize: const Size(double.infinity, 40),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  void _showDuaDialog(BuildContext context, ArafahDua dua) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E2C),
        title: const Text("Arafah Du'ā", style: AppStyles.h2),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  dua.arabic,
                  style: const TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 22,
                    color: Colors.white,
                    height: 1.8,
                  ),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                dua.transliteration,
                style: AppStyles.body.copyWith(fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                dua.translation,
                style: AppStyles.caption.copyWith(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  "Recite ${dua.times}x",
                  style: AppStyles.caption.copyWith(color: Colors.amber),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                dua.source,
                style: AppStyles.caption.copyWith(color: Colors.white54),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => _currentDuaIndex++);
            },
            child: const Text("Next Du'ā"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  void _showAllDuasDialog(BuildContext context, List<ArafahDua> duas) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E2C),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        builder: (context, scrollController) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text("Du'ās of Arafah", style: AppStyles.h2),
                  const SizedBox(height: 4),
                  const Text(
                    "The Prophet ﷺ said: 'The best du'ā is the du'ā on the Day of Arafah'",
                    style: AppStyles.caption,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: duas.length,
                itemBuilder: (context, index) {
                  final dua = duas[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        _showDuaDialog(context, dua);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: dua.priority == 1
                                ? Colors.amber.withOpacity(0.5)
                                : Colors.transparent,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: Colors.amber.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      "${dua.priority}",
                                      style: const TextStyle(
                                        color: Colors.amber,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    dua.translation,
                                    style: AppStyles.caption,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Text(
                                  "${dua.times}x",
                                  style: AppStyles.caption
                                      .copyWith(color: Colors.amber),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
