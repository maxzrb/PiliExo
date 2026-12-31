import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/models_new/video/video_detail/data.dart';
import 'package:PiliPlus/pages/video/widgets/muted_background_actions.dart';
import 'package:PiliPlus/services/audio_handler.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:audio_service/audio_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_volume_controller/flutter_volume_controller.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final samples = jsonDecode(
    File('test/fixtures/background-playback.json').readAsStringSync(),
  );
  final reference = jsonDecode(
    File('test/ref/fate/background-playback').readAsStringSync(),
  );
  late Directory directory;
  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('background-playback-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
  });
  tearDownAll(() async {
    await GStorage.setting.close();
    await directory.delete(recursive: true);
  });

  for (final row in samples['session']) {
    final [name, status, speed, start, actual, elapsed] = row as List;
    test('回前台时校准系统媒体进度 $name', () {
      final service = VideoPlayerServiceHandler()
        ..onVideoDetailChange(VideoDetailData(title: '离线视频'), 1, 'local');
      addTearDown(service.clear);
      service.enableBackgroundPlay = status != 'closed';
      if (status == 'audio') service.onPlay = () async {};
      final paused = status == 'paused';
      final previous = PlaybackState(
        processingState: status == 'buffering'
            ? AudioProcessingState.buffering
            : AudioProcessingState.ready,
        updatePosition: Duration(milliseconds: start),
        updateTime: DateTime.now().subtract(Duration(milliseconds: elapsed)),
        speed: (speed as num).toDouble(),
        playing: !paused,
      );
      service.playbackState.add(previous);
      var seeks = 0;
      service.onSeek = (_) async {
        seeks++;
      };
      final lag = service.syncResumedPosition(Duration(milliseconds: actual));
      final result = service.playbackState.value;
      expect([
        !identical(previous, result),
        result.updatePosition.inMilliseconds,
      ], reference[name]);
      expect(lag != null, !identical(previous, result));
      expect(result.speed, previous.speed);
      expect(result.playing, previous.playing);
      expect(seeks, 0);
      if (lag != null) {
        expect(lag.inSeconds, greaterThanOrEqualTo(5));
        expect(service.syncResumedPosition(result.updatePosition), isNull);
      }
    });
  }

  for (final row in samples['actions']) {
    final [name, volume, pip] = row as List;
    testWidgets('静音后台播放操作 $name', (tester) async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      final calls = <String>[];
      final response = Completer<String?>();
      final messenger = tester.binding.defaultBinaryMessenger;
      const channel = FlutterVolumeController.methodChannel;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call.method);
        if (call.method == 'getVolume') return response.future;
        expect(call.arguments['step'], isNull);
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      await tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: MutedBackgroundActions(
              onPictureInPicture: pip ? () => calls.add('pip') : null,
            ),
          ),
        ),
      );
      final window = find.text('亮屏用画中画');
      final raise = find.text('媒体音量加一格');
      expect(window, pip ? findsOneWidget : findsNothing);
      expect(raise, findsOneWidget);
      if (name == 'window') {
        await tester.tap(window);
      } else if (name != 'ignore') {
        await tester.tap(raise);
        if (name == 'double') await tester.tap(raise);
        if (name == 'dismiss') await tester.pumpWidget(const SizedBox());
      }
      if (name == 'inactive') {
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.inactive,
        );
        addTearDown(() {
          tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.resumed,
          );
        });
      }
      response.complete(volume);
      await tester.pumpAndSettle();
      expect(calls, reference[name]);
    });
  }
}
