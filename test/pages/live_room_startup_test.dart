import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/models_new/live/live_room_play_info/codec.dart';
import 'package:PiliPlus/models_new/live/live_room_play_info/stream.dart'
    as live;
import 'package:PiliPlus/pages/live_room/controller.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_requests.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

class _LiveRoom extends LiveRoomController {
  _LiveRoom() : super('live-startup', roomId: 1);

  final opening = Completer<void>();
  final selection = Completer<int>();
  @override
  Future<int> selectLiveCdn(CodecItem item, int preferredIndex) =>
      selection.future;
  bool? viewReadyAtOpen;
  int playerInitCount = 0;

  @override
  Future<void> playerInit({
    required PlaybackRequest request,
    bool autoplay = true,
    bool autoFullScreenFlag = false,
  }) {
    playerInitCount++;
    viewReadyAtOpen = isLoaded.value;
    return opening.future;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;

  setUpAll(() async {
    directory = await Directory('tmp').createTemp('live-startup-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
    GStorage.video = await Hive.openBox('video');
  });
  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  final sample = jsonDecode(
    File('test/fixtures/live-line-selection.json').readAsStringSync(),
  );
  final reference = jsonDecode(
    File('test/ref/fate/live-line-selection').readAsStringSync(),
  );

  _LiveRoom createRoom() => _LiveRoom()
    ..isVertical.value = true
    ..stream = [
      live.Stream.fromJson({
        'protocol_name': 'http_hls',
        'format': [
          {
            'format_name': 'ts',
            'codec': [
              {
                'codec_name': 'avc',
                'current_qn': 80,
                'accept_qn': [80],
                'base_url': sample['path'],
                'url_info': [
                  for (final host in sample['hosts'])
                    {'host': host, 'extra': ''},
                ],
              },
            ],
          },
        ],
      }, null),
    ];

  test('自动选线后菜单与播放地址一致', () async {
    final room = createRoom();
    final startup = room.initLiveUrl(
      autoCdn: true,
      liveUrlIndex: sample['preferred'],
    );
    room.selection.complete(sample['selected']);
    room.opening.complete();
    await startup;
    expect([room.liveUrlIndex, room.videoUrl, room.playerInitCount], reference);
  });

  test('手动选线优先于晚到的自动探测，切页后取消选线', () async {
    final input = jsonDecode(
      File('test/fixtures/live-switch.json').readAsStringSync(),
    );
    final ref = jsonDecode(
      File('test/ref/fate/live-switch').readAsStringSync(),
    );
    final result = <Object?>[];
    for (final action in input['actions']) {
      final room = createRoom();
      final first = room.initLiveUrl(autoCdn: true);
      if (action == 'manual') {
        room.opening.complete();
        await room.initLiveUrl(liveUrlIndex: input['manual']);
      } else {
        room.coverPlayback();
      }
      room.selection.complete(input['probe']);
      await first;
      result.add([
        room.liveUrlIndex,
        room.videoUrl,
        room.playerInitCount,
        room.isLoaded.value,
      ]);
    }
    expect(result, ref);
  });

  test('直播媒体打开前就允许视图挂载', () async {
    final room = _LiveRoom()
      ..isVertical.value = true
      ..stream = [
        live.Stream.fromJson({
          'protocol_name': 'http_stream',
          'format': [
            {
              'format_name': 'flv',
              'codec': [
                {
                  'codec_name': 'avc',
                  'current_qn': 80,
                  'accept_qn': [80],
                  'base_url': '/room.flv',
                  'url_info': [
                    {'host': 'https://example.org', 'extra': ''},
                  ],
                },
              ],
            },
          ],
        }, null),
      ];
    final startup = room.initLiveUrl();

    expect(room.viewReadyAtOpen, isTrue);
    expect(room.isLoaded.value, isTrue);
    expect(room.videoUrl, 'https://example.org/room.flv');
    expect(room.opening.isCompleted, isFalse);

    room.opening.complete();
    await startup;
  });

  test('直播多 CDN 起播后不再自动重建播放器', () async {
    final room = _LiveRoom()
      ..isVertical.value = true
      ..stream = [
        live.Stream.fromJson({
          'protocol_name': 'http_stream',
          'format': [
            {
              'format_name': 'flv',
              'codec': [
                {
                  'codec_name': 'avc',
                  'current_qn': 80,
                  'accept_qn': [80],
                  'base_url': '/room.flv',
                  'url_info': [
                    {'host': 'https://one.example.org', 'extra': ''},
                    {'host': 'https://two.example.org', 'extra': ''},
                  ],
                },
              ],
            },
          ],
        }, null),
      ];
    final startup = room.initLiveUrl(autoCdn: true);
    room.opening.complete();
    await startup;
    await Future<void>.delayed(const Duration(milliseconds: 2200));

    expect(room.playerInitCount, 1);
  });
}
