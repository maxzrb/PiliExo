import 'dart:io';

import 'package:PiliPlus/common/skeleton/video_card_h.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/progress_bar/video_progress_indicator.dart';
import 'package:PiliPlus/common/widgets/video_card/video_card_h.dart';
import 'package:PiliPlus/common/widgets/video_popup_menu.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/dynamic/article_type.dart';
import 'package:PiliPlus/models/dynamics/result.dart';
import 'package:PiliPlus/models/model_hot_video_item.dart';
import 'package:PiliPlus/pages/article/controller.dart';
import 'package:PiliPlus/pages/article/view.dart';
import 'package:PiliPlus/pages/dynamics_detail/controller.dart';
import 'package:PiliPlus/pages/dynamics_detail/view.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/pages/dynamics/widgets/author_panel_layout.dart';
import 'package:PiliPlus/pages/login/controller.dart';
import 'package:PiliPlus/pages/login/view.dart';
import 'package:PiliPlus/pages/video/introduction/ugc/widgets/ugc_intro_layout.dart';
import 'package:PiliPlus/pages/video/related/controller.dart';
import 'package:PiliPlus/pages/video/related/view.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

import '../fixtures/upstream_20261229/samples.dart';

// 只替换网络边界，保留页面读取设置、构建底栏和评论按钮的流程。
class _Article extends ArticleController {
  @override
  void init() {
    url = 'https://example.org';
    stats.value = ModuleStatModel.fromJson(
      samples['actions']['modules']['module_stat'],
    );
  }
}

class _Detail extends DynamicDetailController {
  @override
  Future<void> queryData([bool isRefresh = true]) async {}
}

