# FeedbackKit 代码风格指南

本文档定义了 FeedbackKit 项目的代码风格规范。

## 基本原则

1. **一致性**: 保持代码风格一致
2. **可读性**: 代码应该易于理解
3. **简洁性**: 避免不必要的复杂性
4. **可维护性**: 便于后续维护和扩展

## 命名规范

### 文件命名

- 使用 `snake_case`（小写下划线）
- 文件名应该描述其内容

```dart
// 好的示例
haptic_service.dart
audio_service.dart
feedback_kit.dart

// 不好的示例
HapticService.dart
audioService.dart
FeedbackKit.dart
```

### 类命名

- 使用 `PascalCase`（大驼峰）
- 类名应该是名词或名词短语

```dart
// 好的示例
class HapticService {}
class AudioService {}

// 不好的示例
class hapticService {}
class audio_service {}
class Haptic {}
```

### 变量和方法命名

- 使用 `camelCase`（小驼峰）
- 变量名应该是名词
- 方法名应该是动词或动词短语
- 布尔变量使用 `is`、`has`、`can` 等前缀

```dart
// 好的示例
final isEnabled = true;
final hasVibrator = false;
final volume = 0.5;

Future<void> playSound() async {}
void setEnabled(bool enabled) {}

// 不好的示例
final Enabled = true;
final vibrator = false;

Future<void> sound() async {}
void enable(bool enabled) {}
```

### 常量命名

- 使用 `lowerCamelCase`
- 编译时常量使用 `const`

```dart
// 好的示例
const defaultVolume = 0.5;
const maxAmplitude = 255;
const minDuration = 1;

// 不好的示例
const DEFAULT_VOLUME = 0.5;
const MAX_AMPLITUDE = 255;
```

## 代码格式

### 缩进

- 使用 2 个空格缩进
- 不使用 Tab

### 行长度

- 每行最多 80 个字符
- 超过时适当换行

```dart
// 好的示例
await AudioService.playCustomSound(
  assetPath: 'sounds/custom.mp3',
  volumeMultiplier: 0.8,
);

// 不好的示例
await AudioService.playCustomSound(assetPath: 'sounds/custom.mp3', volumeMultiplier: 0.8);
```

### 尾随逗号

- 多行参数列表使用尾随逗号
- 有助于格式化和 diff

```dart
// 好的示例
await HapticService.custom(
  duration: 50,
  amplitude: 100,
);

// 不好的示例
await HapticService.custom(
  duration: 50,
  amplitude: 100
);
```

### 空行

- 类成员之间使用一个空行
- 逻辑块之间使用一个空行
- 不要有多个连续空行

```dart
class AudioService {
  static final AudioPlayer _player = AudioPlayer();
  static bool _isEnabled = false;

  static bool get isEnabled => _isEnabled;

  static void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }

  static Future<void> playSound() async {
    // 实现
  }
}
```

## 类型注解

### 公共 API

- 必须显式声明返回类型
- 必须显式声明参数类型

```dart
// 好的示例
static Future<void> playCustomSound({
  required String assetPath,
  double volumeMultiplier = 1.0,
}) async {
  // 实现
}

// 不好的示例
static playCustomSound({assetPath, volumeMultiplier = 1.0}) async {
  // 实现
}
```

### 局部变量

- 可以省略类型（使用类型推断）
- 复杂类型建议显式声明

```dart
// 好的示例
final hasVibrator = await Vibration.hasVibrator();
final volume = AudioService.volume;

// 也可以
final bool? hasVibrator = await Vibration.hasVibrator();
final double volume = AudioService.volume;
```

## 文档注释

### 公共 API

- 所有公共类、方法、属性必须有文档注释
- 使用 `///` 三斜线注释
- 第一行是简短描述（一句话）
- 详细说明另起段落
- 包含使用示例

