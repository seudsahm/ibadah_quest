import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';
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
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/islamic_stories.json');

      String jsonString;
      if (await file.exists()) {
        jsonString = await file.readAsString();
      } else {
        debugPrint(
            'StoryService: stories file missing, attempting fallback...');
        try {
          jsonString =
              await rootBundle.loadString('assets/data/islamic_stories.json');
        } catch (_) {
          return [];
        }
      }

      if (jsonString.isEmpty) return [];

      final dynamic decoded = json.decode(jsonString);
      List<dynamic>?
          jsonList; // Made nullable to handle direct return from map parsing

      if (decoded is List) {
        jsonList = decoded;
      } else if (decoded is Map<String, dynamic>) {
        // Parse the "Prophets" style JSON structure
        // Structure: { "1": { "Prophet Name": { "Full Story": ..., "Intro": ... } } }

        final List<IslamicStory> parsedStories = [];

        decoded.forEach((key, value) {
          try {
            if (value is Map<String, dynamic> && value.isNotEmpty) {
              final String title = value.keys.first;
              final dynamic content = value[title];

              String storyText = "";
              String lessonText = "";

              if (content is Map<String, dynamic>) {
                lessonText = content['Intro']?.toString() ??
                    "Learn about the life of $title.";

                final fullStory = content['Full Story'];
                if (fullStory is Map<String, dynamic>) {
                  final buffer = StringBuffer();
                  fullStory.forEach((sectionTitle, sectionContent) {
                    // Make section titles bold or distinct
                    buffer.writeln("\n$sectionTitle");
                    buffer.writeln("-" * sectionTitle.length);

                    if (sectionContent is List) {
                      for (var line in sectionContent) {
                        buffer.writeln(line.toString());
                        buffer.writeln(""); // Spacing
                      }
                    } else {
                      buffer.writeln(sectionContent.toString());
                    }
                  });
                  storyText = buffer.toString();
                } else {
                  storyText =
                      fullStory?.toString() ?? "Story content not available.";
                }
              }

              parsedStories.add(IslamicStory(
                id: key,
                title: title,
                category: "Prophets",
                ageGroup: "All Ages",
                estimatedReadTime: (storyText.length / 1000)
                    .ceil()
                    .clamp(5, 30), // Rough estimate
                xpReward: 100,
                story: storyText,
                lesson: lessonText,
              ));
            }
          } catch (e) {
            debugPrint(
                'StoryService: Error parsing individual story ($key): $e');
          }
        });

        if (parsedStories.isEmpty) {
          debugPrint(
              'StoryService: Parsed map but found no valid stories. Checking for generic list...');
          // Fallback check for "stories" key just in case generic format uses Map
          if (decoded.containsKey('stories') && decoded['stories'] is List) {
            jsonList = decoded['stories'];
          } else {
            return [];
          }
        } else {
          return parsedStories;
        }
      } else {
        return [];
      }

      // Only runs if we fell back to jsonList (generic format)
      if (jsonList != null) {
        return jsonList.map((e) => IslamicStory.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      debugPrint('StoryService: Error loading stories: $e');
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
