import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

enum LauncherIcon {
  original('Original', '原生'),
  christmas('Christmas', '圣诞特别版');

  const LauncherIcon(this.id, this.label);

  final String id;
  final String label;
}

typedef IconImages = ({Uint8List light, Uint8List dark});

class LauncherIcons {
  LauncherIcons._(this.selected, this.images);

  static const _channel = MethodChannel('com.maxzrb.piliexo/launcher_icon');

  final LauncherIcon selected;
  final Map<LauncherIcon, IconImages> images;

  // 动态页和关于页共用一次读取，系统亮暗变化只切换已取回的图片。
  static ValueNotifier<Future<IconImages>>? _active;
  static ValueListenable<Future<IconImages>> get active =>
      _active ??= ValueNotifier(
        load(currentOnly: true).then((icons) => icons.images[icons.selected]!),
      );

  static Future<LauncherIcons> load({bool currentOnly = false}) async {
    final data = await _channel.invokeMapMethod<String, Object?>(
      'images',
      currentOnly,
    );
    final selected = LauncherIcon.values
        .where((icon) => icon.id == data?['selected'])
        .firstOrNull;
    if (selected == null) throw const FormatException('未知的桌面图标');
    final images = <LauncherIcon, IconImages>{};
    for (final icon in LauncherIcon.values) {
      if (currentOnly && icon != selected) continue;
      if (data![icon.id] case [Uint8List light, Uint8List dark]) {
        images[icon] = (light: light, dark: dark);
      } else {
        throw const FormatException('缺少亮暗图标');
      }
    }
    if (!currentOnly) _active?.value = SynchronousFuture(images[selected]!);
    return LauncherIcons._(selected, images);
  }

  // 以包管理器的实际入口为准，避免应用偏好和桌面状态不一致。
  Future<LauncherIcons> select(LauncherIcon icon) async {
    final id = await _channel.invokeMethod<String>('select', icon.id);
    if (id != icon.id) throw const FormatException('桌面图标未切换');
    _active?.value = SynchronousFuture(images[icon]!);
    return LauncherIcons._(icon, images);
  }
}