void main() {
  final input = samples['cards'];
  final ref = expected['cards'];
  setUpAll(() async {
    final dir = await Directory.systemTemp.createTemp('cards-');
    Hive.init(dir.path);
    GStorage.setting = await Hive.openBox('setting');
    addTearDown(() async {
      await Hive.close();
      await dir.delete(recursive: true);
    });
  });
  tearDown(Get.reset);
  for (final article in [true, false]) {
    for (final enabled in [false, true]) {
      testWidgets('${article ? '专栏' : '动态'}操作栏开关 $enabled，始终保留评论入口', (
        tester,
      ) async {
        await tester.runAsync(
          () => GStorage.setting.put(SettingBoxKey.showDynActionBar, enabled),
        );
        tester.view
          ..devicePixelRatio = 1
          ..physicalSize = const Size(420, 800);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(const GetMaterialApp(home: SizedBox()));
        final item = DynamicItemModel.fromJson(samples['actions']);
        Get.to(
          () {
            if (article) {
              Get.put<ArticleController>(_Article(), tag: 'opus42');
              return const ArticlePage();
            }
            Get.put<DynamicDetailController>(_Detail(), tag: '42');
            return const DynamicDetailPage();
          },
          arguments: article
              ? {'id': '42', 'type': ArticleType.opus}
              : {'item': item},
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        expect(find.byTooltip(expected['actions']['comment']), findsOneWidget);
        expect(
          find.text(expected['actions']['enabled']),
          enabled ? findsOneWidget : findsNothing,
        );
        await tester.pumpWidget(const SizedBox());
      });
    }
  }

  testWidgets('UGC 简介可用宽度不变时按视口方向重排', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const intro = SliverUgcIntro(
      child: UgcIntroLayout(
        isPortrait: false,
        user: SizedBox(key: Key('user'), height: 36),
        body: SizedBox(height: 100),
        actions: SizedBox(key: Key('actions'), height: 36),
        part: null,
        season: null,
      ),
    );
    final horizontal = <bool>[];
    for (final h in input['heights']) {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(
              width: 680,
              height: (h as num).toDouble(),
              child: const CustomScrollView(slivers: [intro]),
            ),
          ),
        ),
      );
      horizontal.add(
        tester.getTopLeft(find.byKey(const Key('actions'))).dy ==
            tester.getTopLeft(find.byKey(const Key('user'))).dy,
      );
    }
    expect(horizontal, ref['horizontal']);
  });
  testWidgets('动态作者回调支持空、绑定、替换和解绑', (tester) async {
    final taps = <int>[];
    for (final callback in [null, 1, 2, null]) {
      await tester.pumpWidget(
        Center(
          child: AuthorLayout(
            avatar: const SizedBox(),
            uname: const SizedBox(width: 80, height: 20),
            subtitle: null,
            fanNum: null,
            decorate: null,
            action: null,
            toUserPage: callback == null ? null : () => taps.add(callback),
          ),
        ),
      );
      await tester.tapAt(
        tester.getTopLeft(find.byType(AuthorLayout)) + const Offset(10, 10),
      );
      await tester.pump();
    }
    expect(taps, ref['taps']);
  });

  testWidgets('相关视频窄栏和大字下骨架、封面、文字及操作区不溢出', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1100, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const GetMaterialApp(home: SizedBox()));
    final layout = ValueNotifier<List>(input['layouts'][0]);
    addTearDown(layout.dispose);
    late RelatedController c;
    Get.to(() {
      c = Get.put(RelatedController(autoQuery: false), tag: 'related');
      return Scaffold(
        body: ValueListenableBuilder<List>(
          valueListenable: layout,
          builder: (context, row, _) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear((row[1] as num).toDouble()),
            ),
            child: SizedBox(
              width: (row[0] as num).toDouble(),
              child: const CustomScrollView(
                slivers: [RelatedVideoPanel(heroTag: 'related')],
              ),
            ),
          ),
        ),
      );
    }, arguments: {'bvid': input['item']['bvid']});
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    for (final (i, row) in (input['layouts'] as List).indexed) {
      layout.value = row;
      c.loadingState.value = LoadingState.loading();
      await tester.pump();
      final card = tester.getSize(find.byType(VideoCardHSkeleton).first);
      final cover = tester
          .widget<VideoCardHSkeleton>(find.byType(VideoCardHSkeleton).first)
          .coverSize!;
      expect(card.width, closeTo(row[0] / ref['columns'][i], 0.01));
      c.loadingState.value = Success([
        HotVideoItemModel.fromJson(input['item']),
      ]);
      await tester.pump();
      expect(tester.getSize(find.byType(VideoCardH)), card);
      expect(tester.getSize(find.byType(NetworkImgLayer)), cover);
      expect(find.byType(VideoProgressIndicator), findsOneWidget);
      expect(find.byType(VideoPopupMenu), findsOneWidget);
      expect(
        tester.getSize(find.text(input['item']['title'])).height,
        greaterThan(30 * row[1]),
      );
      expect(tester.takeException(), isNull);
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('手机号编辑时内部横向滚动保留焦点，翻页收起键盘', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: LoginPage()));
    final c = Get.find<LoginPageController>();
    c.tabController.index = 1;
    await tester.pumpAndSettle();
    final phone = find.byWidgetPredicate(
      (w) => w is EditableText && identical(w.controller, c.telTextController),
    );
    await tester.tap(phone);
    await tester.pump();
    final field = tester.widget<EditableText>(phone);
    expect(field.focusNode.hasFocus, isTrue);
    final scrollable = find
        .descendant(of: phone, matching: find.byType(Scrollable))
        .first;
    final position = tester.state<ScrollableState>(scrollable).position;
    ScrollStartNotification(
      metrics: position,
      context: tester.element(scrollable),
    ).dispatch(tester.element(scrollable));
    await tester.pump();
    expect(field.focusNode.hasFocus, isTrue);
    await tester.drag(find.byType(PageView).first, const Offset(600, 0));
    await tester.pumpAndSettle();
    expect(field.focusNode.hasFocus, isFalse);
    await tester.pumpWidget(const SizedBox());
  });
}