```dart
/// 触觉反馈服务。
///
/// 提供多种强度的触觉反馈和自定义振动模式。
///
/// ## 使用示例
///
/// ```dart
/// HapticService.setEnabled(true);
/// await HapticService.light();
/// ```
class HapticService {
  /// 轻触觉反馈 - 用于数字按钮和轻微交互。
  ///
  /// Duration: 10ms, Amplitude: 50 (light)
  ///
  /// 在不支持自定义振动的设备上，会降级到系统轻触觉。
  static Future<void> light() async {
    // 实现
  }
}
```

### 私有成员

- 复杂逻辑使用行内注释
- 使用 `//` 双斜线注释

```dart
static Future<void> _performHaptic(int duration, int amplitude) async {
  // 检查设备是否支持自定义振动
  final hasVibrator = await Vibration.hasVibrator();
  
  if (hasVibrator == true) {
    // 使用自定义振动
    await Vibration.vibrate(duration: duration, amplitude: amplitude);
  } else {
    // 降级到系统触觉
    await HapticFeedback.lightImpact();
  }
}
```

## 最佳实践

### 使用 static

- 服务类使用静态成员
- 提供全局访问点

```dart
// 好的示例
class HapticService {
  static bool _isEnabled = true;
  
  static bool get isEnabled => _isEnabled;
  
  static void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }
}

// 不好的示例
class HapticService {
  bool isEnabled = true;
  
  void setEnabled(bool enabled) {
    this.isEnabled = enabled;
  }
}
```

### 使用 final

- 不可变变量使用 `final`
- 优先使用 `final` 而不是 `var`

```dart
// 好的示例
final hasVibrator = await Vibration.hasVibrator();
final volume = AudioService.volume;

// 不好的示例
var hasVibrator = await Vibration.hasVibrator();
var volume = AudioService.volume;
```

### 避免 null

- 使用非空类型
- 必要时使用 `?` 标记可空类型
- 使用 `required` 标记必需参数

```dart
// 好的示例
static Future<void> playCustomSound({
  required String assetPath,
  double volumeMultiplier = 1.0,
}) async {
  // 实现
}

// 不好的示例
static Future<void> playCustomSound({
  String? assetPath,
  double? volumeMultiplier,
}) async {
  // 实现
}
```

### 使用命名参数

- 多个参数时使用命名参数
- 提高可读性

```dart
// 好的示例
await HapticService.custom(
  duration: 50,
  amplitude: 100,
);

await AudioService.playCustomSound(
  assetPath: 'sounds/custom.mp3',
  volumeMultiplier: 0.8,
);

// 不好的示例
await HapticService.custom(50, 100);
await AudioService.playCustomSound('sounds/custom.mp3', 0.8);
```

### 错误处理

- 使用异常处理错误情况
- 提供有意义的错误信息
- 文档中说明可能抛出的异常

```dart
/// 设置音量级别。
///
/// 参数:
/// - [volume]: 音量值（0.0-1.0）
///
/// 抛出 [ArgumentError] 如果音量不在有效范围内。
static void setVolume(double volume) {
  if (volume < 0.0 || volume > 1.0) {
    throw ArgumentError('Volume must be between 0.0 and 1.0');
  }
  _volume = volume;
}
```

### 静默失败

- 音频和触觉操作失败时静默处理
- 不影响应用正常运行

```dart
// 好的做法
static Future<void> playSound() async {
  if (!_isEnabled) return;

  try {
    await _player.play(AssetSource('sounds/sound.mp3'));
  } catch (e) {
    // 静默失败，不抛出异常
  }
}

// 不好的做法
static Future<void> playSound() async {
  if (!_isEnabled) return;

  await _player.play(AssetSource('sounds/sound.mp3'));
  // 可能导致应用崩溃
}
```

## 测试风格

### 测试命名

- 使用描述性的测试名称
- 说明测试的内容和期望

```dart
test('setEnabled 应该正确设置触觉反馈状态', () {
  HapticService.setEnabled(true);
  expect(HapticService.isEnabled, true);
  
  HapticService.setEnabled(false);
  expect(HapticService.isEnabled, false);
});
```

### 测试组织

- 使用 `group` 组织相关测试
- 使用 `setUp` 和 `tearDown` 管理测试状态

