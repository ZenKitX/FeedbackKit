# FeedbackKit 架构设计

本文档描述 FeedbackKit 项目的架构设计原则和实现方案。

## 目录

1. [设计原则](#设计原则)
2. [目录结构](#目录结构)
3. [模块划分](#模块划分)
4. [反馈系统](#反馈系统)
5. [平台适配](#平台适配)
6. [扩展指南](#扩展指南)

## 设计原则

### 1. 最小依赖原则 (Minimal Dependencies)

FeedbackKit 仅依赖必要的外部包，保持轻量级。

**依赖:**

- `vibration: ^2.0.0` - 触觉反馈
- `audioplayers: ^6.1.0` - 音频播放

**优势:**

- 减少版本冲突风险
- 较小的包体积
- 更快的编译速度
- 易于维护

### 2. 单一职责原则 (Single Responsibility Principle)

每个服务只负责一个明确的功能。

**示例:**

- `HapticService` 只负责触觉反馈
- `AudioService` 只负责音频反馈

### 3. 静态服务模式 (Static Service Pattern)

使用静态方法提供全局访问点。

**优势:**

- 无需实例化
- 全局状态管理
- 简单直接的 API
- 易于集成

### 4. 优雅降级 (Graceful Degradation)

在不支持的平台上自动降级到系统默认行为。

**实现:**

- 触觉反馈在不支持自定义振动的设备上降级到系统触觉
- 音频播放失败时静默处理，不影响应用运行

### 5. 禅意设计 (Zen-Inspired Design)

音效设计遵循禅意美学原则。

**特点:**

- 自然音效（竹子、水滴、铃声、风铃）
- 分层音量控制
- 和谐的频率设计

## 目录结构

```text
lib/
├── feedback_kit.dart            # 主导出文件
└── src/                         # 源代码目录
    └── services/                # 服务模块
        ├── haptic_service.dart  # 触觉反馈服务
        └── audio_service.dart   # 音频反馈服务

test/                            # 测试目录
├── haptic_service_test.dart     # 触觉服务测试
└── audio_service_test.dart      # 音频服务测试

example/                         # 示例应用
└── lib/
    └── main.dart                # 示例代码

doc/                             # 文档目录
├── API.md                       # API 参考文档
├── ARCHITECTURE.md              # 架构设计文档
└── CODE_STYLE.md                # 代码风格指南
```

## 模块划分

### Services（服务）

提供反馈功能的核心服务。

#### HapticService

**职责:**

- 管理触觉反馈状态
- 提供多种强度的触觉反馈
- 支持自定义振动模式
- 平台适配和降级处理

**特点:**

- 静态方法，全局访问
- 支持 4 种预设强度（light, medium, heavy, selection）
- 自定义持续时间和振幅
- 模式振动支持

**API:**

```dart
static bool get isEnabled
static void setEnabled(bool enabled)
static Future<void> light()
static Future<void> medium()
static Future<void> heavy()
static Future<void> selection()
static Future<void> custom({required int duration, required int amplitude})
static Future<void> pattern(List<int> pattern)
```

#### AudioService

**职责:**

- 管理音频反馈状态
- 播放预设音效
- 音量控制
- 自定义音效支持

**特点:**

- 静态方法，全局访问
- 6 种预设音效
- 分层音量控制（全局音量 × 音效倍数）
- 支持自定义音频资源

**API:**

```dart
static bool get isEnabled
static double get volume
static void setEnabled(bool enabled)
static void setVolume(double volume)
static Future<void> playNumberSound()
static Future<void> playOperatorSound()
static Future<void> playEqualsSound()
static Future<void> playClearSound()
static Future<void> playSuccessSound()
static Future<void> playErrorSound()
static Future<void> playCustomSound({required String assetPath, double volumeMultiplier})
static Future<void> stop()
static Future<void> dispose()
```

## 反馈系统

### 触觉反馈层次

FeedbackKit 提供 4 种预设触觉强度，适用于不同的交互场景：

| 强度 | 持续时间 | 振幅 | 用途 |
| -------- | -------- | ---- | ---- |
| Light | 10ms | 50 | 数字按钮、轻微交互 |
| Medium | 15ms | 80 | 运算符按钮、标准交互 |
| Heavy | 20ms | 120 | 等号、清除按钮、重要操作 |
| Selection | 8ms | 40 | 主题切换、模式开关 |

### 触觉反馈流程

```text
用户触发
    ↓
检查是否启用
    ↓
检查设备支持
    ↓
[支持自定义振动]     [不支持]
    ↓                  ↓
使用 Vibration      使用 HapticFeedback
    ↓                  ↓
执行振动            系统触觉
```

### 音频反馈层次

FeedbackKit 提供 6 种预设音效，每种音效有不同的音量级别：

| 音效 | 音量 | 描述 | 用途 |
| ---- | ---- | ---- | ---- |
| Number | 30% | 竹子敲击声（高频短音） | 数字按钮 |
| Operator | 40% | 水滴声（中频） | 运算符按钮 |
| Equals | 50% | 铃声（低频长音） | 等号按钮 |
| Clear | 40% | 风铃声 | 清除按钮 |
| Success | 50% | 成功提示音 | 成功操作 |
| Error | 50% | 错误提示音 | 错误状态 |

### 音频反馈流程

```text
用户触发
    ↓
检查是否启用
    ↓
计算最终音量
(全局音量 × 音效倍数)
    ↓
设置播放器音量
    ↓
播放音频
    ↓
[成功]    [失败]
    ↓        ↓
正常播放  静默失败
```

### 音量控制策略

FeedbackKit 使用两级音量控制：

1. **全局音量** (0.0-1.0): 用户可调节的主音量
2. **音效倍数** (0.0-1.0): 每个音效的相对音量

**最终音量 = 全局音量 × 音效倍数**

**示例:**

```dart
// 全局音量设置为 0.7
AudioService.setVolume(0.7);

// 播放数字音效（倍数 0.3）
// 最终音量 = 0.7 × 0.3 = 0.21 (21%)
await AudioService.playNumberSound();

// 播放等号音效（倍数 0.5）
// 最终音量 = 0.7 × 0.5 = 0.35 (35%)
await AudioService.playEqualsSound();
```

## 平台适配

### 触觉反馈平台支持

| 平台 | 自定义振动 | 系统触觉 | 实现方式 |
| ---- | ---------- | -------- | -------- |
| iOS | ✅ | ✅ | Vibration + HapticFeedback |
| Android | ✅ | ✅ | Vibration + HapticFeedback |
| Web | ❌ | ❌ | 无操作 |
| macOS | ❌ | ❌ | 无操作 |
| Windows | ❌ | ❌ | 无操作 |
| Linux | ❌ | ❌ | 无操作 |

### 音频反馈平台支持

| 平台 | 支持 | 实现方式 |
| ---- | ---- | -------- |
| iOS | ✅ | AudioPlayers |
| Android | ✅ | AudioPlayers |
| Web | ✅ | AudioPlayers (Web) |
| macOS | ✅ | AudioPlayers |
| Windows | ✅ | AudioPlayers |
| Linux | ✅ | AudioPlayers |

### 平台适配策略

#### 触觉反馈适配

```dart
static Future<void> light() async {
  if (!_isEnabled) return;

  try {
    // 尝试使用自定义振动
    bool? hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      await Vibration.vibrate(duration: 10, amplitude: 50);
    } else {
      // 降级到系统触觉
      await HapticFeedback.lightImpact();
    }
  } catch (e) {
    // 异常时降级到系统触觉
    await HapticFeedback.lightImpact();
  }
}
```

#### 音频反馈适配

```dart
static Future<void> playNumberSound() async {
  if (!_isEnabled) return;

  try {
    await _player.setVolume(_volume * 0.3);
    // 播放音频文件
    // await _player.play(AssetSource('sounds/bamboo_tap.mp3'));
  } catch (e) {
    // 静默失败，不影响应用运行
  }
}
```

## 扩展指南

### 添加新的触觉反馈模式

按照以下步骤添加新的触觉反馈：

#### 1. 在 HapticService 中添加方法

```dart
/// 超重触觉反馈 - 用于关键操作确认
///
/// Duration: 30ms, Amplitude: 180 (extra heavy)
static Future<void> extraHeavy() async {
  if (!_isEnabled) return;

  try {
    bool? hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      await Vibration.vibrate(duration: 30, amplitude: 180);
    } else {
      await HapticFeedback.heavyImpact();
    }
  } catch (e) {
    await HapticFeedback.heavyImpact();
  }
}
```

#### 2. 添加测试

在 `test/haptic_service_test.dart` 中添加：

```dart
test('extraHeavy 应该执行超重触觉反馈', () async {
  HapticService.setEnabled(true);
  await HapticService.extraHeavy();
  // 验证调用
});
```

#### 3. 更新文档

在 `doc/API.md` 中添加方法说明。

### 添加新的音效

按照以下步骤添加新的音效：

#### 1. 准备音频文件

将音频文件放置在 `assets/sounds/` 目录：

```text
assets/
└── sounds/
    └── new_sound.mp3
```

#### 2. 在 AudioService 中添加方法

```dart
/// 播放新音效
///
/// Volume: 45% 全局音量
static Future<void> playNewSound() async {
  if (!_isEnabled) return;

  try {
    await _player.setVolume(_volume * 0.45);
    await _player.play(AssetSource('sounds/new_sound.mp3'));
  } catch (e) {
    // 静默失败
  }
}
```

#### 3. 更新 pubspec.yaml

```yaml
flutter:
  assets:
    - assets/sounds/new_sound.mp3
```

#### 4. 添加测试

在 `test/audio_service_test.dart` 中添加：

```dart
test('playNewSound 应该播放新音效', () async {
  AudioService.setEnabled(true);
  await AudioService.playNewSound();
  // 验证调用
});
```

#### 5. 更新文档

在 `doc/API.md` 和 `README.md` 中添加音效说明。

### 自定义音效集

创建自定义音效集的步骤：

#### 1. 创建音效管理类

```dart
class CustomSoundSet {
  static const String buttonTap = 'sounds/custom/button_tap.mp3';
  static const String success = 'sounds/custom/success.mp3';
  static const String error = 'sounds/custom/error.mp3';

  static Future<void> playButtonTap() async {
    await AudioService.playCustomSound(
      assetPath: buttonTap,
      volumeMultiplier: 0.3,
    );
  }

  static Future<void> playSuccess() async {
    await AudioService.playCustomSound(
      assetPath: success,
      volumeMultiplier: 0.5,
    );
  }

  static Future<void> playError() async {
    await AudioService.playCustomSound(
      assetPath: error,
      volumeMultiplier: 0.5,
    );
  }
}
```

#### 2. 使用自定义音效集

```dart
// 初始化
AudioService.setEnabled(true);
AudioService.setVolume(0.7);

// 使用自定义音效
await CustomSoundSet.playButtonTap();
await CustomSoundSet.playSuccess();
```

## 设计模式

### 单例模式 (Singleton Pattern)

服务使用静态成员实现单例：

- 全局唯一的状态管理
- 无需实例化
- 简化 API 调用

### 策略模式 (Strategy Pattern)

平台适配使用策略模式：

- 不同平台使用不同的实现策略
- 运行时选择合适的策略
- 优雅降级处理

### 模板方法模式 (Template Method Pattern)

触觉反馈方法使用模板：

```dart
static Future<void> _performHaptic({
  required int duration,
  required int amplitude,
  required Future<void> Function() fallback,
}) async {
  if (!_isEnabled) return;

  try {
    bool? hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      await Vibration.vibrate(duration: duration, amplitude: amplitude);
    } else {
      await fallback();
    }
  } catch (e) {
    await fallback();
  }
}
```

## 性能优化

### 1. 静默失败

音频播放失败时不抛出异常，避免影响应用运行：

```dart
try {
  await _player.play(AssetSource(assetPath));
} catch (e) {
  // 静默失败
}
```

### 2. 状态检查

在执行操作前检查启用状态，避免不必要的调用：

```dart
if (!_isEnabled) return;
```

### 3. 资源复用

使用单一的 AudioPlayer 实例，避免重复创建：

```dart
static final AudioPlayer _player = AudioPlayer();
```

### 4. 异步执行

所有反馈操作都是异步的，不阻塞主线程：

```dart
static Future<void> light() async {
  // 异步执行
}
```

## 最佳实践

### 1. 合理使用反馈

```dart
// ✅ 好的做法 - 为重要操作提供反馈
onPressed: () async {
  await HapticService.heavy();
  await AudioService.playEqualsSound();
  calculate();
}

// ❌ 不好的做法 - 过度使用反馈
onHover: () async {
  await HapticService.light(); // 悬停不需要触觉
}
```

### 2. 提供用户控制

```dart
// ✅ 好的做法 - 允许用户控制反馈
class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          title: Text('Haptic Feedback'),
          value: HapticService.isEnabled,
          onChanged: HapticService.setEnabled,
        ),
        SwitchListTile(
          title: Text('Audio Feedback'),
          value: AudioService.isEnabled,
          onChanged: AudioService.setEnabled,
        ),
      ],
    );
  }
}
```

### 3. 适当的音量设置

```dart
// ✅ 好的做法 - 合理的默认音量
AudioService.setVolume(0.5); // 50% 音量

// ❌ 不好的做法 - 过大的音量
AudioService.setVolume(1.0); // 100% 可能太大
```

### 4. 资源清理

```dart
// ✅ 好的做法 - 应用关闭时清理资源
@override
void dispose() {
  AudioService.dispose();
  super.dispose();
}
```

## 总结

FeedbackKit 的架构设计遵循以下原则：

1. **最小依赖**：仅依赖必要的外部包
2. **简单 API**：静态方法，全局访问
3. **优雅降级**：平台适配和错误处理
4. **禅意设计**：自然和谐的音效
5. **用户控制**：提供完整的开关和设置

这种设计为项目的长期发展和维护奠定了坚实的基础。

---

**文档版本**: 1.0  
**更新日期**: 2026-03-07  
**作者**: ZenKitX Team
