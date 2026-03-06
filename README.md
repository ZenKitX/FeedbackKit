# FeedbackKit

A comprehensive feedback package providing haptic and audio feedback for Flutter applications with zen-inspired design.

## Features

- **Haptic Feedback**: Multiple intensity levels (light, medium, heavy, selection)
- **Custom Haptic Patterns**: Create custom vibration patterns
- **Audio Feedback**: Zen-inspired sound effects for different interactions
- **Volume Control**: Adjustable volume levels
- **Easy Integration**: Simple API with global enable/disable switches
- **Graceful Fallbacks**: Automatic fallback to system haptics when custom vibration is unavailable

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  feedback_kit:
    path: ../packages/FeedbackKit
```

## Usage

### Haptic Feedback

```dart
import 'package:feedback_kit/feedback_kit.dart';

// Enable/disable haptic feedback
HapticService.setEnabled(true);

// Light haptic - for number buttons
await HapticService.light();

// Medium haptic - for operator buttons
await HapticService.medium();

// Heavy haptic - for equals and clear buttons
await HapticService.heavy();

// Selection haptic - for toggles and switches
await HapticService.selection();

// Custom haptic with duration and amplitude
await HapticService.custom(duration: 50, amplitude: 100);

// Pattern-based haptic
await HapticService.pattern([100, 50, 100, 50, 200]);
```

### Audio Feedback

```dart
import 'package:feedback_kit/feedback_kit.dart';

// Enable/disable audio feedback
AudioService.setEnabled(true);

// Set volume (0.0 to 1.0)
AudioService.setVolume(0.7);

// Play predefined sounds
await AudioService.playNumberSound();
await AudioService.playOperatorSound();
await AudioService.playEqualsSound();
await AudioService.playClearSound();
await AudioService.playSuccessSound();
await AudioService.playErrorSound();

// Play custom sound from assets
await AudioService.playCustomSound(
  assetPath: 'sounds/custom.mp3',
  volumeMultiplier: 0.8,
);

// Stop currently playing audio
await AudioService.stop();

// Dispose when done
await AudioService.dispose();
```

## Haptic Feedback Levels

| Method | Duration | Amplitude | Use Case |
|--------|----------|-----------|----------|
| `light()` | 10ms | 50 | Number buttons, subtle interactions |
| `medium()` | 15ms | 80 | Operator buttons, standard interactions |
| `heavy()` | 20ms | 120 | Equals, clear buttons, important actions |
| `selection()` | 8ms | 40 | Theme toggles, mode switches |
| `custom()` | 1-1000ms | 1-255 | Custom feedback patterns |

## Audio Feedback Sounds

| Method | Volume | Description |
|--------|--------|-------------|
| `playNumberSound()` | 30% | Bamboo tap - high frequency, short |
| `playOperatorSound()` | 40% | Water drop - medium frequency |
| `playEqualsSound()` | 50% | Bell - low frequency, long |
| `playClearSound()` | 40% | Wind chime |
| `playSuccessSound()` | 50% | Success notification |
| `playErrorSound()` | 50% | Error notification |

## Platform Support

- **iOS**: Full support for haptic and audio feedback
- **Android**: Full support for haptic and audio feedback
- **Web**: Audio feedback only (haptic not supported)
- **Desktop**: Audio feedback only (haptic not supported)

## Dependencies

- `vibration: ^2.0.0` - For haptic feedback
- `audioplayers: ^6.1.0` - For audio playback

## Example

See the [example](example/) directory for a complete sample application.

## License

MIT License - see LICENSE file for details

## Contributing

Contributions are welcome! Please read the contributing guidelines before submitting PRs.

## Authors

See AUTHORS file for the list of contributors.
