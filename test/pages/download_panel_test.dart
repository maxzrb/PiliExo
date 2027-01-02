import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/common/widgets/route_aware_mixin.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
import 'package:PiliPlus/models_new/video/video_detail/data.dart';
import 'package:PiliPlus/models_new/video/video_detail/episode.dart' as ugc;
import 'package:PiliPlus/pages/common/multi_select/base.dart';
import 'package:PiliPlus/pages/download/detail/widgets/item.dart';
import 'package:PiliPlus/pages/video/download_panel/view.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models_new/video/video_detail/page.dart';
import 'package:PiliPlus/pages/video/controller.dart';
import 'package:PiliPlus/pages/video/introduction/ugc/controller.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/router/app_page_route.dart';
import 'package:PiliPlus/router/page_transitions.dart';
import 'package:PiliPlus/services/download/download_progress.dart';
import 'package:PiliPlus/services/download/download_service.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

import '../fixtures/upstream_features/samples.dart';

class _Player extends Fake implements PlPlayerController {
  @override
  final brightness = 0.0.obs;
}

class _Page extends VideoDetailController {
  _Page(Map<String, dynamic> input) : super(playerController: _Player()) {
    heroTag = 'download-panel';
    cid = RxInt(input['cid']);
    videoType = VideoType.ugc;
    _intro.videoDetail.value.pages = [
      Part(cid: cid.value, part: input['title'], page: 1),
      Part(cid: cid.value + 1, part: input['other'], page: 2),
    ];
  }

  final _intro = UgcIntroController();
  @override
  UgcIntroController get ugcIntroCtr => _intro;
}

class _Service extends DownloadService {
  final calls = <int>[];
  final added = <(int, bool)>[];
  @override
  void downloadVideo({
    required Part page,
    VideoDetailData? videoDetail,
    ugc.EpisodeItem? videoArc,
    required VideoQuality videoQuality,
    AudioQuality? audioQuality,
    SeasonInfo? seasonInfo,
    bool audioOnly = false,
  }) => added.add((page.cid!, audioOnly));
  String? rate;
  @override
  String? get downloadSpeed => rate;
  @override
  Future<void> toggleDownload(BiliDownloadEntryInfo entry) async {
    calls.add(entry.cid);
  }

  @override
  void initDownloadList() {
    waitForInitialization = Future.value();
  }
}

class _PreparingService extends DownloadService {
  final preparing = Completer<bool>();
  final started = Completer<int>();

  @override
  Future<bool> downloadDanmaku({
    required BiliDownloadEntryInfo entry,
    bool isUpdate = false,
  }) {
    started.complete(entry.cid);
    return preparing.future;
  }
}

BiliDownloadEntryInfo _entry(int cid, String title) => BiliDownloadEntryInfo(
  isCompleted: false,
  totalBytes: 0,
  downloadedBytes: 0,
  title: title,
  cover: '',
  preferedVideoQuality: 80,
  guessedTotalBytes: 0,
  totalTimeMilli: 5000,
  danmakuCount: 0,
  avid: 1,
  bvid: 'BV12gYjzxEix',
  pageData: PageInfo(cid: cid, page: 1, hasAlias: false, tid: 1),
);

class _Select extends Fake implements MultiSelectBase<BiliDownloadEntryInfo> {
  @override
  final enableMultiSelect = false.obs;
}

class _Observer with RouteAware {
  final events = <String>[];
  @override
  void didPushNext() => events.add('覆盖播放页');
  @override
  void didPopNext() => events.add('返回播放页');
}

