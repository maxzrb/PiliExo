import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/common/widgets/route_aware_mixin.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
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
    GStorage.setting = await Hive.openBox('setting');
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
