import 'dart:async';
import 'dart:io';

import 'package:PiliPlus/models/common/sponsor_block/action_type.dart';
import 'package:PiliPlus/models/common/sponsor_block/segment_model.dart';
import 'package:PiliPlus/models/common/sponsor_block/segment_type.dart';
import 'package:PiliPlus/models/common/sponsor_block/skip_type.dart';
import 'package:PiliPlus/models_new/sponsor_block/segment_item.dart';
import 'package:PiliPlus/pages/sponsor_block/block_mixin.dart';
import 'package:PiliPlus/plugin/pl_player/backends/media3_hdr.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:media_kit/media_kit.dart';

import '../fixtures/upstream_20261229/samples.dart';

class _BlockConfig with BlockConfigMixin {
  @override
  bool get enablePgcSkip => false;
}

class _Playback extends GetxController with BlockMixin {
  final positions = StreamController<Duration>(sync: true);
  final volumeEvents = <bool>[];
  final seeks = <Duration>[];
  @override
  double blockPlaybackRate = 1;
  @override
  bool canAutoSkip = true;
  @override
  bool get offersManualBlockActions => true;
  final prompts = <String>[];
  @override
  void onAddItem(Object item) => prompts.add('prompt');
  @override
  final blockConfig = _BlockConfig();
  @override
  final RxString videoLabel = ''.obs;
  @override
  Player? get player => null;
  @override
  Stream<Duration> get positionStream => positions.stream;
  @override
  final timeLength = 10000;
  @override
  final autoPlay = false;
  @override
  final preInitPlayer = true;
  @override
  final isUgc = true;
  @override
  int currPosInMilliseconds = 0;

  void move(int milliseconds) {
    currPosInMilliseconds = milliseconds;
    positions.add(Duration(milliseconds: milliseconds));
  }

  @override
  VoidCallback muteBlockOutput() {
    volumeEvents.add(true);
    return () => volumeEvents.add(false);
  }

  @override
  Future<void> seekTo(
    Duration duration, {
    bool userInitiated = true,
  }) async => seeks.add(duration);
}

SegmentItemModel _segment(
  String? action,
  int start,
  int end, {
  String category = 'sponsor',
}) => SegmentItemModel(
  category: category,
  actionType: action,
  segment: [start, end],
  uuid: '$category-$action-$start',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final directory = await Directory('tmp').createTemp('sb-playback-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
    await GStorage.setting.putAll({
      SettingBoxKey.blockTrack: false,
      SettingBoxKey.blockLimit: 1.0,
    });
    addTearDown(() async {
      await Hive.close();
      await directory.delete(recursive: true);
    });
  });

  for (final (i, row) in (samples['segments'] as List).indexed) {
    test('空降助手：${row['name']}', () async {
      final mode = SkipType.values.byName(row['mode'] ?? 'alwaysSkip');
      await GStorage.setting.putAll({
        SettingBoxKey.blockLimit: 0.0,
        SettingBoxKey.blockSettings: List.filled(
          SegmentType.values.length,
          mode.index,
        ),
      });
      final playback = _Playback()
        ..blockPlaybackRate = (row['rate'] as num? ?? 1).toDouble();
      addTearDown(() async {
        playback.resetBlock();
        await playback.positions.close();
        await GStorage.setting.delete(SettingBoxKey.blockSettings);
        await GStorage.setting.put(SettingBoxKey.blockLimit, 1.0);
      });
      playback.handleSBData([
        for (final span in row['spans']) _segment('skip', span[0], span[1]),
      ]);
      for (final tick in row['ticks']) {
        playback.move(tick);
      }
      expect([
        ...playback.seeks.map((s) => s.inMilliseconds),
        ...playback.prompts,
      ], expected['segments'][i]);
    });
  }

  test('片头保留百毫秒内衔接容差，间隔达到百毫秒时停止', () {
    final playback = _Playback();
    addTearDown(() async {
      playback.resetBlock();
      await playback.positions.close();
    });
    playback.handleSBData([
      _segment('skip', 2199, 3500),
      _segment('skip', 0, 1000),
      _segment('skip', 1099, 2099),
    ]);
    expect(playback.getFirstSegment()?.inMilliseconds, 2099);
    expect(playback.getFirstSegment(), isNull);
  });

  test('用户拖出静音区立即恢复，目标处的自动跳过不抢进度', () {
    final playback = _Playback();
    addTearDown(() async {
      playback.resetBlock();
      await playback.positions.close();
    });
    playback
      ..handleSBData([_segment('mute', 0, 1200), _segment('skip', 1400, 2900)])
      ..move(900)
      ..canAutoSkip = false
      ..move(1420)
      ..canAutoSkip = true
      ..move(1440);
    expect(playback.volumeEvents, [true, false]);
    expect(playback.seeks, isEmpty);
  });

  test('静音片段不空降，重叠片段结束后才恢复声音', () {
    final playback = _Playback();
    addTearDown(() async {
      playback.resetBlock();
      await playback.positions.close();
    });
    playback.handleSBData([
      _segment('mute', 0, 400, category: 'jumpscare'),
      _segment('mute', 250, 800),
      _segment('skip', 1200, 2500),
    ]);
    expect(playback.getFirstSegment(), isNull);

    playback.move(10);
    expect(playback.volumeEvents, [true]);
    playback
      ..move(300)
      ..move(420);
    expect(playback.volumeEvents, [true]);
    playback
      ..move(850)
      ..move(150);
    expect(playback.volumeEvents, [true, false]);
    expect(playback.seeks, isEmpty);

    playback.move(1300);
    expect(playback.seeks, [const Duration(milliseconds: 2500)]);
  });

  test('整片标签和精彩时刻分别显示，旧片段仍按原格式识别', () {
    final playback = _Playback();
    addTearDown(() async {
      playback.resetBlock();
      await playback.positions.close();
    });
    final poi = _segment('poi', 1200, 1200, category: 'poi_highlight');
    playback.handleSBData([
      _segment('full', 0, 10000, category: 'exclusive_access'),
      _segment('unknown', 0, 8000),
      poi,
    ]);
    expect(playback.videoLabel.value, SegmentType.exclusive_access.title);
    final marker = playback.segmentProgressList.single;
    expect(marker.start, 0.12);
    expect(marker.end, marker.start);
    final point = SegmentModel.fromItemModel(poi, playback.blockConfig);
    expect(point.segment, (1200, 1200));
    expect(point.skipType, SkipType.showOnly);
    expect(
      SegmentModel.fromItemModel(
        _segment(null, 0, 4200, category: 'intro'),
        playback.blockConfig,
      ).action,
      ActionType.skip,
    );
  });

  test('Media3 静音期间调整音量，离开片段后恢复新音量', () async {
    const channel = MethodChannel('com.maxzrb.piliexo/media3_hdr');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final levels = <double>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'setVolume');
      levels.add(call.arguments['volume'] as double);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    final player = HdrMedia3Controller();
    await player.setVolume(0.7);
    await player.setBlockMuted(true);
    await player.setVolume(0.3);
    await player.setBlockMuted(false);

    expect(levels, [0.7, 0.0, 0.0, 0.3]);
  });
}
