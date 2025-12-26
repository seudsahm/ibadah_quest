import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';

part 'suhoor_iftar_service.g.dart';

class RamadanTip {
  final int id;
  final String category;
  final String tipAr;
  final String tipEn;
  final String detailEn;

  RamadanTip({
    required this.id,
    required this.category,
    required this.tipAr,
    required this.tipEn,
    required this.detailEn,
  });

  factory RamadanTip.fromJson(Map<String, dynamic> json) {
    return RamadanTip(
      id: json['id'] as int,
      category: json['category'] as String,
      tipAr: json['tip_ar'] as String,
      tipEn: json['tip_en'] as String,
      detailEn: json['detail_en'] as String,
    );
  }
}

class IftarDua {
  final int id;
  final String arabic;
  final String transliteration;
  final String translation;
  final String source;
  final String when; // "iftar" or "suhoor"

  IftarDua({
    required this.id,
    required this.arabic,
    required this.transliteration,
    required this.translation,
    required this.source,
    required this.when,
  });

  factory IftarDua.fromJson(Map<String, dynamic> json) {
    return IftarDua(
      id: json['id'] as int,
      arabic: json['arabic'] as String,
      transliteration: json['transliteration'] as String,
      translation: json['translation'] as String,
      source: json['source'] as String,
      when: json['when'] as String,
    );
  }
}

class SuhoorIftarData {
  final List<RamadanTip> tips;
  final List<IftarDua> duas;
  final DateTime? suhoorTime;
  final DateTime? iftarTime;
  final Duration? timeToIftar;
  final Duration? timeToSuhoor;
  final bool isFasting; // Between Fajr and Maghrib

  SuhoorIftarData({
    required this.tips,
    required this.duas,
    this.suhoorTime,
    this.iftarTime,
    this.timeToIftar,
    this.timeToSuhoor,
    required this.isFasting,
  });
}

@riverpod
class SuhoorIftarService extends _$SuhoorIftarService {
  @override
  FutureOr<SuhoorIftarData> build() async {
    final tips = await _loadTips();
    final duas = await _loadDuas();

    // Get prayer times for Suhoor (Fajr) and Iftar (Maghrib)
    final prayerInfo = await ref.watch(nextPrayerInfoProvider.future);

    DateTime? suhoorTime;
    DateTime? iftarTime;
    Duration? timeToIftar;
    Duration? timeToSuhoor;
    bool isFasting = false;

    if (prayerInfo != null) {
      final now = DateTime.now();

      // Determine current fasting state
      // If current prayer is between Fajr and Maghrib, we're fasting
      final currentPrayer = prayerInfo.current;
      isFasting = currentPrayer == 'fajr' ||
          currentPrayer == 'sunrise' ||
          currentPrayer == 'dhuhr' ||
          currentPrayer == 'asr';

      // Calculate time to Iftar if fasting
      if (isFasting &&
          prayerInfo.next == 'maghrib' &&
          prayerInfo.nextTime != null) {
        iftarTime = prayerInfo.nextTime;
        timeToIftar = iftarTime!.difference(now);
      }

      // Suhoor time calculation would need tomorrow's Fajr if past current Fajr
      // For simplicity, we'll show only Iftar countdown during fasting hours
    }

    return SuhoorIftarData(
      tips: tips,
      duas: duas,
      suhoorTime: suhoorTime,
      iftarTime: iftarTime,
      timeToIftar: timeToIftar,
      timeToSuhoor: timeToSuhoor,
      isFasting: isFasting,
    );
  }

  Future<List<RamadanTip>> _loadTips() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/ramadan_tips.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => RamadanTip.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<IftarDua>> _loadDuas() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/iftar_duas.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => IftarDua.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  RamadanTip? getRandomTip(String category) {
    final data = state.valueOrNull;
    if (data == null) return null;

    final categoryTips =
        data.tips.where((t) => t.category == category).toList();
    if (categoryTips.isEmpty) return null;

    categoryTips.shuffle();
    return categoryTips.first;
  }

  IftarDua? getIftarDua() {
    final data = state.valueOrNull;
    if (data == null) return null;

    final iftarDuas = data.duas.where((d) => d.when == 'iftar').toList();
    if (iftarDuas.isEmpty) return null;

    iftarDuas.shuffle();
    return iftarDuas.first;
  }
}
