import 'package:PiliPlus/common/style.dart';
import 'package:material_ui/material_ui.dart';

/// 首页列表四周是同色的 Material，用固定的四角遮罩代替整屏路径裁剪。
class FeedViewport extends StatelessWidget {
  const FeedViewport({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Style.safeSpace),
      child: ClipRect(
        child: CustomPaint(
          foregroundPainter: _Corners(Theme.of(context).canvasColor),
          child: child,
        ),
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
