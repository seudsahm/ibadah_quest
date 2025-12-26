import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'nafs_battle_service.g.dart';

enum NafsBattleType {
  rapidTap,
  shake,
  longPress,
  slowTap,
  swipeAway,
}

class NafsBattle {
  final String id;
  final String name;
  final String arabicName;
  final String description;
  final NafsBattleType type;
  final int? targetCount;
  final int? targetDurationSeconds;
  final int? intervalMs;
  final int? toleranceMs;
  final int timeLimitSeconds;
  final int xpReward;
  final String bossIcon;
  final String bossColor;
  final String trigger;
  final String motivationalQuote;

  NafsBattle({
    required this.id,
    required this.name,
    required this.arabicName,
    required this.description,
    required this.type,
    this.targetCount,
    this.targetDurationSeconds,
    this.intervalMs,
    this.toleranceMs,
    required this.timeLimitSeconds,
    required this.xpReward,
    required this.bossIcon,
    required this.bossColor,
    required this.trigger,
    required this.motivationalQuote,
  });

  factory NafsBattle.fromJson(Map<String, dynamic> json) {
    NafsBattleType parseType(String type) {
      switch (type) {
        case 'rapid_tap':
          return NafsBattleType.rapidTap;
        case 'shake':
          return NafsBattleType.shake;
        case 'long_press':
          return NafsBattleType.longPress;
        case 'slow_tap':
          return NafsBattleType.slowTap;
        case 'swipe_away':
          return NafsBattleType.swipeAway;
        default:
          return NafsBattleType.rapidTap;
      }
    }

    return NafsBattle(
      id: json['id'] as String,
      name: json['name'] as String,
      arabicName: json['arabic_name'] as String,
      description: json['description'] as String,
      type: parseType(json['type'] as String),
      targetCount: json['target_count'] as int?,
      targetDurationSeconds: json['target_duration_seconds'] as int?,
      intervalMs: json['interval_ms'] as int?,
      toleranceMs: json['tolerance_ms'] as int?,
      timeLimitSeconds: json['time_limit_seconds'] as int,
      xpReward: json['xp_reward'] as int,
      bossIcon: json['boss_icon'] as String,
      bossColor: json['boss_color'] as String,
      trigger: json['trigger'] as String,
      motivationalQuote: json['motivational_quote'] as String,
    );
  }
}

class NafsBattleResult {
  final bool victory;
  final int xpEarned;
  final String battleId;
  final double completionPercentage;

  NafsBattleResult({
    required this.victory,
    required this.xpEarned,
    required this.battleId,
    required this.completionPercentage,
  });
}

@riverpod
class NafsBattleService extends _$NafsBattleService {
  @override
  FutureOr<List<NafsBattle>> build() async {
    return _loadBattles();
  }

  Future<List<NafsBattle>> _loadBattles() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/nafs_battles.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => NafsBattle.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  NafsBattle? getRandomBattle() {
    final battles = state.valueOrNull;
    if (battles == null || battles.isEmpty) return null;

    final random = Random();
    return battles[random.nextInt(battles.length)];
  }

  NafsBattle? getBattleById(String id) {
    final battles = state.valueOrNull;
    if (battles == null) return null;

    return battles.where((b) => b.id == id).firstOrNull;
  }

  NafsBattle? getBattleByTrigger(String trigger) {
    final battles = state.valueOrNull;
    if (battles == null) return null;

    final matching = battles.where((b) => b.trigger == trigger).toList();
    if (matching.isEmpty) return null;

    final random = Random();
    return matching[random.nextInt(matching.length)];
  }

  NafsBattleResult calculateResult(
      NafsBattle battle, int achieved, int target) {
    final percentage = (achieved / target).clamp(0.0, 1.0);
    final victory = percentage >= 1.0;
    final xpEarned = victory
        ? battle.xpReward
        : (battle.xpReward * percentage * 0.5).round();

    return NafsBattleResult(
      victory: victory,
      xpEarned: xpEarned,
      battleId: battle.id,
      completionPercentage: percentage,
    );
  }
}
