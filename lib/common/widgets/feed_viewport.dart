import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/router/predictive_back_transition.dart';
import 'package:material_ui/material_ui.dart';

/// 首页列表四周是同色的 Material，用固定的四角遮罩代替整屏路径裁剪。
class FeedViewport extends StatelessWidget {
  const FeedViewport({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Style.safeSpace),
      child: ValueListenableBuilder<bool>(
        valueListenable: PredictiveBackDriver.active,
        child: ClipRect(child: child),
        builder: (context, preview, content) {
          final color = Theme.of(context).canvasColor;
          // 返回动画会缩放整个页面，恢复真实裁剪，避免遮罩边缘参与混色。
          final clip = preview || color.a != 1;
          return ClipPath(
            // 普通滚动时仍由同一条路径限制命中区域，切换时不重挂列表。
            clipper: const ShapeBorderClipper(
              shape: RoundedRectangleBorder(borderRadius: Style.mdRadius),
            ),
            clipBehavior: clip ? Clip.hardEdge : Clip.none,
            child: CustomPaint(
              foregroundPainter: clip ? null : _Corners(color),
              child: content,
            ),
          );
        },
      ),
    );
  }
}

class _Corners extends CustomPainter {
  const _Corners(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final bounds = Offset.zero & size;
    canvas.drawDRRect(
      RRect.fromRectAndRadius(bounds, Radius.zero),
      Style.mdRadius.toRRect(bounds).scaleRadii(),
      Paint()
        ..color = color
        ..isAntiAlias = false,
    );
  }

  @override
  bool shouldRepaint(_Corners oldDelegate) => color != oldDelegate.color;
}
