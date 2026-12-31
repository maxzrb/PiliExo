import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/grpc/bilibili/app/listener/v1.pb.dart' as listener;
import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/http/loading_state.dart' show LoadingState, Success;
import 'package:PiliPlus/models/common/video/cdn_type.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
import 'package:PiliPlus/models/video/play/url.dart';
import 'package:PiliPlus/models_new/sponsor_block/segment_item.dart';
import 'package:PiliPlus/pages/audio/controller.dart';
import 'package:PiliPlus/pages/video/controller.dart';
import 'package:PiliPlus/pages/video/widgets/header_control.dart'
    show TimeBatteryMixin;
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:PiliPlus/plugin/pl_player/view/view.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:dio/dio.dart';
import 'package:fixnum/fixnum.dart' show Int64;
import 'package:flutter/services.dart' show StandardMessageCodec;
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_kit/media_kit.dart';

class _FakePlayer extends Fake implements NativePlayer {
  @override
  final state = PlayerState();
  final opened = <String>[];
  final played = <String>[];
  final opening = Completer<void>();
  Completer<void>? holdOpen;
  int disposeCount = 0;
  Completer<void>? holdSeek;
  @override
  bool get disposed => disposeCount > 0;
  String timePos = '10';
  @override
  String getProperty(String property) => property == 'time-pos' ? timePos : '';

  @override
  void setMediaHeader({
    String? userAgent,
    String? referer,
    Map<String, String>? headers,
  }) {}

  @override
  Future<void> setVolume(double volume, {bool synchronized = true}) async {}

  @override
  Future<void> open(
    Playable playable, {
    bool play = true,
    bool synchronized = true,
  }) async {
    opened.add((playable as Media).uri);
    if (!opening.isCompleted) opening.complete();
    await holdOpen?.future;
    if (play) played.add(opened.last);
  }

  @override
  Future<void> play({bool synchronized = true}) async {
    played.add(opened.last);
  }

  final seeks = <Duration>[];
  final positions = StreamController<Duration>.broadcast(sync: true);
  final durations = StreamController<Duration>.broadcast(sync: true);
  final playings = StreamController<bool>.broadcast(sync: true);
  final bufferings = StreamController<bool>.broadcast(sync: true);
  final completeds = StreamController<bool>.broadcast(sync: true);

  @override
  late final stream = PlayerStream(
    const Stream.empty(),
    playings.stream,
    completeds.stream,
    positions.stream,
    durations.stream,
    bufferings.stream,
    const Stream.empty(),
    const Stream.empty(),
    const Stream.empty(),
    const Stream.empty(),
    const Stream.empty(),
    const Stream.empty(),
    const Stream.empty(),
    const Stream.empty(),
    const Stream.empty(),
  );

  @override
  Future<void> seek(Duration position, {bool synchronized = true}) async {
    seeks.add(position);
    await holdSeek?.future;
    state.position = position;
  }

  @override
  Future<void> dispose() async {
    disposeCount++;
    await positions.close();
    await durations.close();
    await playings.close();
    await bufferings.close();
    await completeds.close();
  }

  void emitPosition(Duration position) {
    state.position = position;
    positions.add(position);
  }

  void emitCompleted(bool completed) {
    state.completed = completed;
    completeds.add(completed);
  }
}

class _Audio extends AudioController {
  final pending = <int, Completer<LoadingState<listener.PlayURLResp>>>{};
  final creating = Completer<void>();
  final created = Completer<Player>();
  int creates = 0;

  @override
  Future<Player> createAudioPlayer() {
    creates++;
    if (!creating.isCompleted) creating.complete();
    return created.future;
  }

  @override
  Future<LoadingState<listener.PlayURLResp>> fetchPlayUrl() {
    final reply = Completer<LoadingState<listener.PlayURLResp>>();
    pending[subId.first.toInt()] = reply;
    return reply.future;
  }

