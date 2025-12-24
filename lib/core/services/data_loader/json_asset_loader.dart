import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';

class JsonAssetLoader {
  Future<List<QuestEntity>> loadQuests(String assetPath) async {
    // In a real app, we use rootBundle
    // final jsonString = await rootBundle.loadString(assetPath);
    // return parseQuestsParams(jsonString);
    return []; // Stub for direct test without Flutter binding
  }

  List<QuestEntity> parseQuestsParams(String jsonString) {
    final List<dynamic> jsonList = jsonDecode(jsonString);

    return jsonList.map((json) {
      return QuestEntity()
        ..title = json['title']
        ..xpReward = json['xpReward'] ?? 0
        ..seasonId = json['seasonId']
        ..isOneTime = json['isOneTime'] ?? false;
    }).toList();
  }
}
