import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'fatwa_service.g.dart';

class RamadanFatwa {
  final int id;
  final String category;
  final String question;
  final String answer;
  final String source;
  bool collected;

  RamadanFatwa({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
    required this.source,
    this.collected = false,
  });

  factory RamadanFatwa.fromJson(Map<String, dynamic> json) {
    return RamadanFatwa(
      id: json['id'] as int,
      category: json['category'] as String,
      question: json['question'] as String,
      answer: json['answer'] as String,
      source: json['source'] as String,
      collected: json['collected'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'question': question,
        'answer': answer,
        'source': source,
        'collected': collected,
      };
}

class FatwaData {
  final List<RamadanFatwa> fatwas;
  final int totalCount;
  final int collectedCount;

  FatwaData({
    required this.fatwas,
    required this.totalCount,
    required this.collectedCount,
  });

  double get collectionProgress =>
      totalCount > 0 ? collectedCount / totalCount : 0.0;

  List<String> get categories => fatwas.map((f) => f.category).toSet().toList();

  List<RamadanFatwa> getByCategory(String category) =>
      fatwas.where((f) => f.category == category).toList();
}

@riverpod
class FatwaService extends _$FatwaService {
  static const String _collectedKey = 'collected_fatwas';

  @override
  FutureOr<FatwaData> build() async {
    final fatwas = await _loadFatwas();
    final collectedIds = await _getCollectedIds();

    // Mark collected fatwas
    for (final fatwa in fatwas) {
      fatwa.collected = collectedIds.contains(fatwa.id);
    }

    return FatwaData(
      fatwas: fatwas,
      totalCount: fatwas.length,
      collectedCount: collectedIds.length,
    );
  }

  Future<List<RamadanFatwa>> _loadFatwas() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/ramadan_fatwas.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => RamadanFatwa.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<Set<int>> _getCollectedIds() async {
    final prefs = await SharedPreferences.getInstance();
    final collected = prefs.getStringList(_collectedKey) ?? [];
    return collected.map((e) => int.tryParse(e) ?? 0).toSet();
  }

  Future<void> collectFatwa(int fatwaId) async {
    final prefs = await SharedPreferences.getInstance();
    final collected = prefs.getStringList(_collectedKey) ?? [];
    if (!collected.contains(fatwaId.toString())) {
      collected.add(fatwaId.toString());
      await prefs.setStringList(_collectedKey, collected);
    }
    ref.invalidateSelf();
  }

  RamadanFatwa? getDailyFatwa() {
    final data = state.valueOrNull;
    if (data == null) return null;

    // Get uncollected fatwas first, then random
    final uncollected = data.fatwas.where((f) => !f.collected).toList();
    if (uncollected.isNotEmpty) {
      uncollected.shuffle();
      return uncollected.first;
    }

    // All collected, return random
    if (data.fatwas.isNotEmpty) {
      data.fatwas.shuffle();
      return data.fatwas.first;
    }

    return null;
  }

  String getCategoryLabel(String category) {
    switch (category) {
      case 'fasting_basics':
        return 'Fasting Basics';
      case 'prayer':
        return 'Prayer';
      case 'medical':
        return 'Medical';
      case 'exemptions':
        return 'Exemptions';
      case 'zakat':
        return 'Zakat';
      case 'laylat_alqadr':
        return 'Laylat al-Qadr';
      default:
        return category;
    }
  }
}
