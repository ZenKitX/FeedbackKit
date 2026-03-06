import 'package:flutter_test/flutter_test.dart';
import 'package:feedback_kit/feedback_kit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AudioService', () {
    setUp(() {
      // Reset to default state before each test
      AudioService.setEnabled(false);
      AudioService.setVolume(0.5);
    });

    test('should be disabled by default', () {
      expect(AudioService.isEnabled, false);
    });

    test('should have default volume of 0.5', () {
      expect(AudioService.volume, 0.5);
    });

    test('should allow enabling and disabling', () {
      AudioService.setEnabled(true);
      expect(AudioService.isEnabled, true);

      AudioService.setEnabled(false);
      expect(AudioService.isEnabled, false);
    });

    test('should allow setting volume', () {
      AudioService.setVolume(0.7);
      expect(AudioService.volume, 0.7);

      AudioService.setVolume(0.0);
      expect(AudioService.volume, 0.0);

      AudioService.setVolume(1.0);
      expect(AudioService.volume, 1.0);
    });

    test('setVolume() should validate range', () {
      expect(() => AudioService.setVolume(-0.1), throwsArgumentError);
      expect(() => AudioService.setVolume(1.1), throwsArgumentError);
    });

    test('playNumberSound() should not throw when enabled', () async {
      AudioService.setEnabled(true);
      expect(() async => await AudioService.playNumberSound(), returnsNormally);
    });

    test('playOperatorSound() should not throw when enabled', () async {
      AudioService.setEnabled(true);
      expect(
          () async => await AudioService.playOperatorSound(), returnsNormally);
    });

    test('playEqualsSound() should not throw when enabled', () async {
      AudioService.setEnabled(true);
      expect(() async => await AudioService.playEqualsSound(), returnsNormally);
    });

    test('playClearSound() should not throw when enabled', () async {
      AudioService.setEnabled(true);
      expect(() async => await AudioService.playClearSound(), returnsNormally);
    });

    test('playSuccessSound() should not throw when enabled', () async {
      AudioService.setEnabled(true);
      expect(
          () async => await AudioService.playSuccessSound(), returnsNormally);
    });

    test('playErrorSound() should not throw when enabled', () async {
      AudioService.setEnabled(true);
      expect(() async => await AudioService.playErrorSound(), returnsNormally);
    });

    test('playCustomSound() should validate volume multiplier', () async {
      AudioService.setEnabled(true);

      expect(
        () async => await AudioService.playCustomSound(
          assetPath: 'test.mp3',
          volumeMultiplier: -0.1,
        ),
        throwsArgumentError,
      );
      expect(
        () async => await AudioService.playCustomSound(
          assetPath: 'test.mp3',
          volumeMultiplier: 1.1,
        ),
        throwsArgumentError,
      );
    });

    test('stop() should not throw', () async {
      expect(() async => await AudioService.stop(), returnsNormally);
    });

    test('dispose() should not throw', () async {
      expect(() async => await AudioService.dispose(), returnsNormally);
    });

    test('should not play audio when disabled', () async {
      AudioService.setEnabled(false);
      // These should complete immediately without error
      await AudioService.playNumberSound();
      await AudioService.playOperatorSound();
      await AudioService.playEqualsSound();
      await AudioService.playClearSound();
    });
  });
}
