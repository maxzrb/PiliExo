import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/plugin/pl_player/utils/mpv_audio_recovery.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:media_kit/media_kit.dart';

class _Player extends Fake implements NativePlayer {
  final actions = <String>[];
  Completer<void>? hold;

  @override
  bool disposed = false;

  @override
  final state = PlayerState()
    ..playing = true
    ..duration = const Duration(seconds: 100)
    ..buffer = const Duration(seconds: 85);

  @override
  final current = [
    const Media(
      'video',
      extras: {
        'audio-files-append': '%3%old',
        'lavfi-complex': 'filter',
      },
    ),
  ];

  @override
  Future<void> command(List<String> args) async {
    actions.add('${state.position.inSeconds}:${args.join(' ')}');
  }

  @override
  Future<void> open(
    Playable playable, {
    bool play = true,
    bool synchronized = true,
  }) async {
    final media = playable as Media;
    expect(play, isTrue);
    expect(media.uri, 'video');
    expect(media.start, state.position);
    expect(media.extras, {
      'audio-files-append': '%6%配音',
      'lavfi-complex': 'filter',
    });
    current[0] = media;
    actions.add('${media.start!.inSeconds}:open');
    await hold?.future;
  }
}

void main() {
  test('音频设备失效与分轨提前结束分别恢复，正常中断不重开', () async {
    final rows = jsonDecode(
      File('test/fixtures/mpv_audio_recovery.json').readAsStringSync(),
    ) as List;
    final actual = <String>[];
    for (final row in rows.cast<List>()) {
      var audio = MpvAudioRecovery()..output = 'audiotrack';
      final player = _Player();
      String? url = '配音';
      Future<void>? pending;
      for (final event in row.skip(1)) {
        switch (event) {
          case 'new':
            audio = MpvAudioRecovery()..output = 'audiotrack';
          case 'local':
            url = null;
          case 'embedded':
            player.current[0] = const Media('video');
          case 'start':
            audio.startFile();
          case 'hold':
            player.hold = Completer<void>();
          case 'replace':
            player.current[0] = const Media('video');
            player.hold!.complete();
            await pending;
          case 'aaudio':
            audio.output = 'aaudio';
          case 'dead':
            audio.onOutputLog(
              'AudioTrack.write failed with ERROR_DEAD_OBJECT. Recreating AudioTrack...',
            );
          case 'recreate-failed':
            audio.onOutputLog('AudioTrack_Recreate failed');
          case 'underrun':
            audio.onOutputLog('Audio device underrun detected.');
          case 'pause':
            player.state.playing = false;
          case 'play':
            player.state.playing = true;
          case 'end':
            player.state.completed = true;
          case 'seek':
            audio.seeking = true;
          case 'ready':
            audio.seeking = false;
          case 'switch':
            audio.switchingTrack = true;
          case 'mute':
            audio.muted = true;
          case 'buffer':
            player.state.buffering = true;
          case [int position, final pts]:
            player.state.position = Duration(seconds: position);
            audio.audioPts = (pts as num?)?.toDouble();
            final action = audio.check(
              player,
              externalAudio: url,
              onReopened: () => player.actions.add('subtitle'),
            );
            if (player.hold != null && action != null) {
              expect(pending, isNull);
              pending = action;
            } else {
              await action;
            }
          default:
            fail('未知事件 $event');
        }
      }
      final actions = player.actions;
      actual.add('${row.first} ${actions.isEmpty ? '-' : actions.join(' ')}');
    }
    expect(actual, File('test/ref/fate/mpv-audio-recovery').readAsLinesSync());
  });
}
