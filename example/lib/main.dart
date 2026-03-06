import 'package:flutter/material.dart';
import 'package:feedback_kit/feedback_kit.dart';

void main() {
  runApp(const FeedbackKitExample());
}

class FeedbackKitExample extends StatelessWidget {
  const FeedbackKitExample({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FeedbackKit Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const FeedbackDemoPage(),
    );
  }
}

class FeedbackDemoPage extends StatefulWidget {
  const FeedbackDemoPage({super.key});

  @override
  State<FeedbackDemoPage> createState() => _FeedbackDemoPageState();
}

class _FeedbackDemoPageState extends State<FeedbackDemoPage> {
  bool _hapticEnabled = true;
  bool _audioEnabled = false;
  double _volume = 0.5;

  @override
  void initState() {
    super.initState();
    HapticService.setEnabled(_hapticEnabled);
    AudioService.setEnabled(_audioEnabled);
    AudioService.setVolume(_volume);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FeedbackKit Example'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Settings Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Settings',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text('Haptic Feedback'),
                      subtitle: const Text('Enable vibration feedback'),
                      value: _hapticEnabled,
                      onChanged: (value) {
                        setState(() {
                          _hapticEnabled = value;
                          HapticService.setEnabled(value);
                        });
                      },
                    ),
                    SwitchListTile(
                      title: const Text('Audio Feedback'),
                      subtitle: const Text('Enable sound effects'),
                      value: _audioEnabled,
                      onChanged: (value) {
                        setState(() {
                          _audioEnabled = value;
                          AudioService.setEnabled(value);
                        });
                      },
                    ),
                    const SizedBox(height: 8),
                    Text('Volume: ${(_volume * 100).toInt()}%'),
                    Slider(
                      value: _volume,
                      onChanged: (value) {
                        setState(() {
                          _volume = value;
                          AudioService.setVolume(value);
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Haptic Feedback Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Haptic Feedback',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildButton(
                      'Light',
                      'For number buttons',
                      () => HapticService.light(),
                    ),
                    _buildButton(
                      'Medium',
                      'For operator buttons',
                      () => HapticService.medium(),
                    ),
                    _buildButton(
                      'Heavy',
                      'For equals and clear',
                      () => HapticService.heavy(),
                    ),
                    _buildButton(
                      'Selection',
                      'For toggles and switches',
                      () => HapticService.selection(),
                    ),
                    _buildButton(
                      'Custom Pattern',
                      'Double tap pattern',
                      () => HapticService.pattern([100, 50, 100]),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Audio Feedback Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Audio Feedback',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildButton(
                      'Number Sound',
                      'Bamboo tap',
                      () => AudioService.playNumberSound(),
                    ),
                    _buildButton(
                      'Operator Sound',
                      'Water drop',
                      () => AudioService.playOperatorSound(),
                    ),
                    _buildButton(
                      'Equals Sound',
                      'Bell',
                      () => AudioService.playEqualsSound(),
                    ),
                    _buildButton(
                      'Clear Sound',
                      'Wind chime',
                      () => AudioService.playClearSound(),
                    ),
                    _buildButton(
                      'Success Sound',
                      'Success notification',
                      () => AudioService.playSuccessSound(),
                    ),
                    _buildButton(
                      'Error Sound',
                      'Error notification',
                      () => AudioService.playErrorSound(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String title, String subtitle, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(16.0),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(Icons.play_arrow),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    AudioService.dispose();
    super.dispose();
  }
}
