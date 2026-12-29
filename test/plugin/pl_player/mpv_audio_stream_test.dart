import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/http/browser_ua.dart';
import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/plugin/pl_player/backends/mpv_audio_stream.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.maxzrb.piliexo/mpv_audio');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  Future<List<Object?>> renew(String uri) async {
    const codec = StandardMethodCodec();
    final response = Completer<List<Object?>>();
    await messenger.handlePlatformMessage(
      channel.name,
      codec.encodeMethodCall(MethodCall('refresh', uri)),
      (bytes) => response.complete(codec.decodeEnvelope(bytes!) as List),
    );
    return response.future;
  }

  test('只在原生节点耗尽时取址，切源后丢弃迟到的签名', () async {
    final fixture = jsonDecode(
      File('test/fixtures/mpv_audio_stream.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final uri = fixture['uri'] as String;
    final urls = List<String>.from(fixture['urls'] as List);
    final fresh = List<String>.from(fixture['fresh'] as List);
    final actual = StringBuffer();
    for (final mode in fixture['cases'] as List) {
      final events = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        events.add(call.method);
        switch (call.method) {
          case 'install':
            expect(call.arguments, 1234);
            return true;
          case 'prepare':
            expect(call.arguments, {
              'urls': urls,
              'userAgent': BrowserUa.pc,
              'referer': HttpString.baseUrl,
            });
            return uri;
          case 'clock':
            expect(call.arguments, [uri, 12345, 2.0]);
            return null;
          case 'release':
            expect(call.arguments, uri);
            return null;
          default:
            fail(call.method);
        }
      });
      expect(await MpvAudioStream.install(1234), isTrue);
      final started = Completer<void>();
      final signature = Completer<List<String>>();
      final stream = await MpvAudioStream.prepare((
        urls: urls,
        refresh: () {
          events.add('refresh');
          started.complete();
          return signature.future;
        },
      ));
      expect(stream!.uri, uri);
      var result = <Object?>[];
      if (mode == 'playing') {
        stream
          ..updateClock(double.nan, 2)
          ..updateClock(12.345, 0)
          ..updateClock(12.345, 2);
      }
      if (mode == 'release-before-renew') {
        stream.close();
        result = await renew(uri);
      } else if (mode != 'normal' && mode != 'playing') {
        final pending = renew(uri);
        await started.future;
        if (mode == 'release-during-renew') stream.close();
        signature.complete(fresh);
        result = await pending;
      }
      stream
        ..close()
        ..updateClock(12.345, 2);
      actual.writeln(
        '$mode | ${events.join(' ')} | ${result.isEmpty ? '-' : result.single}',
      );
    }
    expect(
      actual.toString().trim(),
      File('test/ref/fate/mpv-audio-stream').readAsLinesSync().join('\n'),
    );
  });

  test('注册失败或通道未绑定时保留直连', () async {
    expect(await MpvAudioStream.install(1), isFalse);
    messenger.setMockMethodCallHandler(channel, (_) {
      throw PlatformException(code: 'unavailable');
    });
    expect(await MpvAudioStream.install(1), isFalse);
    expect(
      await MpvAudioStream.prepare((
        urls: ['https://one.example/12.m4s'],
        refresh: () async => <String>[],
      )),
      isNull,
    );
  });
}
