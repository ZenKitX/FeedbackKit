// ignore_for_file: avoid_print, avoid_relative_lib_imports

/// Benchmark tests for FeedbackKit.
///
/// Run with: dart run benchmark/feedback_benchmark.dart
library;

import '../lib/feedback_kit.dart';

void main() async {
  print('=== FeedbackKit Performance Benchmark ===\n');

  // Warm up
  print('Warming up...');
  for (int i = 0; i < 50; i++) {
    await HapticService.light();
  }
  print('Warm up complete.\n');

  // Run benchmarks
  await benchmarkHapticFeedback();
  await benchmarkAudioFeedback();
  await benchmarkCustomPatterns();

  print('\n=== Benchmark Complete ===');
}

Future<void> benchmarkHapticFeedback() async {
  print('--- Haptic Feedback Benchmark ---');

  // Benchmark light haptic
  final stopwatch1 = Stopwatch()..start();
  const iterations = 100;

  for (int i = 0; i < iterations; i++) {
    await HapticService.light();
    await Future.delayed(const Duration(milliseconds: 10));
  }

  stopwatch1.stop();
  final avgTime1 = stopwatch1.elapsedMicroseconds / iterations;
  print(
      '  Light haptic: ${avgTime1.toStringAsFixed(2)} μs/op ($iterations ops)');

  // Benchmark medium haptic
  final stopwatch2 = Stopwatch()..start();
  for (int i = 0; i < iterations; i++) {
    await HapticService.medium();
    await Future.delayed(const Duration(milliseconds: 10));
  }

  stopwatch2.stop();
  final avgTime2 = stopwatch2.elapsedMicroseconds / iterations;
  print(
      '  Medium haptic: ${avgTime2.toStringAsFixed(2)} μs/op ($iterations ops)');

  // Benchmark heavy haptic
  final stopwatch3 = Stopwatch()..start();
  for (int i = 0; i < iterations; i++) {
    await HapticService.heavy();
    await Future.delayed(const Duration(milliseconds: 10));
  }

  stopwatch3.stop();
  final avgTime3 = stopwatch3.elapsedMicroseconds / iterations;
  print(
      '  Heavy haptic: ${avgTime3.toStringAsFixed(2)} μs/op ($iterations ops)');
  print('');
}

Future<void> benchmarkAudioFeedback() async {
  print('--- Audio Feedback Benchmark ---');

  AudioService.setEnabled(true);
  AudioService.setVolume(0.5);

  // Benchmark number sound
  final stopwatch1 = Stopwatch()..start();
  const iterations = 50;

  for (int i = 0; i < iterations; i++) {
    await AudioService.playNumberSound();
    await Future.delayed(const Duration(milliseconds: 50));
  }

  stopwatch1.stop();
  final avgTime1 = stopwatch1.elapsedMicroseconds / iterations;
  print(
      '  Number sound: ${avgTime1.toStringAsFixed(2)} μs/op ($iterations ops)');

  // Benchmark operator sound
  final stopwatch2 = Stopwatch()..start();
  for (int i = 0; i < iterations; i++) {
    await AudioService.playOperatorSound();
    await Future.delayed(const Duration(milliseconds: 50));
  }

  stopwatch2.stop();
  final avgTime2 = stopwatch2.elapsedMicroseconds / iterations;
  print(
      '  Operator sound: ${avgTime2.toStringAsFixed(2)} μs/op ($iterations ops)');
  print('');
}

Future<void> benchmarkCustomPatterns() async {
  print('--- Custom Pattern Benchmark ---');

  final patterns = [
    [100, 50, 100],
    [50, 30, 50, 30, 50],
    [200, 100, 200, 100, 200],
  ];

  for (int i = 0; i < patterns.length; i++) {
    final pattern = patterns[i];
    final stopwatch = Stopwatch()..start();
    const iterations = 20;

    for (int j = 0; j < iterations; j++) {
      await HapticService.pattern(pattern);
      await Future.delayed(const Duration(milliseconds: 100));
    }

    stopwatch.stop();
    final avgTime = stopwatch.elapsedMicroseconds / iterations;
    print(
        '  Pattern ${i + 1} (${pattern.length} steps): ${avgTime.toStringAsFixed(2)} μs/op ($iterations ops)');
  }
  print('');
}
