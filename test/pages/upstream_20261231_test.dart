import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show SemanticsRole;

import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/common/widgets/badge.dart';
import 'package:PiliPlus/common/widgets/flutter/vertical_tabs.dart';
import 'package:PiliPlus/common/widgets/gesture/player_gesture_recognizer.dart';
import 'package:PiliPlus/common/widgets/image_viewer/loading_indicator.dart'
    as viewer;
import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/models/common/video/cdn_type.dart';
import 'package:PiliPlus/models/dynamics/result.dart';
import 'package:PiliPlus/models_new/live/live_info_by_user/shield_user_list.dart';
import 'package:PiliPlus/models_new/video/video_detail/page.dart';
import 'package:PiliPlus/pages/dynamics/widgets/action_panel.dart';
import 'package:PiliPlus/pages/live_dm_block/controller.dart';
import 'package:PiliPlus/pages/live_room/controller.dart';
import 'package:PiliPlus/pages/main/controller.dart';
import 'package:PiliPlus/pages/video/reply/widgets/reply_threaded_indent_box.dart';
import 'package:PiliPlus/pages/video/pay_coins/view.dart';
import 'package:PiliPlus/services/audio_handler.dart';
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/theme_utils.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:dio/dio.dart';
import 'package:flutter/semantics.dart' show SemanticsConfiguration;
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

class _Main extends GetxController implements MainController {
  @override
  bool get useBottomNav => false;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final sample = jsonDecode(
    File('test/fixtures/upstream-20261231.json').readAsStringSync(),
  );
  final ref = jsonDecode(
    File('test/ref/fate/upstream-20261231').readAsStringSync(),
  );
  setUpAll(() async {
    final dir = await Directory('tmp').createTemp('sync-');
    Hive.init(dir.path);
    GStorage.setting = await Hive.openBox('setting');
    GStorage.video = await Hive.openBox('video');
    GStorage.localCache = await Hive.openBox('localCache');
    Request();
    addTearDown(() async {
      Request.dio.close(force: true);
      await Hive.close();
      await dir.delete(recursive: true);
    });
  });
  tearDown(Get.reset);

