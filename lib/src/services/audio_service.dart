import 'package:audioplayers/audioplayers.dart';

/// Service for managing audio feedback with zen-inspired sound effects
class AudioService {
  static final AudioPlayer _player = AudioPlayer();
  static bool _isEnabled = false; // Default off, user can enable
  static double _volume = 0.5; // Default volume (0.0 to 1.0)

  /// Get whether audio feedback is enabled
  static bool get isEnabled => _isEnabled;

  /// Get current volume level (0.0 to 1.0)
  static double get volume => _volume;

  /// Enable or disable audio feedback globally
  static void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }

  /// Set volume level (0.0 to 1.0)
  static void setVolume(double volume) {
    if (volume < 0.0 || volume > 1.0) {
      throw ArgumentError('Volume must be between 0.0 and 1.0');
    }
    _volume = volume;
  }

  /// Play number button sound - bamboo tap (high frequency, short)
  ///
  /// Volume: 30% of global volume
  static Future<void> playNumberSound() async {
    if (!_isEnabled) return;

    try {
      await _player.setVolume(_volume * 0.3);
      // In production, play custom audio file:
      // await _player.play(AssetSource('sounds/bamboo_tap.mp3'));
    } catch (e) {
      // Silent failure
    }
  }

  /// Play operator button sound - water drop (medium frequency)
  ///
  /// Volume: 40% of global volume
  static Future<void> playOperatorSound() async {
    if (!_isEnabled) return;

    try {
      await _player.setVolume(_volume * 0.4);
      // In production, play custom audio file:
      // await _player.play(AssetSource('sounds/water_drop.mp3'));
    } catch (e) {
      // Silent failure
    }
  }

  /// Play equals button sound - bell (low frequency, long)
  ///
  /// Volume: 50% of global volume
  static Future<void> playEqualsSound() async {
    if (!_isEnabled) return;

    try {
      await _player.setVolume(_volume * 0.5);
      // In production, play custom audio file:
      // await _player.play(AssetSource('sounds/bell.mp3'));
    } catch (e) {
      // Silent failure
    }
  }

  /// Play clear button sound - wind chime
  ///
  /// Volume: 40% of global volume
  static Future<void> playClearSound() async {
    if (!_isEnabled) return;

    try {
      await _player.setVolume(_volume * 0.4);
      // In production, play custom audio file:
      // await _player.play(AssetSource('sounds/wind_chime.mp3'));
    } catch (e) {
      // Silent failure
    }
  }

  /// Play success sound - for successful operations
  ///
  /// Volume: 50% of global volume
  static Future<void> playSuccessSound() async {
    if (!_isEnabled) return;

    try {
      await _player.setVolume(_volume * 0.5);
      // In production, play custom audio file:
      // await _player.play(AssetSource('sounds/success.mp3'));
    } catch (e) {
      // Silent failure
    }
  }

  /// Play error sound - for error states
  ///
  /// Volume: 50% of global volume
  static Future<void> playErrorSound() async {
    if (!_isEnabled) return;

    try {
      await _player.setVolume(_volume * 0.5);
      // In production, play custom audio file:
      // await _player.play(AssetSource('sounds/error.mp3'));
    } catch (e) {
      // Silent failure
    }
  }

  /// Play custom audio from asset path
  ///
  /// [assetPath] - Path to audio file in assets
  /// [volumeMultiplier] - Volume multiplier (0.0 to 1.0), applied to global volume
  static Future<void> playCustomSound({
    required String assetPath,
    double volumeMultiplier = 1.0,
  }) async {
    if (!_isEnabled) return;

    if (volumeMultiplier < 0.0 || volumeMultiplier > 1.0) {
      throw ArgumentError('Volume multiplier must be between 0.0 and 1.0');
    }

    try {
      await _player.setVolume(_volume * volumeMultiplier);
      await _player.play(AssetSource(assetPath));
    } catch (e) {
      // Silent failure
    }
  }

  /// Stop currently playing audio
  static Future<void> stop() async {
    try {
      await _player.stop();
    } catch (e) {
      // Silent failure
    }
  }

  /// Dispose audio player resources
  ///
  /// Call this when the app is closing or audio is no longer needed
  static Future<void> dispose() async {
    try {
      await _player.dispose();
    } catch (e) {
      // Silent failure
    }
  }
}
