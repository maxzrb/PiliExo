import 'package:PiliPlus/utils/android/launcher_icons.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:material_ui/material_ui.dart';

class HolidayTheme {
  const HolidayTheme(this.icon, this.greeting);

  // 新节日追加独立图标和启动主题，只更新这里的推荐方案。不要覆盖旧资源或更改默认入口。
  // 节日结束时停止推荐，Android 只恢复跟随默认值的图标。
  static const HolidayTheme? current = null;

  final LauncherIcon icon;
  final String greeting;

  Future<void> offer(BuildContext context) async {
    const key = SettingBoxKey.lastHolidayIcon;
    final settings = GStorage.setting;
    // 圣诞版已发布。首次加入询问机制时，也尊重此前手动切回原生图标的用户。
    if (settings.get(key, defaultValue: LauncherIcon.christmas.id) == icon.id) {
      return;
    }
    try {
      final icons = await LauncherIcons.load();
      if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) return;
      if (icons.selected != icon) {
        final preview = icons.images[icon]!;
        final replace = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            scrollable: true,
            icon: Center(
              child: ClipOval(
                child: Image.memory(
                  MediaQuery.platformBrightnessOf(dialogContext) ==
                          Brightness.dark
                      ? preview.dark
                      : preview.light,
                  width: 72,
                  height: 72,
                ),
              ),
            ),
            title: Text(greeting),
            content: Text(
              '是否替换为「${icon.label}」节日主题？\n\n'
              '当前使用「${icons.selected.label}」。仅更换应用图标和对应的启动图标，保留你的自定义配色。'
              '稍后也可以在「设置 → 外观设置 → 应用图标」中切换。',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text('保留当前主题'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: const Text('替换'),
              ),
            ],
          ),
        );
        if (replace == true) {
          if (!context.mounted) return;
          await icons.select(icon);
        }
      }
      // 返回和点遮罩也保留当前方案，同一节日的修复包不再打扰用户。
      await settings.put(key, icon.id);
    } on Exception catch (error) {
      debugPrint('节日主题处理失败：$error');
      if (context.mounted) {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          const SnackBar(content: Text('节日主题设置失败，可在外观设置中重试')),
        );
      }
    }
  }
}