  testWidgets('徽标的文字与行高跟随应用字重，默认设置保留加粗', (tester) async {
    const key = SettingBoxKey.appFontWeightV2;
    final result = <List<int>>[];
    for (final index in sample['weights']) {
      await tester.runAsync(() async {
        if (index == null) {
          await GStorage.setting.delete(key);
        } else {
          await GStorage.setting.put(key, index);
        }
      });
      final theme = ThemeUtils.getThemeData(
        colorScheme: const ColorScheme.light(),
        isDynamic: false,
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: const Center(
            child: PBadge(text: '徽标', isStack: false),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final label = tester.widget<Text>(find.text('徽标'));
      result.add([
        label.style!.fontWeight!.value,
        label.strutStyle!.fontWeight!.value,
      ]);
    }
    expect(result, ref['weights']);
  });

  test('半屏只保留两侧手势边界，全屏仍保护四边', () {
    final actual = <List<bool>>[];
    for (final row in sample['drag']) {
      final position = Offset(row[0].toDouble(), row[1].toDouble());
      actual.add([
        for (final full in [false, true])
          PlayerScaleGestureRecognizer.allowsStart(
            position,
            const Size(400, 240),
            fullScreen: full,
          ),
      ]);
    }
    expect(actual, ref['drag']);
  });

  test('未登录或主播资料未就绪时隐藏粉丝团，随后取最新房间号', () {
    final room = LiveRoomController('guest', roomId: 1)
      ..isMainLogin = false
      ..ruid = 8;
    final loaded = LiveRoomController('member', roomId: 1)..isMainLogin = true;
    addTearDown(() {
      room.plPlayerController.playerStatus.value = .paused;
      loaded.plPlayerController.dispose();
      room.plPlayerController.dispose();
    });
    final urls = [room.fansPanelUrl, loaded.fansPanelUrl];
    loaded
      ..roomId = 9
      ..ruid = 8;
    urls.add(loaded.fansPanelUrl);
    expect(urls, ref['fans']);
  });

  test('动态活动图标直接使用原图，普通封面沿用缩略图', () {
    final covers = (sample['covers'] as List).cast<String>();
    expect(covers.map(ImageUtils.safeThumbnailUrl), ref['covers']);
  });

  testWidgets('投币闪电固定在投币框上方，横竖屏不随底部留白漂移', (tester) async {
    final actual = <List<int>>[];
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1;
    for (final size in sample['sizes']) {
      tester.view.physicalSize = Size(size[0].toDouble(), size[1].toDouble());
      await tester.pumpWidget(
        MaterialApp(
          home: PayCoinsPage(
            onPayCoin: (_, _) => fail('布局检查不应发起投币'),
            hasCoin: false,
            hasCopyright: true,
          ),
        ),
      );
      await tester.pump();
      final target = find.byWidgetPredicate(
        (w) => w is Image && w.image == const AssetImage(Assets.thunder1),
      );
      final image = tester.getRect(target);
      final box = tester.getRect(find.byType(PageView));
      actual.add([
        (image.center.dx - box.center.dx).round(),
        (image.top - box.top).round(),
        image.width.round(),
      ]);
    }
    expect(actual, ref['thunder']);
  });

  testWidgets('动态点赞状态缺失时仍显示数量和未赞颜色', (tester) async {
    final item = DynamicItemModel.fromJson(sample['like']);
    await tester.pumpWidget(
      MaterialApp(
        home: Material(child: ActionPanel(item: item)),
      ),
    );
    final count = find.text(ref['like']);
    final theme = Theme.of(tester.element(count));
    expect(tester.widget<Text>(count).style?.color, theme.colorScheme.outline);
  });

  test('普通镜像带端口时优先于中转地址，保留原始查询串', () {
    final urls = (sample['cdn'] as List).cast<String>();
    VideoUtils.customCdnHost = null;
    VideoUtils.disableAudioCDN = true;
    expect([
      VideoUtils.getCdnUrl(urls, defaultCDNService: CDNService.backupUrl),
      VideoUtils.getCdnUrl(urls, defaultCDNService: CDNService.ali),
    ], ref['cdn']);
    final audio = VideoUtils.getCdnUrls(
      urls,
      defaultCDNService: CDNService.ali,
      isAudio: true,
    );
    expect(audio.first, ref['cdn'][0]);
    expect(audio, containsAll(urls));
  });

  test('退出下层播放页不影响标签后缀相同的当前页面', () {
    final handler = VideoPlayerServiceHandler()..enableBackgroundPlay = true;
    addTearDown(handler.clear);
    final rows = sample['overlap'];
    for (final row in rows) {
      handler.onVideoDetailChange(Part(part: row[2]), row[0], row[1]);
    }
    handler
      ..onUpdateState(
        .playing,
        false,
        false,
        position: const Duration(seconds: 9),
        speed: 1,
      )
      ..onVideoDetailDispose(rows.first[1]);
    expect([
      handler.mediaItem.value?.title,
      handler.playbackState.value.playing,
    ], ref['overlap']);
  });

  test('关闭后台服务后退出顶层页面，不再保留已退出的媒体', () {
    final handler = VideoPlayerServiceHandler()..enableBackgroundPlay = true;
    addTearDown(handler.clear);
    for (final row in sample['session']) {
      handler.onVideoDetailChange(Part(part: row[2]), row[0], row[1]);
    }
    handler
      ..onUpdateState(
        .playing,
        false,
        false,
        position: const Duration(seconds: 9),
        speed: 1,
      )
      ..enableBackgroundPlay = false
      ..onVideoDetailDispose('b');
    final state = handler.playbackState.value;
    expect([
      handler.mediaItem.value?.title,
      state.processingState.name,
      state.playing,
      state.updatePosition.inSeconds,
    ], ref['disabledSession']);
  });

  for (final disable in [false, true]) {
    test('多层播放页退出后清空系统媒体会话，退出前关闭后台服务 $disable', () {
      final handler = VideoPlayerServiceHandler()..enableBackgroundPlay = true;
      addTearDown(() {
        handler
          ..enableBackgroundPlay = true
          ..clear();
      });
      for (final row in sample['session']) {
        handler.onVideoDetailChange(
          Part(part: row[2], duration: 60),
          row[0],
          row[1],
          cover: 'https://example.test/a',
        );
      }
      handler.onVideoDetailDispose('b');
      final previous = handler.mediaItem.value?.title;
      final ready = handler.playbackState.value.processingState.name;
      handler.onUpdateState(
        .playing,
        false,
        false,
        position: const Duration(seconds: 9),
        speed: 1,
      );
      if (disable) handler.enableBackgroundPlay = false;
      handler.onVideoDetailDispose('a');
      final state = handler.playbackState.value;
      expect([
        previous,
        ready,
        handler.mediaItem.value?.title,
        state.processingState.name,
        state.playing,
        state.updatePosition.inSeconds,
      ], ref['session']);
    });
  }

  for (final keyword in [true, false]) {
    test('删除直播屏蔽规则时插入新项，响应返回后仍删选中项 $keyword', () async {
      Get.parameters['roomId'] = '1';
      final ctr = LiveDmBlockController();
      final items = (sample['rules'] as List).cast<String>();
      final users = (sample['users'] as List)
          .cast<int>()
          .map((uid) => ShieldUserList(uid: uid, uname: uid.toString()))
          .toList();
      ctr.keywordList.addAll(items.take(2));
      ctr.shieldUserList.addAll(users.take(2));
      final request = Completer<RequestInterceptorHandler>();
      Request.dio.interceptors
        ..clear()
        ..add(
          InterceptorsWrapper(
            onRequest: (options, handler) => request.complete(handler),
          ),
        );
      final deletion = ctr.onRemove(keyword ? items[1] : users[1]);
      final reply = await request.future;
      ctr.keywordList.insert(0, items[2]);
      ctr.shieldUserList.insert(0, users[2]);
      reply.resolve(
        Response(
          requestOptions: RequestOptions(),
          data: {
            'code': 0,
            'data': {'uid': users[1].uid, 'uname': users[1].uname},
          },
        ),
      );
      await deletion;
      if (keyword) {
        expect(ctr.keywordList, ref['rules']);
      } else {
        expect(ctr.shieldUserList.map((u) => u.uid), ref['users']);
      }
    });
  }

  test('读屏按实际楼层报数，图片进度有文字方向', () {
    final indent = RenderReplyThreadedIndentBox(
      indentDepth: 0,
      colors: const [Colors.grey],
      divColor: null,
    );
    addTearDown(indent.dispose);
    final labels = <String>[];
    for (final depth in sample['depths']) {
      final config = SemanticsConfiguration();
      indent
        ..indentDepth = depth
        ..describeSemanticsConfiguration(config);
      labels.add(config.label);
      expect(config.textDirection, TextDirection.ltr);
    }
    expect(labels, ref['labels']);
    final progress = viewer.RenderLoadingIndicator(
      preferredSize: 20,
      progress: sample['progress'],
    );
    addTearDown(progress.dispose);
    final config = SemanticsConfiguration();
    progress.describeSemanticsConfiguration(config);
    expect(config.textDirection, TextDirection.ltr);
    expect(config.value, ref['progress']);
  });

  testWidgets('排行榜切换后读屏选中状态跟随标签', (tester) async {
    Get.put<MainController>(_Main());
    final names = (sample['tabs'] as List).cast<String>();
    await tester.pumpWidget(
      MaterialApp(
        home: Material(
          child: DefaultTabController(
            length: names.length,
            child: VerticalTabBar(
              tabs: [for (final name in names) VerticalTab(text: name)],
            ),
          ),
        ),
      ),
    );
    final states = <List<bool>>[];
    for (final name in names) {
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();
      final nodes = names.map((s) => tester.getSemantics(find.text(s)));
      for (final node in nodes) {
        expect(node.getSemanticsData().role, SemanticsRole.tab);
      }
      states.add(
        nodes
            .map((node) => node.flagsCollection.isSelected == .isTrue)
            .toList(),
      );
    }
    expect(states, ref['selected']);
  });
}
