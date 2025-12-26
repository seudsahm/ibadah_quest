import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';

part 'sunnah_content_service.g.dart';

class SunnahContent {
  final String id;
  final String title;
  final String? arabic;
  final String? transliteration;
  final String? translation;
  final String? description;
  final String? hadith;
  final String source;
  final String category;
  final int xpReward;

  SunnahContent({
    required this.id,
    required this.title,
    this.arabic,
    this.transliteration,
    this.translation,
    this.description,
    this.hadith,
    required this.source,
    required this.category,
    required this.xpReward,
  });

  factory SunnahContent.fromJson(Map<String, dynamic> json) {
    return SunnahContent(
      id: json['id'] as String,
      title: json['title'] as String,
      arabic: json['arabic'] as String?,
      transliteration: json['transliteration'] as String?,
      translation: json['translation'] as String?,
      description: json['description'] as String?,
      hadith: json['hadith'] as String?,
      source: json['source'] as String,
      category: json['category'] as String,
      xpReward: json['xp_reward'] as int,
    );
  }
}

@riverpod
class SunnahContentService extends _$SunnahContentService {
  @override
  FutureOr<List<SunnahContent>> build() async {
    final season = ref.watch(seasonManagerProvider);
    return _loadContent(season);
  }

  Future<List<SunnahContent>> _loadContent(SeasonID season) async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/sunnah_content.json');
      final Map<String, dynamic> data = json.decode(jsonString);

      final List<SunnahContent> result = [];

      // Always load default content
      final defaultList = data['default'] as List? ?? [];
      result.addAll(defaultList.map((e) => SunnahContent.fromJson(e)));

      // Load season-specific content
      String seasonKey = 'default';
      if (season == SeasonID.season_ramadan) {
        seasonKey = 'ramadan';
      } else if (season == SeasonID.season_eid_adha) {
        seasonKey = 'dhul_hijjah';
      } else if (season == SeasonID.season_ashura) {
        seasonKey = 'ashura';
      }

      if (data.containsKey(seasonKey) && seasonKey != 'default') {
        final seasonList = data[seasonKey] as List? ?? [];
        result.addAll(seasonList.map((e) => SunnahContent.fromJson(e)));
      }

      return result;
    } catch (e) {
      return [];
    }
  }

  SunnahContent? getDailySunnah() {
    final content = state.valueOrNull;
    if (content == null || content.isEmpty) return null;

    // Get a different Sunnah each day
    final dayOfYear =
        DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    return content[dayOfYear % content.length];
  }
}
