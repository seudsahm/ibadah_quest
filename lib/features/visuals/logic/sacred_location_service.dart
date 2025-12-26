import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';

part 'sacred_location_service.g.dart';

class SacredLocation {
  final String id;
  final String name;
  final String arabicName;
  final String description;
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentColor;
  final List<Color> gradientColors;
  final List<String> backgroundElements;
  final String ambientSound;
  final List<String> associatedSeasons;

  SacredLocation({
    required this.id,
    required this.name,
    required this.arabicName,
    required this.description,
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
    required this.gradientColors,
    required this.backgroundElements,
    required this.ambientSound,
    required this.associatedSeasons,
  });

  factory SacredLocation.fromJson(Map<String, dynamic> json) {
    Color parseColor(String hex) {
      return Color(int.parse(hex.replaceFirst('#', '0xFF')));
    }

    return SacredLocation(
      id: json['id'] as String,
      name: json['name'] as String,
      arabicName: json['arabic_name'] as String,
      description: json['description'] as String,
      primaryColor: parseColor(json['primary_color'] as String),
      secondaryColor: parseColor(json['secondary_color'] as String),
      accentColor: parseColor(json['accent_color'] as String),
      gradientColors: (json['gradient_colors'] as List)
          .map((hex) => parseColor(hex as String))
          .toList(),
      backgroundElements:
          List<String>.from(json['background_elements'] as List),
      ambientSound: json['ambient_sound'] as String,
      associatedSeasons: List<String>.from(json['associated_seasons'] as List),
    );
  }
}

@riverpod
class SacredLocationService extends _$SacredLocationService {
  @override
  FutureOr<List<SacredLocation>> build() async {
    return _loadLocations();
  }

  Future<List<SacredLocation>> _loadLocations() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/sacred_locations.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => SacredLocation.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  SacredLocation? getLocationForSeason(SeasonID season) {
    final locations = state.valueOrNull;
    if (locations == null) return null;

    String seasonKey;
    switch (season) {
      case SeasonID.season_eid_adha:
        seasonKey = 'hajj';
        break;
      case SeasonID.season_ramadan:
        seasonKey = 'ramadan_last_10';
        break;
      case SeasonID.season_ashura:
        seasonKey = 'default';
        break;
      default:
        seasonKey = 'default';
    }

    for (final location in locations) {
      if (location.associatedSeasons.contains(seasonKey)) {
        return location;
      }
    }

    return locations.isNotEmpty ? locations.first : null;
  }

  SacredLocation? getLocationById(String id) {
    final locations = state.valueOrNull;
    if (locations == null) return null;

    return locations.where((l) => l.id == id).firstOrNull;
  }

  LinearGradient getGradientForLocation(SacredLocation location) {
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: location.gradientColors,
    );
  }
}