```dart
group('HapticService', () {
  setUp(() {
    HapticService.setEnabled(true);
  });

  group('预设强度', () {
    test('light 应该执行轻触觉反馈', () async {
      await HapticService.light();
      // 验证调用
    });

    test('medium 应该执行中等触觉反馈', () async {
      await HapticService.medium();
      // 验证调用
    });

    test('heavy 应该执行重触觉反馈', () async {
      await HapticService.heavy();
      // 验证调用
    });
  });

  group('自定义反馈', () {
    test('custom 应该接受有效的参数', () async {
      await HapticService.custom(duration: 50, amplitude: 100);
      // 验证调用
    });

    test('custom 应该拒绝无效的持续时间', () {
      expect(
        () => HapticService.custom(duration: 0, amplitude: 100),
        throwsArgumentError,
      );
    });
  });
});
```

### 测试覆盖

- 测试正常情况
- 测试边界情况
- 测试错误情况

```dart
group('AudioService.setVolume', () {
  test('应该接受有效的音量值', () {
    AudioService.setVolume(0.5);
    expect(AudioService.volume, 0.5);
  });

  test('应该接受边界值 0.0', () {
    AudioService.setVolume(0.0);
    expect(AudioService.volume, 0.0);
  });

  test('应该接受边界值 1.0', () {
    AudioService.setVolume(1.0);
    expect(AudioService.volume, 1.0);
  });

  test('应该拒绝负数', () {
    expect(
      () => AudioService.setVolume(-0.1),
      throwsArgumentError,
    );
  });

  test('应该拒绝大于 1.0 的值', () {
    expect(
      () => AudioService.setVolume(1.1),
      throwsArgumentError,
    );
  });
});
```

## 服务类规范

### 基本结构

```dart
/// 服务类文档注释。
class ServiceName {
  // 私有静态成员
  static bool _isEnabled = true;
  static double _value = 0.5;

  // 公共 getter
  static bool get isEnabled => _isEnabled;
  static double get value => _value;

  // 公共 setter 方法
  static void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }

  static void setValue(double value) {
    if (value < 0.0 || value > 1.0) {
      throw ArgumentError('Value must be between 0.0 and 1.0');
    }
    _value = value;
  }

  // 公共操作方法
  static Future<void> performAction() async {
    if (!_isEnabled) return;

    try {
      // 执行操作
    } catch (e) {
      // 静默失败
    }
  }

  // 私有辅助方法
  static Future<void> _helperMethod() async {
    // 实现
  }
}
```

### 触觉服务模板

```dart
/// 触觉反馈方法模板。
static Future<void> methodName() async {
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
```

### 音频服务模板

```dart
/// 音频播放方法模板。
static Future<void> playMethodName() async {
  if (!_isEnabled) return;

  try {
    await _player.setVolume(_volume * 0.5);
    await _player.play(AssetSource('sounds/sound.mp3'));
  } catch (e) {
    // 静默失败
  }
}
```

## 工具

### 格式化

```bash
# 格式化所有文件
dart format .

# 检查格式（不修改）
dart format --output=none --set-exit-if-changed .
```

### 分析

```bash
# 运行代码分析
flutter analyze

# 修复可自动修复的问题
dart fix --apply
```

### 测试

```bash
# 运行所有测试
flutter test

# 运行特定测试
flutter test test/haptic_service_test.dart

# 生成覆盖率报告
flutter test --coverage
```

## 提交规范

### 提交信息格式

```text
<type>(<scope>): <subject>

<body>

<footer>
```

### 类型 (type)

- `feat`: 新功能
- `fix`: 修复 bug
- `docs`: 文档更新
- `style`: 代码格式（不影响功能）
- `refactor`: 重构
- `test`: 测试相关
- `chore`: 构建或辅助工具

### 示例

```text
feat(haptic): 添加 extraHeavy 触觉反馈

为关键操作确认添加超重触觉反馈支持。

Duration: 30ms, Amplitude: 180
```

```text
fix(audio): 修复音量设置边界检查

修复 setVolume 方法未正确验证边界值的问题。

Closes #123
```

---

遵循这些规范将帮助保持代码库的一致性和可维护性。

**文档版本**: 1.0  
**更新日期**: 2026-03-07  
**作者**: ZenKitX Team
