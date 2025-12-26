import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'story_service.g.dart';

class IslamicStory {
  final String id;
  final String title;
  final String category;
  final String ageGroup;
  final int estimatedReadTime;
  final int xpReward;
  final String story;
  final String lesson;
  final String? quranReference;
  final String? hadithReference;

  IslamicStory({
    required this.id,
    required this.title,
    required this.category,
    required this.ageGroup,
    required this.estimatedReadTime,
    required this.xpReward,
    required this.story,
    required this.lesson,
    this.quranReference,
    this.hadithReference,
  });

  factory IslamicStory.fromJson(Map<String, dynamic> json) {
    return IslamicStory(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      ageGroup: json['age_group'] as String,
      estimatedReadTime: json['estimated_read_time'] as int,
      xpReward: json['xp_reward'] as int,
      story: json['story'] as String,
      lesson: json['lesson'] as String,
      quranReference: json['quran_reference'] as String?,
      hadithReference: json['hadith_reference'] as String?,
    );
  }
}

class StoryState {
  final List<IslamicStory> stories;
  final Set<String> readStoryIds;

  StoryState({required this.stories, required this.readStoryIds});

  int get totalRead => readStoryIds.length;
  int get totalStories => stories.length;
  double get progress => totalStories > 0 ? totalRead / totalStories : 0;
}

@riverpod
class StoryService extends _$StoryService {
  static const String _readKey = 'read_story_ids';

  @override
  FutureOr<StoryState> build() async {
    final stories = await _loadStories();
    final readIds = await _getReadIds();
    return StoryState(stories: stories, readStoryIds: readIds);
  }

  Future<List<IslamicStory>> _loadStories() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/islamic_stories.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => IslamicStory.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<Set<String>> _getReadIds() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList(_readKey) ?? [];
    return ids.toSet();
  }

  Future<void> markAsRead(String storyId) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList(_readKey) ?? [];
    if (!ids.contains(storyId)) {
      ids.add(storyId);
      await prefs.setStringList(_readKey, ids);
      ref.invalidateSelf();
    }
  }

  bool isRead(String storyId) {
    return state.valueOrNull?.readStoryIds.contains(storyId) ?? false;
  }

  List<IslamicStory> getByCategory(String category) {
    return state.valueOrNull?.stories
            .where((s) => s.category == category)
            .toList() ??
        [];
  }

  List<IslamicStory> getForChildren() {
    return state.valueOrNull?.stories
            .where((s) => s.ageGroup == 'children')
            .toList() ??
        [];
  }
}
