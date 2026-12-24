import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/feed_viewport.dart';
import 'package:PiliPlus/router/predictive_back_transition.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('信息流列表保留圆角命中，返回时恢复原路径且不重挂内容', (tester) async {
    final cases = jsonDecode(
      File('test/fixtures/feed_viewport/input.json').readAsStringSync(),
    ) as List;
    final expected = jsonDecode(
      File('test/ref/fate/feed-viewport').readAsStringSync(),
    );
    final actual = <List<Object>>[];
    final key = GlobalKey();
    final active = PredictiveBackDriver.active;
    addTearDown(() => active.value = false);

    Future<Uint8List> pixels() async {
      final render = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(key),
      );
      return (await tester.runAsync(() async {
        final image = await render.toImage(pixelRatio: 2);
        try {
          final data = await image.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          );
          return data!.buffer.asUint8List();
        } finally {
          image.dispose();
        }
      }))!;
    }

    for (final sample in cases.cast<Map<String, dynamic>>()) {
      final color = Color(int.parse(sample['color'], radix: 16));
      var hits = 0;
      final child = Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) => hits++,
        child: const ColoredBox(color: Color(0xffcc3388)),
      );
      Widget scene(Widget body, {bool scaled = false}) => Theme(
        data: ThemeData(canvasColor: color),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: RepaintBoundary(
              key: key,
              child: SizedBox(
                width: 184,
                height: 100,
                child: ColoredBox(
                  color: color,
                  child: Transform.scale(
                    scale: scaled ? sample['scale'] : 1.0,
                    child: body,
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      // 基线用原来的 Container 路径裁剪，颜色与触摸结果另有固定参考。
      final original = Container(
        margin: const EdgeInsets.symmetric(horizontal: Style.safeSpace),
        decoration: const BoxDecoration(borderRadius: Style.mdRadius),
        clipBehavior: Clip.hardEdge,
        child: child,
      );
      await tester.pumpWidget(scene(original, scaled: true));
      final referencePreview = await pixels();
      await tester.pumpWidget(scene(original));
      final reference = await pixels();
      final feed = FeedViewport(child: child);
      await tester.pumpWidget(scene(feed));
      final target = find.byWidget(child);
      final element = tester.element(target);
      final topLeft = tester.getTopLeft(target);
      await tester.tapAt(topLeft + const Offset(1, 1));
      await tester.tapAt(tester.getCenter(target));
      final normal = await pixels();
      active.value = true;
      await tester.pumpWidget(scene(feed, scaled: true));
      final preview = await pixels();
      final held = identical(tester.element(target), element);
      active.value = false;
      await tester.pumpWidget(scene(feed));
      actual.add([
        hits,
        held && identical(tester.element(target), element),
        listEquals(reference, normal),
        normal[(100 * 368 + 184) * 4] == 0xcc,
        listEquals(referencePreview, preview),
      ]);
    }
    expect(actual, expected);
  });
}
