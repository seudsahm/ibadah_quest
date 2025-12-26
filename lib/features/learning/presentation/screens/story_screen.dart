import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/learning/logic/story_service.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';

class StoryScreen extends ConsumerWidget {
  const StoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(storyServiceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Islamic Stories", style: AppStyles.h2),
        centerTitle: true,
      ),
      body: stateAsync.when(
        data: (state) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress Card
              GlassCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.amber.withOpacity(0.2),
                      ),
                      child: const Icon(Icons.auto_stories,
                          color: Colors.amber, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Stories Read", style: AppStyles.h3),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: state.progress,
                            backgroundColor: Colors.white24,
                            color: Colors.amber,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${state.totalRead} / ${state.totalStories}",
                            style: AppStyles.caption,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Stories List
              const Text("Browse Stories", style: AppStyles.h3),
              const SizedBox(height: 12),
              ...state.stories.map((story) {
                final isRead = state.readStoryIds.contains(story.id);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTap: () => _showStory(context, ref, story),
                    child: GlassCard(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: _getCategoryColor(story.category)
                                  .withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              _getCategoryIcon(story.category),
                              color: _getCategoryColor(story.category),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(story.title,
                                          style: AppStyles.body),
                                    ),
                                    if (isRead)
                                      const Icon(Icons.check_circle,
                                          color: Colors.greenAccent, size: 16),
                                  ],
                                ),
                                Text(
                                  "${story.estimatedReadTime} min · ${story.ageGroup}",
                                  style: AppStyles.caption,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.amber.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "+${story.xpReward} XP",
                              style: const TextStyle(
                                  color: Colors.amber, fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Error: $err")),
      ),
    );
  }

  void _showStory(BuildContext context, WidgetRef ref, IslamicStory story) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E2C),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(story.title, style: AppStyles.h1),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getCategoryColor(story.category)
                                .withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            story.category.toUpperCase(),
                            style: TextStyle(
                              color: _getCategoryColor(story.category),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text("${story.estimatedReadTime} min read",
                            style: AppStyles.caption),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(story.story,
                        style: AppStyles.body.copyWith(height: 1.7)),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: Colors.amber.withOpacity(0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.lightbulb,
                                  color: Colors.amber, size: 18),
                              SizedBox(width: 8),
                              Text("Lesson",
                                  style: TextStyle(
                                      color: Colors.amber,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(story.lesson, style: AppStyles.body),
                        ],
                      ),
                    ),
                    if (story.quranReference != null ||
                        story.hadithReference != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        story.quranReference ?? story.hadithReference ?? "",
                        style: AppStyles.caption
                            .copyWith(fontStyle: FontStyle.italic),
                      ),
                    ],
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          await ref
                              .read(storyServiceProvider.notifier)
                              .markAsRead(story.id);
                          // Award XP
                          final activeUser =
                              ref.read(familyServiceProvider).value;
                          if (activeUser != null) {
                            final db = await ref.read(localDbProvider.future);
                            await db.writeTxn(() async {
                              activeUser.xp += story.xpReward;
                              await db.userEntitys.put(activeUser);
                            });
                          }
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text("+${story.xpReward} XP earned!")),
                          );
                        },
                        icon: const Icon(Icons.check, color: Colors.black),
                        label: Text("Complete (+${story.xpReward} XP)",
                            style: const TextStyle(color: Colors.black)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'prophets':
        return Colors.blue;
      case 'companions':
        return Colors.green;
      case 'hadith_stories':
        return Colors.purple;
      case 'seerah':
        return Colors.orange;
      case 'charity':
        return Colors.teal;
      default:
        return Colors.amber;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'prophets':
        return Icons.auto_awesome;
      case 'companions':
        return Icons.people;
      case 'hadith_stories':
        return Icons.menu_book;
      case 'seerah':
        return Icons.history_edu;
      case 'charity':
        return Icons.volunteer_activism;
      default:
        return Icons.book;
    }
  }
}
