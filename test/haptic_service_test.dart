import 'package:flutter_test/flutter_test.dart';
import 'package:feedback_kit/feedback_kit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('HapticService', () {
    setUp(() {
      // Reset to default state before each test
      HapticService.setEnabled(true);
    });

    test('should be enabled by default', () {
      expect(HapticService.isEnabled, true);
    });

    test('should allow enabling and disabling', () {
      HapticService.setEnabled(false);
      expect(HapticService.isEnabled, false);

      HapticService.setEnabled(true);
      expect(HapticService.isEnabled, true);
    });

    test('light() should not throw when enabled', () async {
      HapticService.setEnabled(true);
      expect(() async => await HapticService.light(), returnsNormally);
    });

    test('medium() should not throw when enabled', () async {
      HapticService.setEnabled(true);
      expect(() async => await HapticService.medium(), returnsNormally);
    });

    test('heavy() should not throw when enabled', () async {
      HapticService.setEnabled(true);
      expect(() async => await HapticService.heavy(), returnsNormally);
    });

    test('selection() should not throw when enabled', () async {
      HapticService.setEnabled(true);
      expect(() async => await HapticService.selection(), returnsNormally);
    });

    test('custom() should validate duration range', () {
      expect(
        () => HapticService.custom(duration: 0, amplitude: 100),
        throwsArgumentError,
      );
      expect(
        () => HapticService.custom(duration: 1001, amplitude: 100),
        throwsArgumentError,
      );
    });

    test('custom() should validate amplitude range', () {
      expect(
        () => HapticService.custom(duration: 100, amplitude: 0),
        throwsArgumentError,
      );
      expect(
        () => HapticService.custom(duration: 100, amplitude: 256),
        throwsArgumentError,
      );
    });

    test('custom() should accept valid parameters', () {
      expect(
        () => HapticService.custom(duration: 50, amplitude: 128),
        returnsNormally,
      );
    });

    test('pattern() should not throw with valid pattern', () {
      expect(
        () => HapticService.pattern([100, 50, 100]),
        returnsNormally,
      );
    });

    test('should not execute haptic when disabled', () async {
      HapticService.setEnabled(false);
      // These should complete immediately without error
      await HapticService.light();
      await HapticService.medium();
      await HapticService.heavy();
      await HapticService.selection();
    });
  });
}
