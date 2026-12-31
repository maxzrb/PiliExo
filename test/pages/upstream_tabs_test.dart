import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/common/widgets/flutter/dyn_tab_bar.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models_new/space/space/data.dart';
import 'package:PiliPlus/pages/member/controller.dart';
import 'package:PiliPlus/pages/video/widgets/player_tab_bar.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final sample = jsonDecode(
    File('test/fixtures/upstream-follow.json').readAsStringSync(),
  );
  final ref = jsonDecode(
    File('test/ref/fate/upstream-follow').readAsStringSync(),
  );
  setUpAll(() async {
    final dir = await Directory('tmp').createTemp('tabs-');
    Hive.init(dir.path);
    GStorage.setting = await Hive.openBox('setting');
    GStorage.localCache = await Hive.openBox('localCache');
    addTearDown(() async {
      await Hive.close();
      await dir.delete(recursive: true);
    });
  });

  testWidgets('动态、首页、排行的标签加指示器后保持原高度', (tester) async {
    final heights = <double>[];
    for (final h in sample['tabs']) {
      final tabs = [
        for (final name in ['转发', '评论', '点赞'])
          Tab(height: h.toDouble(), text: name),
      ];
      final Widget bar = h == 38
          ? DynTabBar(tabs: tabs, tabAlignment: .start, indicatorSize: .tab)
          : TabBar(tabs: tabs, dividerHeight: h == 40 ? 0 : null);
      await tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: Center(
              child: DefaultTabController(length: tabs.length, child: bar),
            ),
          ),
        ),
      );
      heights.add(tester.getSize(find.byWidget(bar)).height);
      await tester.tap(find.text('点赞'));
      await tester.pumpAndSettle();
      expect(
        DefaultTabController.of(tester.element(find.byWidget(bar))).index,
        2,
      );
    }
    expect(heights, ref['tabs']);
  });

  testWidgets('个人页加载正常与失败回退时标签栏等高，点击可切换', (tester) async {
    final controller = MemberController(mid: 1);
    final heights = <double>[];
    addTearDown(() {
      controller.tabController?.dispose();
      Get.reset();
    });
    for (final failed in [false, true]) {
      if (failed) {
        controller.handleError('加载失败');
      } else {
        controller.customHandleResponse(
          false,
          Success(SpaceData.fromJson({'tab2': sample['member']})),
        );
      }
      await tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: Center(
              child: TabBar(
                controller: controller.tabController,
                tabs: controller.tabs,
              ),
            ),
          ),
        ),
      );
      heights.add(tester.getSize(find.byType(TabBar)).height);
      await tester.tap(find.text('投稿'));
      await tester.pumpAndSettle();
      expect(controller.tabController!.index, 1);
      await tester.pumpWidget(const SizedBox.shrink());
    }
    expect(heights, ref['member']);
  });

  testWidgets('播放标签增减及无标签时发弹幕和开关位置稳定、可点击', (tester) async {
    final sizes = <List<double>>[];
    final taps = <String>[];
    for (final row in sample['player']) {
      final width = (row[0] as int).toDouble();
      final count = row[1] as int;
      Widget button(String name) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => taps.add(name),
        child: Text(name),
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: Align(
              alignment: .topLeft,
              child: SizedBox(
                width: width,
                child: PlayerTabBarLayout(
                  tabsLength: count,
                  dividerColor: Colors.grey,
                  tabbar: count == 0 ? null : button('离线视频'),
                  sendBtn: button('发弹幕'),
                  dmBtn: button('弹幕'),
                ),
              ),
            ),
          ),
        ),
      );
      final tab = find.text('离线视频');
      final send = find.text('发弹幕');
      final toggle = find.text('弹幕');
      expect(tab, count == 0 ? findsNothing : findsOneWidget);
      sizes.add([
        count == 0 ? 0 : tester.getSize(tab).width,
        tester.getTopLeft(send).dx,
        tester.getTopLeft(toggle).dx,
      ]);
      taps.clear();
      if (count != 0) await tester.tap(tab);
      await tester.tap(send);
      await tester.tap(toggle);
      expect(taps, [if (count != 0) '离线视频', '发弹幕', '弹幕']);
    }
    expect(sizes, ref['player']);
  });
}
