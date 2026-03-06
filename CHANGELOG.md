# Changelog

All notable changes to FeedbackKit will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-03-06

### Added
- Initial release of FeedbackKit
- HapticService with multiple intensity levels (light, medium, heavy, selection)
- Custom haptic feedback with duration and amplitude control
- Pattern-based haptic feedback
- AudioService with zen-inspired sound effects
- Volume control for audio feedback
- Predefined sounds: number, operator, equals, clear, success, error
- Custom audio playback from assets
- Global enable/disable switches for haptic and audio
- Graceful fallbacks to system haptics
- Comprehensive documentation and examples

### Features
- Zero external dependencies except vibration and audioplayers
- Simple, intuitive API
- Platform-aware implementations
- Memory-efficient audio player management
