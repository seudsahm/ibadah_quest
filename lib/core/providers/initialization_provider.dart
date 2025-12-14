import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/data/models/quest_entity.dart';
import 'package:ibadah_quest/data/models/user_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'initialization_provider.g.dart';

@Riverpod(keepAlive: true)
Future<void> initialization(InitializationRef ref) async {
  final db = await ref.watch(localDbProvider.future);

  // 1. Seed User if missing
  final userCount = await db.userEntitys.count();
  if (userCount == 0) {
    debugPrint('Seeding default user...');
    final newUser = UserEntity()
      ..name = 'Musafir'
      ..level = 1
      ..xp = 0
      ..role = UserRole.member;

    await db.writeTxn(() async {
      await db.userEntitys.put(newUser);
    });
  }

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
        ..category = 'Prayer',
      QuestEntity()
        ..title = 'Read Quran'
        ..description = 'Read at least one page of the Quran.'
        ..xpReward = 30
        ..frequency = QuestFrequency.daily
        ..category = 'Quran',
      QuestEntity()
        ..title = 'Give Charity'
        ..description = 'Give a small amount of charity (Sadaqah).'
        ..xpReward = 40
        ..frequency = QuestFrequency.oneTime
        ..category = 'Charity',
      QuestEntity()
        ..title = 'Smile at a Brother'
        ..description = 'Smiling is charity.'
        ..xpReward = 10
        ..frequency = QuestFrequency.daily
        ..category = 'Sunnah',
    ];

    await db.writeTxn(() async {
      await db.questEntitys.putAll(starters);
    });
  }
}
