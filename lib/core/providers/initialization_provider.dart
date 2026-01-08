import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/quests/data/models/dua_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'initialization_provider.g.dart';

@Riverpod(keepAlive: true)
Future<bool> initialization(InitializationRef ref) async {
  final db = await ref.watch(localDbProvider.future);

  // 1. Check for Users (Do NOT seed default user anymore)
  final userCount = await db.userEntitys.count();
  final needsOnboarding = userCount == 0;

  // 2. Seed Quests if missing
  final questCount = await db.questEntitys.count();
  if (questCount == 0) {
    debugPrint('Seeding starter quests...');
    final starters = [
      QuestEntity()
        ..title = 'Pray Fajr'
        ..description = 'Perform the morning prayer on time.'
        ..xpReward = 50
        ..frequency = QuestFrequency.daily
        ..category = QuestCategory.fard,
      QuestEntity()
        ..title = 'Read Quran'
        ..description = 'Read at least one page of the Quran.'
        ..xpReward = 30
        ..frequency = QuestFrequency.daily
        ..category = QuestCategory.learning,
      QuestEntity()
        ..title = 'Give Charity'
        ..description = 'Give a small amount of charity (Sadaqah).'
        ..xpReward = 40
        ..frequency = QuestFrequency.oneTime
        ..category = QuestCategory.sunnah,
      QuestEntity()
        ..title = 'Smile at a Brother'
        ..description = 'Smiling is charity.'
        ..xpReward = 10
        ..frequency = QuestFrequency.daily
        ..category = QuestCategory.sunnah,
    ];

    await db.writeTxn(() async {
      await db.questEntitys.putAll(starters);
    });
  }

  // 3. Seed Du'as if missing
  final duaCount = await db.duaEntitys.count();
  if (duaCount == 0) {
    debugPrint('Seeding du\'as...');
    try {
      final jsonString = await rootBundle.loadString('assets/data/duas.json');
      final List<dynamic> jsonList = jsonDecode(jsonString);

      final duas = jsonList.map((json) {
        return DuaEntity()
          ..title = json['title']
          ..arabic = json['arabic']
          ..translation = json['translation']
          ..transliteration = json['transliteration']
          ..category = json['category'] ?? 'General'
          ..tags = List<String>.from(json['tags'] ?? []);
      }).toList();

      await db.writeTxn(() async {
        await db.duaEntitys.putAll(duas);
      });
    } catch (e) {
      debugPrint('Error seeding du\'as: $e');
    }
  }

  return needsOnboarding;
}
