import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';

typedef InsertQuestsCallback = Future<void> Function(List<QuestEntity>);
typedef FetchQuestsCallback = Future<List<QuestEntity>> Function();

class ContentInjectorService {
  final InsertQuestsCallback insertCallback;
  final FetchQuestsCallback fetchCallback;

  ContentInjectorService(
      {required this.insertCallback, required this.fetchCallback});

  Future<void> injectQuests(List<QuestEntity> incomingQuests) async {
    final existingQuests = await fetchCallback();
    final existingTitles = existingQuests.map((q) => q.title).toSet();

    final questsToAdd = <QuestEntity>[];

    for (final quest in incomingQuests) {
      if (!existingTitles.contains(quest.title)) {
        questsToAdd.add(quest);
      } else {
        debugPrint('Skipping duplicate quest: ${quest.title}');
      }
    }

    if (questsToAdd.isNotEmpty) {
      debugPrint('Injecting ${questsToAdd.length} new quests...');
      await insertCallback(questsToAdd);
    } else {
      debugPrint('No new content to inject.');
    }
  }
}
