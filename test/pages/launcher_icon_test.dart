import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/pages/about/view.dart';
import 'package:PiliPlus/pages/setting/pages/app_icon_setting.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const channel = MethodChannel('com.maxzrb.piliexo/launcher_icon');
  final fixture = jsonDecode(
    File('test/fixtures/launcher_icon/page.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final images = {
    for (final name in ['Original', 'Christmas'])
      name: [
        for (final file in fixture[name] as List)
          File('android/app/src/main/res/$file').readAsBytesSync(),
      ],
  };
  late Directory directory;
  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('launcher-icon-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
  });
  tearDownAll(() async {
    await GStorage.setting.deleteFromDisk();
    await directory.delete();
  });

  testWidgets('加载失败可重试，窄屏大字仍能选择两个方案', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    var first = true;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (first) {
        first = false;
        throw PlatformException(code: 'unavailable');
      }
      return {'selected': fixture['selected'], ...images};
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(
            size: Size(320, 720),
            textScaler: TextScaler.linear(2),
          ),
          child: AppIconSettingPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('图标加载失败，点击重试'));
    await tester.pumpAndSettle();
    expect(find.text('原生'), findsOneWidget);
    expect(find.text('圣诞特别版'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('双列左右拼图、切换失败及重进、关于跟随系统', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    final pending = Completer<void>();
    var selected = fixture['selected'] as String;
    var writes = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'images':
          return {
            'selected': selected,
            if (call.arguments == true)
              selected: images[selected]
            else
              ...images,
          };
        case 'select':
          if (++writes == 1) {
            await pending.future;
            throw PlatformException(code: 'denied');
          }
          return selected = call.arguments as String;
        default:
          throw MissingPluginException();
      }
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 760);
    addTearDown(tester.view.reset);
    final actual = StringBuffer();

    Future<void> open() async {
      await tester.pumpWidget(const MaterialApp(home: AppIconSettingPage()));
      await tester.pumpAndSettle();
    }

    String source(Image image) {
      final bytes = (image.image as MemoryImage).bytes;
      for (final entry in images.entries) {
        if (listEquals(bytes, entry.value.first)) return '${entry.key}.light';
        if (listEquals(bytes, entry.value.last)) return '${entry.key}.dark';
      }
      throw StateError('未识别的图片');
    }

    String checked() {
      final selectedCard = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.selected == true,
      );
      return tester
          .widget<Text>(
            find.descendant(of: selectedCard, matching: find.byType(Text)),
          )
          .data!;
    }

    await open();
    final grid = find.byType(SliverMasonryGrid);
    expect(grid, findsOneWidget);
    final cards = find.descendant(
      of: grid,
      matching: find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.selected != null,
      ),
    );
    expect(cards, findsNWidgets(2));
    expect(
      tester.getTopLeft(cards.first).dx,
      lessThan(tester.getTopLeft(cards.last).dx),
    );
    expect(tester.getTopLeft(cards.first).dy, tester.getTopLeft(cards.last).dy);
    for (var i = 0; i < 2; i++) {
      final name = tester
          .widget<Text>(
            find.descendant(of: cards.at(i), matching: find.byType(Text)),
          )
          .data!;
      final halves = find.descendant(
        of: cards.at(i),
        matching: find.byType(ClipRect),
      );
      final parts = <String>[];
      for (final half in tester.widgetList<ClipRect>(halves)) {
        final rect = half.clipper!.getClip(const Size.square(100));
        expect(rect, Rect.fromLTWH(parts.length * 50, 0, 50, 100));
        parts.add(source(half.child! as Image));
      }
      actual.writeln('$name ${parts.join('|')}');
    }
    actual.writeln('已选 ${checked()}');
    await tester.tap(find.text('圣诞特别版'));
    expect(writes, 0);
    await tester.tap(find.text('原生'));
    await tester.pump();
    await tester.tap(find.text('原生'));
    expect(writes, 1);
    pending.complete();
    await tester.pumpAndSettle();
    expect(find.text('图标切换失败，请重新选择'), findsOneWidget);
    actual.writeln('失败 ${checked()}');
    await tester.tap(find.text('原生'));
    await tester.pumpAndSettle();
    actual.writeln('切换 ${checked()}');
    await tester.pumpWidget(const SizedBox());
    await open();
    actual.writeln('重进 ${checked()}');

    for (final name in images.keys) {
      selected = name;
      final sources = <String>[];
      for (final brightness in [Brightness.light, Brightness.dark]) {
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(platformBrightness: brightness),
            child: Theme(
              data: brightness == Brightness.dark
                  ? ThemeData.light()
                  : ThemeData.dark(),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: AboutLauncherIcon(key: ValueKey(name)),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final circle = find.ancestor(
          of: find.byType(Image),
          matching: find.byType(ClipOval),
        );
        expect(circle, findsOneWidget);
        expect(tester.getSize(circle), const Size.square(120));
        sources.add(source(tester.widget<Image>(find.byType(Image))));
      }
      actual.writeln('关于 ${sources.join(' ')}');
    }
    expect(
      actual.toString(),
      File('test/ref/fate/launcher-icon-page').readAsStringSync(),
    );
  });
}
