import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';

part 'soundscape_service.g.dart';

class SoundscapeLayer {
  final String type;
  final double volume;

  SoundscapeLayer({required this.type, required this.volume});

  factory SoundscapeLayer.fromJson(Map<String, dynamic> json) {
    return SoundscapeLayer(
      type: json['type'] as String,
      volume: (json['volume'] as num).toDouble(),
    );
  }
}

class Soundscape {
  final String id;
  final String name;
  final String description;
  final String icon;
  final String season;
  final List<SoundscapeLayer> layers;
  final String color;

  Soundscape({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.season,
    required this.layers,
    required this.color,
  });

  factory Soundscape.fromJson(Map<String, dynamic> json) {
    return Soundscape(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      season: json['season'] as String,
      layers: (json['layers'] as List)
          .map((e) => SoundscapeLayer.fromJson(e))
          .toList(),
      color: json['color'] as String,
    );
  }
}

class SoundscapeState {
  final List<Soundscape> available;
  final Soundscape? active;
  final bool isPlaying;
  final bool isEnabled;

  SoundscapeState({
    required this.available,
    this.active,
    this.isPlaying = false,
    this.isEnabled = true,
  });

  SoundscapeState copyWith({
    List<Soundscape>? available,
    Soundscape? active,
    bool? isPlaying,
    bool? isEnabled,
  }) {
    return SoundscapeState(
      available: available ?? this.available,
      active: active ?? this.active,
      isPlaying: isPlaying ?? this.isPlaying,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}

@riverpod
class SoundscapeService extends _$SoundscapeService {
  AudioPlayer? _player;
  static const String _enabledKey = 'soundscape_enabled';
  static const String _lastSoundscapeKey = 'last_soundscape';

  @override
  FutureOr<SoundscapeState> build() async {
    final soundscapes = await _loadSoundscapes();
    final prefs = await SharedPreferences.getInstance();
    final isEnabled = prefs.getBool(_enabledKey) ?? true;

    // Get season-appropriate soundscape
    final season = ref.watch(seasonManagerProvider);
    Soundscape? recommended = _getRecommendedSoundscape(soundscapes, season);

    return SoundscapeState(
      available: soundscapes,
      active: recommended,
      isPlaying: false,
      isEnabled: isEnabled,
    );
  }

  Future<List<Soundscape>> _loadSoundscapes() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/soundscapes.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => Soundscape.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Soundscape? _getRecommendedSoundscape(
      List<Soundscape> soundscapes, SeasonID season) {
    String seasonStr = 'default';

    if (season == SeasonID.season_ramadan) {
      seasonStr = 'ramadan';
    } else if (season == SeasonID.season_eid_adha) {
      seasonStr = 'hajj';
    }

    // Try to find season-specific soundscape
    final seasonal = soundscapes.where((s) => s.season == seasonStr).toList();
    if (seasonal.isNotEmpty) {
      return seasonal.first;
    }

    // Fall back to default
    final defaults = soundscapes.where((s) => s.season == 'default').toList();
    return defaults.isNotEmpty ? defaults.first : null;
  }

  Future<void> play(Soundscape soundscape) async {
    final currentState = state.valueOrNull;
    if (currentState == null || !currentState.isEnabled) return;

    await stop();

    // Note: In a real implementation, you would have actual audio files
    // For now, we simulate the playback state
    _player = AudioPlayer();

    // In production, load actual audio files based on layers
    // For demo, we just update state
    state = AsyncValue.data(currentState.copyWith(
      active: soundscape,
      isPlaying: true,
    ));

    // Save last played
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastSoundscapeKey, soundscape.id);
  }

  Future<void> stop() async {
    await _player?.stop();
    await _player?.dispose();
    _player = null;

    final currentState = state.valueOrNull;
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(isPlaying: false));
    }
  }

  Future<void> toggle() async {
    final currentState = state.valueOrNull;
    if (currentState == null) return;

    if (currentState.isPlaying) {
      await stop();
    } else if (currentState.active != null) {
      await play(currentState.active!);
    }
  }

  Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, enabled);

    final currentState = state.valueOrNull;
    if (currentState != null) {
      if (!enabled && currentState.isPlaying) {
        await stop();
      }
      state = AsyncValue.data(currentState.copyWith(isEnabled: enabled));
    }
  }

  Soundscape? getSoundscapeById(String id) {
    final currentState = state.valueOrNull;
    if (currentState == null) return null;

    return currentState.available.where((s) => s.id == id).firstOrNull;
  }
}
