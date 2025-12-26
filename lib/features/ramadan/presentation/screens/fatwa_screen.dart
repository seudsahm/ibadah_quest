import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/ramadan/logic/fatwa_service.dart';

class FatwaScreen extends ConsumerWidget {
  const FatwaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataAsync = ref.watch(fatwaServiceProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Ramadan Fatwas", style: AppStyles.h2),
        centerTitle: true,
      ),
      body: dataAsync.when(
        data: (data) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Collection Progress
              GlassCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Collection Progress", style: AppStyles.h3),
                        Text(
                          "${data.collectedCount}/${data.totalCount}",
                          style:
                              AppStyles.caption.copyWith(color: Colors.amber),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: data.collectionProgress,
                        backgroundColor: Colors.white12,
                        color: Colors.amber,
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Read and collect fatwas to earn knowledge badges!",
                      style: AppStyles.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Categories
              ...data.categories.map((category) {
                final categoryFatwas = data.getByCategory(category);
                final categoryLabel = ref
                    .read(fatwaServiceProvider.notifier)
                    .getCategoryLabel(category);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Icon(_getCategoryIcon(category),
                              color: Colors.white54, size: 20),
                          const SizedBox(width: 8),
                          Text(categoryLabel, style: AppStyles.h3),
                          const Spacer(),
                          Text(
                            "${categoryFatwas.where((f) => f.collected).length}/${categoryFatwas.length}",
                            style: AppStyles.caption,
                          ),
                        ],
                      ),
                    ),
                    ...categoryFatwas.map((fatwa) => _buildFatwaCard(
                          context,
                          ref,
                          fatwa,
                        )),
                    const SizedBox(height: 16),
                  ],
                );
              }),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Text("Error: $err", style: AppStyles.caption),
        ),
      ),
    );
  }

  Widget _buildFatwaCard(
      BuildContext context, WidgetRef ref, RamadanFatwa fatwa) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: () => _showFatwaDetail(context, ref, fatwa),
        child: GlassCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: fatwa.collected
                      ? Colors.amber.withOpacity(0.2)
                      : Colors.white10,
                ),
                child: Icon(
                  fatwa.collected ? Icons.check : Icons.help_outline,
                  color: fatwa.collected ? Colors.amber : Colors.white54,
                  size: 16,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  fatwa.question,
                  style: AppStyles.body.copyWith(
                    color: fatwa.collected ? Colors.white : Colors.white70,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showFatwaDetail(
      BuildContext context, WidgetRef ref, RamadanFatwa fatwa) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E2C),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Question
              Text(fatwa.question, style: AppStyles.h2),
              const SizedBox(height: 16),

              // Answer
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(fatwa.answer, style: AppStyles.body),
              ),
              const SizedBox(height: 16),

              // Source
              Row(
                children: [
                  const Icon(Icons.menu_book, size: 14, color: Colors.amber),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      "Source: ${fatwa.source}",
                      style: AppStyles.caption.copyWith(color: Colors.amber),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Collect Button
              if (!fatwa.collected)
                ElevatedButton.icon(
                  onPressed: () {
                    ref
                        .read(fatwaServiceProvider.notifier)
                        .collectFatwa(fatwa.id);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Fatwa collected! +5 XP (Knowledge)"),
                      ),
                    );
                  },
                  icon: const Icon(Icons.bookmark_add, color: Colors.black),
                  label: const Text("Collect This Ruling",
                      style: TextStyle(color: Colors.black)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    minimumSize: const Size(double.infinity, 48),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.greenAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border:
                        Border.all(color: Colors.greenAccent.withOpacity(0.3)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle,
                          color: Colors.greenAccent, size: 18),
                      SizedBox(width: 8),
                      Text("Already Collected",
                          style: TextStyle(color: Colors.greenAccent)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'fasting_basics':
        return Icons.restaurant_menu;
      case 'prayer':
        return Icons.mosque;
      case 'medical':
        return Icons.medical_services;
      case 'exemptions':
        return Icons.accessibility_new;
      case 'zakat':
        return Icons.monetization_on;
      case 'laylat_alqadr':
        return Icons.nights_stay;
      default:
        return Icons.help;
    }
  }
}
