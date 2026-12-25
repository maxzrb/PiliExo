import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/utils/android/launcher_icons.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:material_ui/material_ui.dart';

class AppIconSettingPage extends StatefulWidget {
  const AppIconSettingPage({super.key});

  @override
  State<AppIconSettingPage> createState() => _AppIconSettingPageState();
}

class _AppIconSettingPageState extends State<AppIconSettingPage> {
  LauncherIcons? _icons;
  LauncherIcon? _pending;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final icons = await LauncherIcons.load();
      if (mounted) setState(() => _icons = icons);
    } on Exception {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _select(LauncherIcon icon) async {
    if (_pending != null || icon == _icons?.selected) return;
    setState(() {
      _pending = icon;
      _failed = false;
    });
    try {
      final icons = await _icons!.select(icon);
      if (mounted) setState(() => _icons = icons);
    } on Exception {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _pending = null);
    }
  }

  @override
  Widget build(BuildContext context) => SimpleScaffold(
    appBar: AppBar(title: const Text('应用图标')),
    body: SafeArea(
      top: false,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: _body(context),
        ),
      ),
    ),
  );

  Widget _body(BuildContext context) {
    final icons = _icons;
    if (icons == null) {
      return Center(
        child: _failed
            ? TextButton.icon(
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('图标加载失败，点击重试'),
                onPressed: () {
                  setState(() => _failed = false);
                  _load();
                },
              )
            : const CircularProgressIndicator(),
      );
    }
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 24,
              runSpacing: 8,
              children: [
                for (final (symbol, text) in const [
                  (Icons.light_mode_outlined, '左侧亮色'),
                  (Icons.dark_mode_outlined, '右侧暗色'),
                ])
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(symbol, size: 18, color: colors.primary),
                      const SizedBox(width: 6),
                      Text(text, style: theme.textTheme.labelLarge),
                    ],
                  ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverMasonryGrid.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childCount: LauncherIcon.values.length,
            itemBuilder: (context, index) {
              final icon = LauncherIcon.values[index];
              return _IconCard(
                icon: icon,
                images: icons.images[icon]!,
                selected: icon == icons.selected,
                pending: icon == _pending,
                onTap: _pending == null ? () => _select(icon) : null,
              );
            },
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_failed)
                  Text(
                    '图标切换失败，请重新选择',
                    style: TextStyle(color: colors.error),
                  ),
                Text(
                  '图标跟随系统亮暗模式，部分桌面可能延迟刷新或自动着色。',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _IconCard extends StatelessWidget {
  const _IconCard({
    required this.icon,
    required this.images,
    required this.selected,
    required this.pending,
    required this.onTap,
  });

  final LauncherIcon icon;
  final IconImages images;
  final bool selected;
  final bool pending;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    const radius = BorderRadius.all(Radius.circular(24));
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected
            ? colors.surfaceContainerLowest
            : colors.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: selected
              ? BorderSide(width: 2, color: colors.primary)
              : BorderSide(color: colors.outlineVariant),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 20, 14, 16),
            child: Column(
              children: [
                FractionallySizedBox(
                  widthFactor: 0.85,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        for (final light in const [true, false])
                          ClipRect(
                            clipper: _HalfIcon(light),
                            child: Image.memory(
                              light ? images.light : images.dark,
                              excludeFromSemantics: true,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        icon.label,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: selected ? colors.primary : colors.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    if (pending)
                      const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    else
                      Icon(
                        selected
                            ? Icons.check_circle_rounded
                            : Icons.circle_outlined,
                        size: 20,
                        color: selected
                            ? colors.primary
                            : colors.outlineVariant,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 两张图使用相同尺寸和中心点，仅裁掉各自的另一半。
class _HalfIcon extends CustomClipper<Rect> {
  const _HalfIcon(this.light);

  final bool light;

  @override
  Rect getClip(Size size) => Rect.fromLTWH(
    light ? 0 : size.width / 2,
    0,
    size.width / 2,
    size.height,
  );

  @override
  bool shouldReclip(_HalfIcon oldClipper) => oldClipper.light != light;
}
