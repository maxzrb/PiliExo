import 'package:PiliPlus/models/common/enum_with_label.dart';

enum AudioOutput implements EnumWithLabel {
  // 以 AAudio 的 50ms 软件缓冲为基准，按各后端实际配置校正蓝牙补偿。
  // OpenSL ES 为 20ms，AudioTrack 为 100ms；负值表示减少画面延后。
  opensles('OpenSL ES', -30),
  audiotrack('AudioTrack', 50),
  aaudio('AAudio', 0),
  ;

  static final defaultValue = values.map((e) => e.name).join(',');

  @override
  final String label;
  final int bluetoothVideoDelayOffsetMs;

  const AudioOutput(this.label, this.bluetoothVideoDelayOffsetMs);

  static AudioOutput fromValue(Object? value) {
    final first = value?.toString().split(',').first.trim();
    return values.firstWhere(
      (output) => output.name == first,
      orElse: () => opensles,
    );
  }
}
