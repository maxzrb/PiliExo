import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/utils/live_cdn_probe.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final input = jsonDecode(
    File('test/fixtures/live-probe-response.json').readAsStringSync(),
  ) as List;
  final ref = jsonDecode(
    File('test/ref/fate/live-probe-response').readAsStringSync(),
  ) as Map;
  for (final row in input) {
    final name = row['case'] as String;
    test('HLS 探测 $name', () async {
      final nodes = row['nodes'] as List;
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      final replies = <Future<void>>[];
      Future<void> reply(HttpRequest request) async {
        final node = nodes[int.parse(request.uri.pathSegments.first)];
        if (node[2] > 0) {
          await Future<void>.delayed(Duration(milliseconds: node[2]));
        }
        if (node[1] == null) {
          request.response
            ..bufferOutput = false
            ..write('#EXT');
          await request.response.flush();
          return;
        }
        request.response
          ..statusCode = node[0]
          ..headers.contentType = ContentType.parse(
            'application/vnd.apple.mpegurl',
          )
          ..write(node[1]);
        await request.response.close();
      }

      final subscription = server.listen((req) => replies.add(reply(req)));
      addTearDown(() async {
        await Future.wait(replies);
        await server.close(force: true);
        await subscription.cancel();
      });
      final events = <String>[];
      final stopped = Completer<void>();
      final watch = Stopwatch()..start();
      final selected = await pickFastestLiveCdn(
        urls: [
          for (var i = 0; i < nodes.length; i++)
            'http://127.0.0.1:${server.port}/$i/live.m3u8',
        ],
        preferredIndex: row['preferred'],
        budget: Duration(milliseconds: row['budgetMs']),
        trace: (event) {
          events.add(event);
          if (event.contains('index=1 error') ||
              event.contains('index=1 invalid')) {
            stopped.complete();
          }
        },
      );
      watch.stop();
      if (nodes[1][1] == null) {
        // 选出赢家之后，仍然要关闭只发了半行正文的连接。
        await stopped.future.timeout(const Duration(seconds: 3));
      }
      final actual = [
        selected,
        events.any((e) => e.contains('cdn.probe timeout')),
      ];
      // 已收到全部失败响应时可以直接回退，无需等到截止时间。
      printOnFailure('$name ${watch.elapsedMilliseconds} ms $events');
      expect(actual, ref[name]);
    });
  }
}