void main() {
  final input = jsonDecode(
    File('test/fixtures/download-panel.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final ref = jsonDecode(
    File('test/ref/fate/download-panel').readAsStringSync(),
  );
  late Directory directory;
  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('download-panel-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting', bytes: Uint8List(0));
  });
  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });
  tearDown(Get.reset);

  Future<_Observer> openPanel(WidgetTester tester, _Service service) async {
    Get.put<DownloadService>(service);
    final page = _Page(input);
    final observer = _Observer();
    addTearDown(() => routeObserver.unsubscribe(observer));
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: '/',
        navigatorObservers: [routeObserver],
        onGenerateRoute: AppPageRoute.generate,
        onInit: () => Get.addPages([
          GetPage(
            name: '/',
            page: () => Scaffold(
              body: Builder(
                builder: (context) {
                  routeObserver.subscribe(
                    observer,
                    ModalRoute.of(context)! as GetPageRoute,
                  );
                  return TextButton(
                    onPressed: () => page.onDownload(context),
                    child: const Text('缓存'),
                  );
                },
              ),
            ),
          ),
          GetPage(
            name: '/download',
            page: () => const Scaffold(body: Text('缓存列表')),
          ),
        ]),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('缓存'));
    await tester.pumpAndSettle();
    expect(find.text('查看缓存'), findsOneWidget);
    expect(observer.events, isEmpty);
    return observer;
  }

  testWidgets('完成的纯音频条目直接打开离线听音频页面', (tester) async {
    final data = samples['audio'];
    final entry = BiliDownloadEntryInfo(
      mediaType: 2,
      audioOnly: true,
      audioQuality: data['preferred'],
      hasDashAudio: true,
      typeTag: 'audio-30280',
      isCompleted: true,
      totalBytes: 12,
      downloadedBytes: 12,
      title: '缓存音轨',
      cover: '',
      preferedVideoQuality: 80,
      guessedTotalBytes: 0,
      totalTimeMilli: 8000,
      danmakuCount: 0,
      avid: 1,
      bvid: 'BV12gYjzxEix',
      pageData: PageInfo(cid: data['cid'], page: 1, hasAlias: false, tid: 1),
    )..entryDirPath = directory.path;
    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 110,
            child: DetailItem(
              entry: entry,
              downloadService: _Service(),
              onDelete: () {},
              showTitle: true,
              controller: _Select(),
            ),
          ),
        ),
        getPages: [
          GetPage(
            name: '/audio',
            page: () => const Scaffold(body: Text('离线听音频')),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('音频 · 192K'), findsOneWidget);
    await tester.tap(find.text('缓存音轨'));
    await tester.pumpAndSettle();
    expect(find.text('离线听音频'), findsOneWidget);
    expect(Get.arguments['offline'], isTrue);
    expect(Get.arguments['cid'], data['cid']);
  });

  testWidgets('单张合集卡片确认后只补缺项，既有任务不被切换', (tester) async {
    final card = samples['card'];
    final service = Get.put<DownloadService>(_Service()) as _Service;
    final existing = List<int>.from(card['cached']);
    final waiting = List<int>.from(card['waiting']);
    service.downloadList.add(
      _entry(existing.single, '已完成')..isCompleted = true,
    );
    service.waitDownloadQueue.add(
      _entry(waiting.single, '已暂停')..status = DownloadStatus.pause,
    );
    final scroller = ScrollController();
    addTearDown(scroller.dispose);
    final episodes = [
      for (final (i, parts) in (card['episodes'] as List).indexed)
        ugc.EpisodeItem(
          aid: 100 + i,
          cid: parts[0],
          title: '合集卡片$i',
          bvid: 'BV12gYjzxEix',
          pages: [
            for (final cid in parts) Part(cid: cid, page: cid, part: '分P$cid'),
          ],
        ),
    ];
    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: DownloadPanel(
            index: 0,
            episodes: episodes,
            scrollController: scroller,
            ugcIntroController: UgcIntroController(),
            cidSet: {...existing, ...waiting},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    Future<void> tap(String label) async {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    expect(find.text('画质'), findsOneWidget);
    await tap('合集卡片0');
    expect(find.textContaining('未缓存的 2 个分P'), findsOneWidget);
    await tap('取消');
    expect(service.added, isEmpty);
    await tap('仅音频');
    expect(find.text('画质'), findsNothing);
    expect(find.text('音质'), findsOneWidget);
    await tap('合集卡片0');
    await tap('确认');
    expect(service.added.map((p) => p.$1), expected['card']['missing']);
    expect(service.added.every((p) => p.$2), isTrue);
    await tap('仅音频');
    await tap('缓存全部');
    await tap('确认');
    expect(service.added.map((p) => p.$1), expected['card']['all']);
    expect(service.added.last.$2, isFalse);
    expect(service.calls, isEmpty);
    expect(service.waitDownloadQueue.single.status, DownloadStatus.pause);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('查看缓存覆盖播放页，预测性返回取消时不提前恢复播放', (tester) async {
    PageTransitions.setEnabled(true, androidSdkInt: 34);
    addTearDown(() => PageTransitions.setEnabled(false, androidSdkInt: 34));
    final observer = await openPanel(tester, _Service());
    await tester.tap(find.text('查看缓存'));
    await tester.pumpAndSettle();
    expect(observer.events, ref['route'].take(1).toList());
    expect(find.text('缓存列表'), findsOneWidget);
    Future<void> gesture(String method, [double? progress]) =>
        tester.binding.defaultBinaryMessenger.handlePlatformMessage(
          'flutter/backgesture',
          const StandardMethodCodec().encodeMethodCall(
            MethodCall(
              method,
              progress == null
                  ? null
                  : {
                      'touchOffset': <double>[5 + progress * 300, 300],
                      'progress': progress,
                      'swipeEdge': 0,
                    },
            ),
          ),
          (_) {},
        );

    for (final end in ['cancelBackGesture', 'commitBackGesture']) {
      await gesture('startBackGesture', 0);
      await gesture('updateBackGestureProgress', 0.4);
      await tester.pump();
      expect(Get.key.currentState!.userGestureInProgress, isTrue);
      expect(observer.events, ref['route'].take(1).toList());
      await gesture(end);
      await tester.pumpAndSettle();
      if (end == 'cancelBackGesture') {
        expect(observer.events, ref['route'].take(1).toList());
        expect(find.text('缓存列表'), findsOneWidget);
      }
    }
    expect(observer.events, ref['route']);
    expect(find.text('缓存'), findsOneWidget);
    expect(find.text('查看缓存'), findsNothing);
  });
  testWidgets('重新打开缓存面板沿用上次选择的画质和音质', (tester) async {
    final sample = jsonDecode(
      File('test/fixtures/upstream_20270102/media.json').readAsStringSync(),
    );
    final quality = VideoQuality.fromCode(sample['download'][0]);
    final audio = AudioQuality.fromCode(sample['download'][1]);
    await openPanel(tester, _Service());
    for (final (menu, label) in [
      (find.byType(PopupMenuButton<VideoQuality>), quality.desc),
      (find.byType(PopupMenuButton<AudioQuality>), audio.desc),
    ]) {
      await tester.tap(menu);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(label).last);
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
    }
    Get.back();
    await tester.pumpAndSettle();
    await tester.tap(find.text('缓存'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<PopupMenuButton<VideoQuality>>(
        find.byType(PopupMenuButton<VideoQuality>),
      ).initialValue,
      quality,
    );
    expect(
      tester.widget<PopupMenuButton<AudioQuality>>(
        find.byType(PopupMenuButton<AudioQuality>),
      ).initialValue,
      audio,
    );
  });

  testWidgets('只收起缓存面板不暂停播放', (tester) async {
    final observer = await openPanel(tester, _Service());
    Get.back();
    await tester.pumpAndSettle();
    expect(observer.events, isEmpty);
    expect(find.text('查看缓存'), findsNothing);
  });

  testWidgets('分轨合计下载进度和实际速度，暂停、继续与失败重试指向当前任务', (tester) async {
    tester.view
      ..physicalSize = const Size(360, 780)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final service = _Service();
    await openPanel(tester, service);
    final entry = _entry(input['cid'], input['title'])..status = .downloading;
    service.waitDownloadQueue.add(entry);
    service.curDownload.value = entry;
    for (final (i, sample) in (input['samples'] as List).indexed) {
      final audio = sample['audio'];
      final progress = DownloadProgress(hasAudio: audio != null);
      progress.video.start(sample['video'][0], sample['video'][1]);
      if (audio != null) progress.audio!.start(audio[0], audio[1]);
      progress.video.add(sample['add'][0]);
      progress.audio?.add(sample['add'][1]);
      progress.sample(Duration(milliseconds: sample['elapsedMs']));
      final expected = ref['samples'][i];
      expect([
        progress.received,
        progress.total,
        progress.bytesPerSecond,
      ], expected.take(3).toList());
      entry
        ..downloadedBytes = progress.received
        ..totalBytes = progress.total
        ..status = i == 1 ? .audioDownloading : .downloading;
      service.rate = progress.speed;
      service.curDownload.refresh();
      await tester.pump();
      if (expected[3] != null) {
        expect(find.text(expected[3]), findsOneWidget);
      } else {
        expect(find.textContaining('%'), findsNothing);
      }
      expect(find.text(expected[4]), findsOneWidget);
      progress.sample(const Duration(seconds: 1));
      expect(progress.bytesPerSecond, 0);
    }
    for (final (i, status) in [
      DownloadStatus.downloading,
      DownloadStatus.pause,
      DownloadStatus.failDownloadAudio,
    ].indexed) {
      entry.status = status;
      service.curDownload.refresh();
      await tester.pump();
      if (!status.isDownloading) {
        expect(find.textContaining('KB/s'), findsNothing);
      }
      await tester.tap(find.text(ref['controls'][i]));
      await tester.pump();
    }
    expect(service.calls, ref['actionCids']);
    service.waitDownloadQueue.clear();
    service.curDownload.value = null;
    await tester.pumpAndSettle();
    expect(find.text('重试下载'), findsNothing);
  });

  testWidgets('缓存全部跳过队列中的任务，单点分集可以直接控制任务', (tester) async {
    final service = _Service();
    final first = _entry(input['cid'], input['title'])..status = .pause;
    final second = _entry(first.cid + 1, input['other']);
    service.waitDownloadQueue.addAll([first, second]);
    await openPanel(tester, service);
    await tester.tap(find.text('缓存全部'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确认'));
    await tester.pumpAndSettle();
    expect(service.calls, isEmpty);
    await tester.tap(find.text(input['other']));
    await tester.pumpAndSettle();
    expect(service.calls, [second.cid]);
  });

  test('自动调度跳过已暂停任务，准备期间暂停后不再请求媒体地址', () async {
    final service = _PreparingService();
    final first = _entry(input['cid'], input['title'])..status = .pause;
    final second = _entry(first.cid + 1, input['other'])
      ..entryDirPath = directory.path;
    service.waitDownloadQueue.addAll([first, second]);
    service.nextDownload();
    expect(await service.started.future, second.cid);
    final paused = service.toggleDownload(second);
    service.preparing.complete(true);
    await paused;
    expect(second.status, DownloadStatus.pause);
    expect(first.status, DownloadStatus.pause);
    expect(service.downloadSpeed, isNull);
    expect(service.waitDownloadQueue, [first, second]);
  });
}
