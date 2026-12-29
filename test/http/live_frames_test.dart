import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:PiliPlus/tcp/live.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/upstream_20261229/samples.dart';

Uint8List frame(int length, int header, int total, {int version = 1}) =>
    (ByteData(length)
          ..setUint32(0, total)
          ..setUint16(4, header)
          ..setUint16(6, version)
          ..setUint32(8, 5)
          ..setUint32(12, 1))
        .buffer
        .asUint8List();

void main() {
  test('直播头最短 16 字节，允许只解析完整头', () {
    for (var n = 0; n < 16; n++) {
      expect(PackageHeaderRes.fromBytesData(Uint8List(n)), isNull);
    }
    expect([
      for (final row in samples['live'])
        PackageHeaderRes.fromBytesData(frame(row[0], row[1], row[2]))
            ?.totalSize,
    ], expected['live']['sizes']);
  });
  test('截断帧不分发，扩展头压缩帧按序分发内层消息', () {
    final events = <int>[];
    final stream = LiveMessageStream(
      streamToken: 'token',
      roomId: 1,
      uid: 2,
      servers: [],
    )..addEventListener((data) => events.add(data['id']));
    addTearDown(stream.close);
    for (var n = 10; n < 16; n++) {
      stream.onData(Uint8List(n));
    }
    stream
      ..onData(frame(16, 16, 999))
      ..onData('bad');
    final body = <int>[];
    for (final id in [1, 2]) {
      final json = utf8.encode(jsonEncode({'id': id}));
      body
        ..addAll(frame(16, 16, 16 + json.length))
        ..addAll(json);
    }
    final compressed = zlib.encode(body);
    stream.onData(
      Uint8List.fromList([
        ...frame(20, 20, 20 + compressed.length, version: 2),
        ...compressed,
        0,
      ]),
    );
    expect(events, expected['live']['events']);
  });
}
