import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

/// Service for managing haptic feedback with customizable intensity levels
class HapticService {
  static bool _isEnabled = true;

  /// Get whether haptic feedback is enabled
  static bool get isEnabled => _isEnabled;

  /// Enable or disable haptic feedback globally
  static void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }

  /// Light haptic feedback - for number buttons and subtle interactions
  ///
  /// Duration: 10ms, Amplitude: 50 (light)
  static Future<void> light() async {
    if (!_isEnabled) return;

    try {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(duration: 10, amplitude: 50);
      } else {
        await HapticFeedback.lightImpact();
      }
    } catch (e) {
      await HapticFeedback.lightImpact();
    }
  }

  /// Medium haptic feedback - for operator buttons and standard interactions
  ///
  /// Duration: 15ms, Amplitude: 80 (medium)
  static Future<void> medium() async {
    if (!_isEnabled) return;

    try {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(duration: 15, amplitude: 80);
      } else {
        await HapticFeedback.mediumImpact();
      }
    } catch (e) {
      await HapticFeedback.mediumImpact();
    }
  }

  /// Heavy haptic feedback - for equals and clear buttons, important actions
  ///
  /// Duration: 20ms, Amplitude: 120 (heavy)
  static Future<void> heavy() async {
    if (!_isEnabled) return;

    try {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(duration: 20, amplitude: 120);
      } else {
        await HapticFeedback.heavyImpact();
      }
    } catch (e) {
      await HapticFeedback.heavyImpact();
    }
  }

  /// Selection haptic feedback - for theme toggles and mode switches
  ///
  /// Duration: 8ms, Amplitude: 40 (very light)
  static Future<void> selection() async {
    if (!_isEnabled) return;

    try {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(duration: 8, amplitude: 40);
      } else {
        await HapticFeedback.selectionClick();
      }
    } catch (e) {
      await HapticFeedback.selectionClick();
    }
  }

  /// Custom haptic feedback with specified duration and amplitude
  ///
  /// [duration] - Duration in milliseconds (1-1000)
  /// [amplitude] - Amplitude level (1-255), where 255 is maximum
  static Future<void> custom({
    required int duration,
    required int amplitude,
  }) async {
    if (!_isEnabled) return;

    if (duration < 1 || duration > 1000) {
      throw ArgumentError('Duration must be between 1 and 1000 milliseconds');
    }
    if (amplitude < 1 || amplitude > 255) {
      throw ArgumentError('Amplitude must be between 1 and 255');
    }

    try {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(duration: duration, amplitude: amplitude);
      } else {
        // Fallback to system haptic based on amplitude
        if (amplitude < 70) {
          await HapticFeedback.lightImpact();
        } else if (amplitude < 110) {
          await HapticFeedback.mediumImpact();
        } else {
          await HapticFeedback.heavyImpact();
        }
      }
    } catch (e) {
      await HapticFeedback.mediumImpact();
    }
  }

  /// Pattern-based haptic feedback
  ///
  /// [pattern] - List of durations in milliseconds, alternating between vibration and pause
  /// Example: [100, 50, 100] = vibrate 100ms, pause 50ms, vibrate 100ms
  static Future<void> pattern(List<int> pattern) async {
    if (!_isEnabled) return;

    try {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(pattern: pattern);
      } else {
        // Fallback to single medium impact
        await HapticFeedback.mediumImpact();
      }
    } catch (e) {
      await HapticFeedback.mediumImpact();
    }
  }
}
