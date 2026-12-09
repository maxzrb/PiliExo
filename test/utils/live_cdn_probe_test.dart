import 'dart:io';

import 'package:PiliPlus/utils/live_cdn_probe.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('并发探测选择最先返回的 HLS 节点', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final subscription = server.listen((request) async {
      final delay =
          int.tryParse(request.uri.queryParameters['delay'] ?? '') ?? 0;
      await Future<void>.delayed(Duration(milliseconds: delay));
      request.response
        ..statusCode = HttpStatus.ok
        ..headers.contentType = ContentType.parse(
          'application/vnd.apple.mpegurl',
        )
        ..write('#EXTM3U\n');
      await request.response.close();
    });

    final host = 'http://127.0.0.1:${server.port}';
    final selected = await pickFastestLiveCdn(
      urls: [
        '$host/live.m3u8?delay=300',
        '$host/live.m3u8?delay=30',
      ],
      preferredIndex: 0,
      budget: const Duration(seconds: 1),
    );

    expect(selected, 1);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    await subscription.cancel();
    await server.close(force: true);
  });

  test('所有节点都超时后回到用户选择', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final subscription = server.listen((request) async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      request.response
        ..statusCode = HttpStatus.ok
        ..write('#EXTM3U\n');
      await request.response.close();
    });

    final host = 'http://127.0.0.1:${server.port}';
    final selected = await pickFastestLiveCdn(
      urls: [
        '$host/live.m3u8?x=1',
        '$host/live.m3u8?x=2',
      ],
      preferredIndex: 1,
      budget: const Duration(milliseconds: 100),
    );

    expect(selected, 1);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    await subscription.cancel();
    await server.close(force: true);
  });

  test('只有一个节点时不发起探测', () async {
    expect(
      await pickFastestLiveCdn(
        urls: ['http://127.0.0.1:9/single.m3u8'],
        preferredIndex: 0,
      ),
      0,
    );
  });
}