  void reply(int id, String url) {
    final track = listener.DashItem(id: 30280, baseUrl: url);
    final info = listener.PlayInfo(playDash: listener.PlayDASH(audio: [track]));
    pending[id]!.complete(
      Success(listener.PlayURLResp(playerInfo: [MapEntry(Int64(id), info)])),
    );
  }
}

class _Entry extends Fake implements BiliDownloadEntryInfo {
  _Entry(this.avid);

  @override
  final int avid;
  @override
  int get cid => avid;
  @override
  String get entryDirPath => 'tmp/cache-$avid';
  @override
  String get typeTag => '80';
  @override
  int get mediaType => 1;
  @override
  bool get hasDashAudio => false;
  @override
  List<SegmentItemModel>? segments;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;

  setUpAll(() async {
    directory = await Directory('.dart_tool').createTemp('audio-sync-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
    GStorage.video = await Hive.openBox('video');
    GStorage.localCache = await Hive.openBox('localCache');
    await GStorage.setting.put(SettingBoxKey.showSeekPreview, false);
    Request();
    Request.dio.interceptors
      ..clear()
      ..add(
        InterceptorsWrapper(
          onRequest: (options, handler) => handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 200,
              data: const {
                'code': 0,
                'data': {'b_3': 'test', 'b_4': 'test'},
              },
            ),
          ),
        ),
      );
  });

  tearDownAll(() async {
    Request.dio.close(force: true);
    await Hive.close();
    await directory.delete(recursive: true);
  });

  tearDown(Get.reset);

  final input = jsonDecode(
    File('test/fixtures/audio-switch.json').readAsStringSync(),
  );
  final ref = jsonDecode(File('test/ref/fate/audio-switch').readAsStringSync());

  _Audio makeAudio({bool offline = false}) {
    final audio = _Audio()
      ..attachForTesting()
      ..offline = offline
      ..cacheAudioQa = 30280
      ..playlist = [
        for (final id in input['ids'])
          listener.DetailItem(
            item: listener.PlayItem(
              itemType: 1,
              oid: Int64(id),
              subId: [Int64(id)],
            ),
          ),
      ]
      ..offlinePlaylist = [for (final id in input['ids']) _Entry(id)];
    VideoUtils.cdnService = CDNService.baseUrl;
    VideoUtils.customCdnHost = input['customHost'];
    VideoUtils.disableAudioCDN = true;
    return audio;
  }

  testWidgets('共享播放器重新挂载时首帧即反映当前控制栏和锁定状态', (tester) async {
    final input = jsonDecode(
      File('test/fixtures/upstream-20261231.json').readAsStringSync(),
    );
    final reference = jsonDecode(
      File('test/ref/fate/upstream-20261231').readAsStringSync(),
    );
    final controller = PlPlayerController.forTesting(_FakePlayer())
      ..isLive = true;
    addTearDown(() {
      controller.playerStatus.value = .paused;
      controller.dispose();
    });
    final visible = <bool>[];
    for (final row in input['controls']) {
      controller.showControls.value = row[0];
      controller.controlsLock.value = row[1];
      await tester.pumpWidget(
        MaterialApp(
          home: PLVideoPlayer(
            maxWidth: 800,
            maxHeight: 600,
            plPlayerController: controller,
            headerControl: SizedBox(
              key: GlobalKey<TimeBatteryMixin>(),
              height: 40,
            ),
            hdrSwitchCover: row[1]
                ? const ColoredBox(color: Colors.black)
                : null,
            bottomControl: const SizedBox(height: 40, key: Key('bar')),
          ),
        ),
      );
      visible.add(tester.getCenter(find.byKey(const Key('bar'))).dy < 600);
      await tester.pumpWidget(const SizedBox.shrink());
    }
    expect(visible, reference['controls']);
  });

  testWidgets('返回主页时只释放一次，旧页面回调不能重新显示视频层', (tester) async {
    final reference = jsonDecode(
      File('test/ref/fate/upstream-20261231').readAsStringSync(),
    );
    await tester.pumpWidget(const GetMaterialApp(home: SizedBox()));
    Get.to(() => const Scaffold(body: Text('播放页')));
    await tester.pumpAndSettle();
    final output = _FakePlayer();
    final controller = PlPlayerController.forTesting(output)
      ..playerStatus.value = .paused
      ..isFullScreen.value = true;
    final close = controller.onCloseAll();
    await controller.onCloseAll();
    await tester.pump();
    await close;
    await tester.pumpAndSettle();
    controller.restoreVideoOutput();
    expect([
      find.text('播放页').evaluate().length,
      controller.isCloseAll,
      controller.isFullScreen.value,
      controller.videoOutputHidden.value,
      output.disposeCount,
    ], reference['close']);
  });

  final background = jsonDecode(
    File('test/fixtures/offline-background.json').readAsStringSync(),
  );
  final reference = jsonDecode(
    File('test/ref/fate/offline-background').readAsStringSync(),
  );
  for (final sample in background['cases']) {
    final [name, type, action, nativeMs, eventMs] = sample as List;
    test('后台播放后切回前台：$name', () async {
      final output = _FakePlayer();
      output.state
        ..playing = action != 'paused'
        ..duration = const Duration(minutes: 10);
      final controller = PlPlayerController.forTesting(output)
        ..dataSource = type == 'online'
            ? NetworkSource(
                videoSource: 'https://example.test/video',
                audioSource: null,
              )
            : FileSource(
                dir: 'tmp/cache',
                isMp4: type == 'mp4',
                typeTag: '80',
                hasDashAudio: true,
              )
        ..dataStatus.value = .loaded
        ..continuePlayInBackground.value = action != 'disabled';
      const channel =
          'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle';
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      addTearDown(() {
        controller.playerStatus.value = .paused;
        controller.dispose();
        if (action == 'completed') {
          messenger.setMockMessageHandler(channel, null);
        }
      });
      Duration? detail;
      controller.addPositionListener((value) => detail = value);
      final lifecycle = controller.onVideoLifecycleChanged;

      output.emitPosition(Duration(milliseconds: background['startMs']));
      lifecycle(.inactive);
      lifecycle(.paused);
      output.emitPosition(Duration(milliseconds: background['advancedMs']));
      if (action == 'seek') await controller.seekTo(Duration.zero);
      if (action == 'completed') {
        messenger.setMockMessageHandler(
          channel,
          (_) async => const StandardMessageCodec().encodeMessage([null]),
        );
        output.emitCompleted(true);
      }
      output.timePos = (nativeMs / 1000).toString();
      final event = Duration(milliseconds: eventMs);
      if (action == 'early') output.emitPosition(event);
      lifecycle(.inactive);
      lifecycle(.resumed);
      if (action == 'advanced') {
        output.emitPosition(const Duration(seconds: 54));
      }
      if (action != 'early') output.emitPosition(event);
      if (action == 'repeat') output.emitPosition(event);
      expect([
        controller.progress,
        detail?.inMilliseconds,
        output.seeks.map((d) => d.inMilliseconds).toList(),
      ], reference[name]);
      expect(output.opened, isEmpty);
      expect(output.played, isEmpty);
    });
  }

  test('片尾双击只触发一次回到开头和播放', () async {
    final output = _FakePlayer()..opened.add('video');
    output.state
      ..duration = const Duration(seconds: 10)
      ..completed = true;
    final controller = PlPlayerController.forTesting(output)
      ..dataSource = NetworkSource(
        videoSource: 'https://example.org/video',
        audioSource: null,
      );
    addTearDown(() {
      controller.playerStatus.value = .paused;
      controller.dispose();
    });
    await controller.onDoubleTapCenter();
    expect(output.seeks, [Duration.zero]);
    expect(output.played, ['video']);
  });

  test('片尾双击等待 seek 时退出，不重新启动已释放的播放器', () async {
    final output = _FakePlayer()..holdSeek = Completer<void>();
    output.state
      ..duration = const Duration(seconds: 10)
      ..completed = true;
    final controller = PlPlayerController.forTesting(output)
      ..dataSource = NetworkSource(
        videoSource: 'https://example.org/video',
        audioSource: null,
      );
    expect(controller.hasPlaybackBackend, isTrue);
    final tap = controller.onDoubleTapCenter();
    expect(output.seeks, [Duration.zero]);
    controller.playerStatus.value = .paused;
    controller.dispose();
    output.holdSeek!.complete();
    await tap;
    expect(controller.hasPlaybackBackend, isFalse);
    expect(controller.isCompleted, isFalse);
    await controller.onDoubleTapCenter();
    expect(output.played, isEmpty);
    expect(output.seeks, [Duration.zero]);
  });

  test('在线选集逆序返回只打开最后一项，DASH 尊重音频 CDN 开关', () async {
    final results = <Object>[];
    for (final disabled in input['disableAudioCDN']) {
      final audio = makeAudio();
      final player = _FakePlayer();
      VideoUtils.disableAudioCDN = disabled;
      audio.created.complete(player);
      final b = audio.playIndex(1);
      final c = audio.playIndex(2);
      audio.reply(3, input['url']);
      await c;
      audio.reply(2, input['oldUrl']);
      await b;
      results.add([
        player.opened,
        player.played,
        audio.audioItem.value?.item.oid.toInt(),
      ]);
      audio.onClose();
    }
    expect(results, ref['online']);
  });

  test('切换到多分 P 条目后立即下一首，以新条目为准', () async {
    final audio = makeAudio();
    final player = _FakePlayer();
    audio.created.complete(player);
    audio.playlist![1].parts.addAll([
      for (final cid in input['parts'])
        listener.BKArcPart(oid: Int64(2), subId: Int64(cid)),
    ]);
    final first = audio.playIndex(1);
    expect(audio.playNext(), isTrue);
    expect([
      audio.index,
      audio.oid.toInt(),
      audio.subId.single.toInt(),
    ], ref['part']);
    audio.reply(input['parts'][1], input['url']);
    await player.opening.future;
    audio.reply(input['parts'][0], input['oldUrl']);
    await first;
    expect(player.opened, [input['url']]);
    audio.onClose();
  });

  test('离线播放列表混合纯音频和旧视频，按实际音轨路径切换', () async {
    final audio = makeAudio(offline: true);
    final player = _FakePlayer();
    audio.offlinePlaylist![0] = BiliDownloadEntryInfo(
      mediaType: 2,
      audioOnly: true,
      hasDashAudio: true,
      typeTag: 'audio-30280',
      audioQuality: 30280,
      isCompleted: true,
      totalBytes: 12,
      downloadedBytes: 12,
      title: '音频',
      cover: '',
      preferedVideoQuality: 80,
      guessedTotalBytes: 0,
      totalTimeMilli: 8000,
      danmakuCount: 0,
      avid: 1,
      bvid: 'BV12gYjzxEix',
      pageData: PageInfo(cid: 1, page: 1, hasAlias: false, tid: 1),
    )..entryDirPath = 'tmp/cache-1';
    audio.created.complete(player);
    await audio.playIndex(0);
    await audio.playIndex(1);
    expect(
      player.played.first.replaceAll(Platform.pathSeparator, '/'),
      endsWith('audio-30280/audio.m4s'),
    );
    expect(player.played.last, endsWith('0.mp4'));
    audio.onClose();
  });

  test('缓存首次创建期间 A→B→A 只打开一次最新条目', () async {
    final audio = makeAudio(offline: true);
    final player = _FakePlayer();
    final first = audio.playIndex(0);
    await audio.creating.future;
    final others = [for (final i in input['duringCreate']) audio.playIndex(i)];
    audio.created.complete(player);
    await Future.wait([first, ...others]);
    expect([
      audio.creates,
      player.opened.length,
      player.played.length,
      audio.offlineItem.value?.cid,
    ], ref['create']);
    expect(player.played.single, contains('cache-1'));
    audio.onClose();
  });

  test('打开缓存时切换只播放最新项，退出后不播放', () async {
    final result = <Object>[];
    for (final action in input['duringOpen']) {
      final audio = makeAudio(offline: true);
      final player = _FakePlayer()..holdOpen = Completer<void>();
      audio.created.complete(player);
      final first = audio.playIndex(0);
      await player.opening.future;
      Future<void>? next;
      if (action == 'close') {
        audio.onClose();
      } else {
        next = audio.playIndex(1);
      }
      player.holdOpen!.complete();
      await first;
      await next;
      result.add([
        player.opened.length,
        player.played.length,
        player.played.any((uri) => uri.contains('cache-2')),
      ]);
      if (action != 'close') audio.onClose();
    }
    expect(result, ref['open']);
  });

  test('创建播放器期间退出会释放迟到的播放器', () async {
    final audio = makeAudio(offline: true);
    final player = _FakePlayer();
    final first = audio.playIndex(0);
    await audio.creating.future;
    audio.onClose();
    audio.created.complete(player);
    await first;
    expect([
      player.disposeCount,
      player.opened.length,
      player.played.length,
    ], ref['close']);
  });

  testWidgets('audio progress writes back only while audio page is active', (
    tester,
  ) async {
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: '/',
        getPages: [
          GetPage(
            name: '/',
            page: () => const Scaffold(body: SizedBox()),
          ),
          GetPage(
            name: '/audio',
            page: () => const Scaffold(body: SizedBox()),
          ),
        ],
      ),
    );
    final mediaPlayer = _FakePlayer();
    final playerController = PlPlayerController.forTesting(mediaPlayer);
    const heroTag = 'video-audio-sync';
    final videoController =
        VideoDetailController(
            playerController: playerController,
          )
          ..args = {}
          ..bvid = 'BV1audioSync'
          ..aid = 12345
          ..cid = 67890.obs
          ..heroTag = heroTag
          ..videoType = VideoType.ugc
          ..isPlayAll = false
          ..isFileSource = false
          ..isVertical = false.obs
          ..minVideoHeight = 360
          ..maxVideoHeight = 720
          ..autoPlay = true
          ..videoUrl = 'https://test.invalid/video'
          ..audioUrl = 'https://test.invalid/audio'
          ..data = PlayUrlModel(timeLength: 600000)
          ..firstVideo = VideoItem(
            id: 64,
            quality: VideoQuality.high720,
            width: 1280,
            height: 720,
          )
          ..playedTime = const Duration(seconds: 15);
    PlPlayerController.setPlayCallBack(
      null,
      playOwner: (tag: heroTag, type: null),
    );

    videoController.syncPositionFromAudio(const Duration(seconds: 99));
    expect(videoController.playedTime, const Duration(seconds: 15));
    expect(videoController.consumePendingAudioSyncPosition(), isNull);

    videoController.toAudioPage();
    await tester.pumpAndSettle();

    final audioPlayer = _FakePlayer()
      ..state.duration = const Duration(minutes: 10);
    final audioController = AudioController()
      ..attachForTesting(
        testPlayer: audioPlayer,
        videoDetailController: videoController,
      );

    audioPlayer.emitCompleted(false);
    expect(videoController.playedTime, const Duration(seconds: 15));

    await audioController.onSeek(const Duration(seconds: 125));
    expect(videoController.playedTime, const Duration(seconds: 125));

    audioPlayer.emitPosition(const Duration(seconds: 130));
    expect(videoController.playedTime, const Duration(seconds: 130));

    final synced = videoController.consumePendingAudioSyncPosition();
    expect(synced, const Duration(seconds: 130));
    audioPlayer.emitPosition(const Duration(seconds: 131));
    expect(videoController.playedTime, const Duration(seconds: 130));

    audioController.onClose();
    await mediaPlayer.dispose();
  });
}
