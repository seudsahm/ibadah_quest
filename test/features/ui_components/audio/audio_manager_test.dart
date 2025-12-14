import 'package:flutter_test/flutter_test.dart';

// Abstracting the player for testing
abstract class AudioPlayerService {
  Future<void> playLoop(String assetPath);
  Future<void> stop();
}

class MockAudioPlayer implements AudioPlayerService {
  String? currentAsset;
  bool isPlaying = false;

  @override
  Future<void> playLoop(String assetPath) async {
    currentAsset = assetPath;
    isPlaying = true;
  }

  @override
  Future<void> stop() async {
    isPlaying = false;
  }
}

class AudioManager {
  final AudioPlayerService _player;

  AudioManager(this._player);

  Future<void> playAmbient(String assetPath) async {
    await _player.playLoop(assetPath);
  }

  Future<void> stopAmbient() async {
    await _player.stop();
  }
}

void main() {
  group('AudioManager', () {
    late AudioManager audioManager;
    late MockAudioPlayer mockPlayer;

    setUp(() {
      mockPlayer = MockAudioPlayer();
      audioManager = AudioManager(mockPlayer);
    });

    test('should play ambient sound loop', () async {
      await audioManager.playAmbient('assets/audio/rain.mp3');
      expect(mockPlayer.isPlaying, true);
      expect(mockPlayer.currentAsset, 'assets/audio/rain.mp3');
    });

    test('should stop ambient sound', () async {
      await audioManager.playAmbient('assets/audio/rain.mp3');
      await audioManager.stopAmbient();
      expect(mockPlayer.isPlaying, false);
    });
  });
}
