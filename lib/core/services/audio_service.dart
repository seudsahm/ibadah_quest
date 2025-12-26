import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ibadah_quest/core/themes/theme_controller.dart';
import 'package:ibadah_quest/core/themes/app_theme.dart';

part 'audio_service.g.dart';

@Riverpod(keepAlive: true)
class AudioService extends _$AudioService {
  late AudioPlayer _ambientPlayer;
  late AudioPlayer _sfxPlayer;
  bool _isMuted = false;

  @override
  Future<void> build() async {
    _ambientPlayer = AudioPlayer();
    _sfxPlayer = AudioPlayer();

    // Set ambient to loop
    await _ambientPlayer.setReleaseMode(ReleaseMode.loop);

    // React to theme changes for ambient sound
    _listenToThemeChanges();

    // Cleaning up on dispose not strictly necessary for keepAlive,
    // but good practice if provider scope was smaller.
    ref.onDispose(() {
      _ambientPlayer.dispose();
      _sfxPlayer.dispose();
    });
  }

  void _listenToThemeChanges() {
    ref.listen(themeControllerProvider, (previous, next) {
      if (_isMuted) return;
      _playAmbientForTheme(next);
    });
  }

  Future<void> _playAmbientForTheme(AppTheme theme) async {
    final sounds = theme.sounds;
    if (sounds.ambientLoop != null) {
      // Basic check to avoid restarting same audio
      // In a real app we'd check player state/source
      try {
        await _ambientPlayer
            .play(AssetSource(sounds.ambientLoop!.replaceFirst('assets/', '')));
        // Note: audioplayers AssetSource assumes 'assets/' prefix is handled or not needed depending on setup.
        // Usually AssetSource('audio/file.mp3') works if defined in pubspec.
        // We might need to trim 'assets/' from the string if our ThemeAssets include it.
      } catch (e) {
        // Fail silently or log
        print('Error playing ambient: $e');
      }
    } else {
      await _ambientPlayer.stop();
    }
  }

  Future<void> playSfx(String assetPath) async {
    if (_isMuted) return;
    try {
      // Assuming assetPath is full like 'assets/audio/ding.mp3'
      // AudioPlayers usually wants just the part after 'assets/' if properly configured,
      // or we explicitly use DeviceFileSource etc.
      // AssetSource('audio/ding.mp3')
      final cleanPath = assetPath.replaceFirst('assets/', '');
      await _sfxPlayer.play(AssetSource(cleanPath));
    } catch (e) {
      print('Error playing SFX: $e');
    }
  }

  Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    if (_isMuted) {
      await _ambientPlayer.setVolume(0);
      await _sfxPlayer.setVolume(0);
    } else {
      await _ambientPlayer.setVolume(1);
      await _sfxPlayer.setVolume(1);
      // Resume ambient if applicable
      final currentTheme = ref.read(themeControllerProvider);
      _playAmbientForTheme(currentTheme);
    }
  }
}
