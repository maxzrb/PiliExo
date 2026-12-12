import 'dart:async';
import 'dart:io';

import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
import 'package:PiliPlus/models/video/play/url.dart';
import 'package:PiliPlus/pages/audio/controller.dart';
import 'package:PiliPlus/pages/video/controller.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_kit/media_kit.dart';

class _FakePlayer extends Fake implements NativePlayer {
  @override
  final state = PlayerState();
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
    state.position = position;
  }

  @override
  Future<void> dispose() async {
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
