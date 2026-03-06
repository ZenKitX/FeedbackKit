# FeedbackKit API 参考文档

本文档提供 FeedbackKit 的完整 API 参考。

## 目录

- [HapticService](#hapticservice)
- [AudioService](#audioservice)

---

## HapticService

触觉反馈服务，提供多种强度的触觉反馈和自定义振动模式。

### 静态属性

#### isEnabled

```dart
static bool get isEnabled
```

获取触觉反馈是否已启用。

**返回值:** `true` 表示已启用，`false` 表示已禁用

**示例:**

```dart
if (HapticService.isEnabled) {
  print('Haptic feedback is enabled');
}
```

### 静态方法

#### setEnabled

```dart
static void setEnabled(bool enabled)
```

启用或禁用触觉反馈。

**参数:**

- `enabled`: true 启用，false 禁用

**示例:**

```dart
HapticService.setEnabled(true);
```

#### light

```dart
static Future<void> light()
```

轻触觉反馈（10ms，振幅50）。

**用途:** 数字按钮、轻微交互

**示例:**

```dart
await HapticService.light();
```

#### medium

```dart
static Future<void> medium()
```

中等触觉反馈（15ms，振幅80）。

**用途:** 运算符按钮、标准交互

**示例:**

```dart
await HapticService.medium();
```

#### heavy

```dart
static Future<void> heavy()
```

重触觉反馈（20ms，振幅120）。

**用途:** 等号、清除按钮、重要操作

**示例:**

```dart
await HapticService.heavy();
```

#### selection

```dart
static Future<void> selection()
```

选择触觉反馈（8ms，振幅40）。

**用途:** 主题切换、模式开关

**示例:**

```dart
await HapticService.selection();
```

#### custom

```dart
static Future<void> custom({
  required int duration,
  required int amplitude,
})
```

自定义触觉反馈。

**参数:**

- `duration`: 持续时间（1-1000ms）
- `amplitude`: 振幅（1-255）

**示例:**

```dart
await HapticService.custom(
  duration: 50,
  amplitude: 100,
);
```

#### pattern

```dart
static Future<void> pattern(List<int> pattern)
```

模式触觉反馈。

**参数:**

- `pattern`: 振动模式（毫秒数组）

**示例:**

```dart
await HapticService.pattern([100, 50, 100, 50, 200]);
```

---

## AudioService

音频反馈服务，提供禅意风格的音效。

### 静态属性

#### isEnabled

```dart
static bool get isEnabled
```

获取音频反馈是否已启用。

**返回值:** `true` 表示已启用，`false` 表示已禁用

**示例:**

```dart
if (AudioService.isEnabled) {
  print('Audio feedback is enabled');
}
```

#### volume

```dart
static double get volume
```

获取当前音量级别。

**返回值:** 音量值（0.0-1.0）

**示例:**

```dart
double currentVolume = AudioService.volume;
```

### 静态方法

#### setEnabled

```dart
static void setEnabled(bool enabled)
```

启用或禁用音频反馈。

**参数:**

- `enabled`: true 启用，false 禁用

**示例:**

```dart
AudioService.setEnabled(true);
```

#### setVolume

```dart
static void setVolume(double volume)
```

设置音量。

**参数:**

- `volume`: 音量（0.0-1.0）

**异常:**

- `ArgumentError`: 如果音量不在 0.0-1.0 范围内

**示例:**

```dart
AudioService.setVolume(0.7);
```

#### playNumberSound

```dart
static Future<void> playNumberSound()
```

播放数字按钮音效（竹子敲击声，高频短音）。

**音量:** 30% 全局音量

**示例:**

```dart
await AudioService.playNumberSound();
```

#### playOperatorSound

```dart
static Future<void> playOperatorSound()
```

播放运算符按钮音效（水滴声，中频）。

**音量:** 40% 全局音量

**示例:**

```dart
await AudioService.playOperatorSound();
```

#### playEqualsSound

```dart
static Future<void> playEqualsSound()
```

播放等号按钮音效（铃声，低频长音）。

**音量:** 50% 全局音量

**示例:**

```dart
await AudioService.playEqualsSound();
```

#### playClearSound

```dart
static Future<void> playClearSound()
```

播放清除按钮音效（风铃声）。

**音量:** 40% 全局音量

**示例:**

```dart
await AudioService.playClearSound();
```

#### playSuccessSound

```dart
static Future<void> playSuccessSound()
```

播放成功音效。

**音量:** 50% 全局音量

**示例:**

```dart
await AudioService.playSuccessSound();
```

#### playErrorSound

```dart
static Future<void> playErrorSound()
```

播放错误音效。

**音量:** 50% 全局音量

**示例:**

```dart
await AudioService.playErrorSound();
```

#### playCustomSound

```dart
static Future<void> playCustomSound({
  required String assetPath,
  double volumeMultiplier = 1.0,
})
```

播放自定义音效。

**参数:**

- `assetPath`: 音频文件路径
- `volumeMultiplier`: 音量倍数（0.0-1.0），应用于全局音量

**异常:**

- `ArgumentError`: 如果音量倍数不在 0.0-1.0 范围内

**示例:**

```dart
await AudioService.playCustomSound(
  assetPath: 'sounds/custom.mp3',
  volumeMultiplier: 0.8,
);
```

#### stop

```dart
static Future<void> stop()
```

停止当前播放的音频。

**示例:**

```dart
await AudioService.stop();
```

#### dispose

```dart
static Future<void> dispose()
```

释放音频播放器资源。

**注意:** 在应用关闭或不再需要音频时调用此方法。

**示例:**

```dart
await AudioService.dispose();
```

---

## 使用示例

### 完整示例

```dart
import 'package:flutter/material.dart';
import 'package:feedback_kit/feedback_kit.dart';

class CalculatorButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final ButtonType type;

  const CalculatorButton({
    required this.label,
    required this.onPressed,
    this.type = ButtonType.number,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        // 触觉反馈
        switch (type) {
          case ButtonType.number:
            await HapticService.light();
            await AudioService.playNumberSound();
            break;
          case ButtonType.operator:
            await HapticService.medium();
            await AudioService.playOperatorSound();
            break;
          case ButtonType.equals:
            await HapticService.heavy();
            await AudioService.playEqualsSound();
            break;
          case ButtonType.clear:
            await HapticService.heavy();
            await AudioService.playClearSound();
            break;
        }
        
        onPressed();
      },
      child: Text(label),
    );
  }
}

enum ButtonType {
  number,
  operator,
  equals,
  clear,
}
```

### 初始化

```dart
void main() {
  // 启用反馈
  HapticService.setEnabled(true);
  AudioService.setEnabled(true);
  AudioService.setVolume(0.7);
  
  runApp(MyApp());
}
```

### 设置页面

```dart
class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _hapticEnabled = HapticService.isEnabled;
  bool _audioEnabled = AudioService.isEnabled;
  double _volume = AudioService.volume;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('Haptic Feedback'),
            value: _hapticEnabled,
            onChanged: (value) {
              setState(() {
                _hapticEnabled = value;
                HapticService.setEnabled(value);
              });
            },
          ),
          SwitchListTile(
            title: Text('Audio Feedback'),
            value: _audioEnabled,
            onChanged: (value) {
              setState(() {
                _audioEnabled = value;
                AudioService.setEnabled(value);
              });
            },
          ),
          ListTile(
            title: Text('Volume'),
            subtitle: Slider(
              value: _volume,
              onChanged: (value) {
                setState(() {
                  _volume = value;
                  AudioService.setVolume(value);
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## 平台支持

| 平台 | 触觉反馈 | 音频反馈 |
| ------ | -------- | -------- |
| iOS | ✅ | ✅ |
| Android | ✅ | ✅ |
| Web | ❌ | ✅ |
| macOS | ❌ | ✅ |
| Windows | ❌ | ✅ |
| Linux | ❌ | ✅ |

---

**文档版本**: 1.0  
**更新日期**: 2026-03-07  
**作者**: ZenKitX Team
