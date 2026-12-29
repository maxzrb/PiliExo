import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/common/widgets/image/round_launcher_icon.dart';
import 'package:PiliPlus/pages/main/widgets/holiday_theme.dart';
import 'package:PiliPlus/pages/setting/pages/app_icon_setting.dart';
import 'package:PiliPlus/utils/android/launcher_icons.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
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
  setUpAll(() async {
    GStorage.setting = await Hive.openBox('setting', bytes: Uint8List(0));
  });
  tearDownAll(Hive.close);

  testWidgets('节日主题只在确认后替换，已选择或已拒绝的方案不再询问', (tester) async {
    final samples = jsonDecode(
      File('test/fixtures/launcher_icon/holiday.json').readAsStringSync(),
    ) as List;
    final actual = StringBuffer();
    final messenger = tester.binding.defaultBinaryMessenger;
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    const offer = HolidayTheme(LauncherIcon.christmas, '圣诞节快乐！');
    const key = SettingBoxKey.lastHolidayIcon;
    for (final row in samples) {
      final [name, previous, initial, action] = row as List;
      if (previous == null) {
        await GStorage.setting.delete(key);
      } else {
        await GStorage.setting.put(key, previous);
      }
      var selected = initial as String;
      var writes = 0;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'images') return {'selected': selected, ...images};
        if (call.method != 'select') throw MissingPluginException();
        writes++;
        if (action == 'fail') throw PlatformException(code: 'denied');
        return selected = call.arguments as String;
      });
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SizedBox())),
      );
      final context = tester.element(find.byType(Scaffold));
      Future<String> attempt({required bool first}) async {
        final pending = offer.offer(context);
        await tester.pumpAndSettle();
        final asked = find.text(offer.greeting).evaluate().isNotEmpty;
        if (asked) {
          expect(find.textContaining('是否替换为「圣诞特别版」'), findsOneWidget);
          if (first) expect(writes, 0);
          if (action == 'back') {
            await tester.binding.handlePopRoute();
          } else if (action == 'outside') {
            await tester.tapAt(const Offset(4, 4));
          } else {
            final confirm = first && (action == 'replace' || action == 'fail');
            await tester.tap(find.text(confirm ? '替换' : '保留当前主题'));
          }
          await tester.pumpAndSettle();
        }
        await pending;
        return asked ? 'ask' : 'quiet';
      }

      final first = await attempt(first: true);
      final again = await attempt(first: false);
      actual.writeln('$name $first $selected $writes $again');
    }
    expect(
      actual.toString(),
      File('test/ref/fate/launcher-icon-holiday')
          .readAsStringSync()
          .replaceAll('\r\n', '\n'),
    );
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

  testWidgets('双拼、切换失败与重进、关于和全部动态同步图标', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    final pending = Completer<void>();
    var selected = fixture['selected'] as String;
    var writes = 0;
    var currentReads = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'images':
          if (call.arguments == true) currentReads++;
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

    Future<void> open({bool settings = true}) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Column(
            children: [
              const Row(
                children: [
                  RoundLauncherIcon.about(fallback: SizedBox.shrink()),
                  RoundLauncherIcon.dynamics(fallback: SizedBox.shrink()),
                ],
              ),
              if (settings) const Expanded(child: AppIconSettingPage()),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    String source(Image image) {
      final provider = image.image;
      final bytes =
          (provider is ResizeImage
                  ? provider.imageProvider as MemoryImage
                  : provider as MemoryImage)
              .bytes;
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

    final dispatcher = tester.binding.platformDispatcher;
    addTearDown(dispatcher.clearPlatformBrightnessTestValue);
    dispatcher.platformBrightnessTestValue = Brightness.light;
    await open(settings: false);
    final before = currentReads;
    await open(settings: false);
    expect(currentReads, before);
    expect(currentReads, 1);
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
      if (name == 'Christmas') {
        await tester.tap(find.text('圣诞特别版'));
        await tester.pumpAndSettle();
      }
      final about = <String>[];
      final dynamics = <String>[];
      for (final brightness in [Brightness.light, Brightness.dark]) {
        dispatcher.platformBrightnessTestValue = brightness;
        await tester.pumpAndSettle();
        final circles = find.descendant(
          of: find.byType(RoundLauncherIcon),
          matching: find.byType(ClipOval),
        );
        expect(circles, findsNWidgets(2));
        expect(tester.getSize(circles.first), const Size.square(120));
        expect(tester.getSize(circles.last), const Size.square(38));
        String readIcon(Finder circle) => source(
          tester.widget<Image>(
            find.descendant(of: circle, matching: find.byType(Image)),
          ),
        );
        about.add(readIcon(circles.first));
        dynamics.add(readIcon(circles.last));
      }
      actual
        ..writeln('关于 ${about.join(' ')}')
        ..writeln('全部动态 ${dynamics.join(' ')}');
    }
    expect(currentReads, before);
    expect(
      actual.toString(),
      File('test/ref/fate/launcher-icon-page').readAsStringSync(),
    );
  });
}
