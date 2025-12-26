import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:hijri/hijri_calendar.dart';

part 'hajj_service.g.dart';

class HajjRitual {
  final int id;
  final int day;
  final String name;
  final String ritual;
  final String description;
  final String dua;
  final String duaEnglish;
  final String virtues;

  HajjRitual({
    required this.id,
    required this.day,
    required this.name,
    required this.ritual,
    required this.description,
    required this.dua,
    required this.duaEnglish,
    required this.virtues,
  });

  factory HajjRitual.fromJson(Map<String, dynamic> json) {
    return HajjRitual(
      id: json['id'] as int,
      day: json['day'] as int,
      name: json['name'] as String,
      ritual: json['ritual'] as String,
      description: json['description'] as String,
      dua: json['dua'] as String,
      duaEnglish: json['dua_english'] as String,
      virtues: json['virtues'] as String,
    );
  }
}

class ArafahDua {
  final int id;
  final String arabic;
  final String transliteration;
  final String translation;
  final String source;
  final int times;
  final int priority;

  ArafahDua({
    required this.id,
    required this.arabic,
    required this.transliteration,
    required this.translation,
    required this.source,
    required this.times,
    required this.priority,
  });

  factory ArafahDua.fromJson(Map<String, dynamic> json) {
    return ArafahDua(
      id: json['id'] as int,
      arabic: json['arabic'] as String,
      transliteration: json['transliteration'] as String,
      translation: json['translation'] as String,
      source: json['source'] as String,
      times: json['times'] as int,
      priority: json['priority'] as int,
    );
  }
}

class HajjData {
  final List<HajjRitual> rituals;
  final List<ArafahDua> arafahDuas;
  final int currentHijriDay;
  final int currentHijriMonth;
  final bool isHajjSeason; // Days 8-13 of Dhul-Hijjah
  final bool isArafahDay; // Day 9 of Dhul-Hijjah
  final bool isTashreekDays; // Days 11-13 of Dhul-Hijjah
  final HajjRitual? todayRitual;

  HajjData({
    required this.rituals,
    required this.arafahDuas,
    required this.currentHijriDay,
    required this.currentHijriMonth,
    required this.isHajjSeason,
    required this.isArafahDay,
    required this.isTashreekDays,
    this.todayRitual,
  });

  double get xpMultiplier {
    if (isArafahDay) return 3.0;
    if (isHajjSeason) return 2.0;
    if (isTashreekDays) return 1.5;
    return 1.0;
  }
}

@riverpod
class HajjService extends _$HajjService {
  @override
  FutureOr<HajjData> build() async {
    final rituals = await _loadRituals();
    final arafahDuas = await _loadArafahDuas();

    final hijri = HijriCalendar.now();
    final day = hijri.hDay;
    final month = hijri.hMonth;

    // Dhul-Hijjah is month 12
    final isDhulHijjah = month == 12;
    final isHajjSeason = isDhulHijjah && day >= 8 && day <= 13;
    final isArafahDay = isDhulHijjah && day == 9;
    final isTashreekDays = isDhulHijjah && day >= 11 && day <= 13;

    // Find today's ritual
    HajjRitual? todayRitual;
    if (isHajjSeason) {
      todayRitual = rituals.where((r) => r.day == day).firstOrNull;
    }

    return HajjData(
      rituals: rituals,
      arafahDuas: arafahDuas,
      currentHijriDay: day,
      currentHijriMonth: month,
      isHajjSeason: isHajjSeason,
      isArafahDay: isArafahDay,
      isTashreekDays: isTashreekDays,
      todayRitual: todayRitual,
    );
  }

  Future<List<HajjRitual>> _loadRituals() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/hajj_rituals.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => HajjRitual.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<ArafahDua>> _loadArafahDuas() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/arafah_duas.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => ArafahDua.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  ArafahDua? getNextDua(int currentIndex) {
    final data = state.valueOrNull;
    if (data == null) return null;

    final duas = data.arafahDuas;
    if (duas.isEmpty) return null;

    return duas[currentIndex % duas.length];
  }

  String getTakbeerText() {
    return "اللَّهُ أَكْبَرُ اللَّهُ أَكْبَرُ لَا إِلَٰهَ إِلَّا اللَّهُ\nوَاللَّهُ أَكْبَرُ اللَّهُ أَكْبَرُ وَلِلَّهِ الْحَمْدُ";
  }
}
