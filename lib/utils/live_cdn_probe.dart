import 'dart:async';
import 'dart:io';

import 'package:PiliPlus/http/browser_ua.dart';
import 'package:PiliPlus/http/constants.dart';

/// 直播 HLS 主清单冷启动时，不同 CDN 节点的首字节可能相差数秒。
/// 并发请求候选节点，选最先返回的节点，同时预热该节点的清单缓存。
Future<int> pickFastestLiveCdn({
  required List<String> urls,
  required int preferredIndex,
  Duration budget = const Duration(milliseconds: 1500),
  void Function(String)? trace,
}) async {
  if (urls.length <= 1) return preferredIndex;

  final winner = Completer<int>();
  final clients = <HttpClient>{};
  final timer = Timer(budget, () {
    if (!winner.isCompleted) {
      trace?.call('cdn.probe timeout budget=${budget.inMilliseconds}ms');
      winner.complete(preferredIndex);
    }
    // 已选出节点时也要终止仍在等响应头或正文的预热连接。
    for (final client in clients.toList()) {
      client.close(force: true);
    }
  });

  Future<void> probe(int index) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 2)
      ..idleTimeout = const Duration(seconds: 2);
    clients.add(client);
    final watch = Stopwatch()..start();
    try {
      final url = urls[index];
      final request = await client.getUrl(Uri.parse(url));
      request.headers.set(HttpHeaders.userAgentHeader, BrowserUa.pc);
      request.headers.set(HttpHeaders.refererHeader, HttpString.baseUrl);
      final response = await request.close();
      if (response.statusCode != HttpStatus.ok) {
        trace?.call(
          'cdn.probe index=$index code=${response.statusCode} '
          'ms=${watch.elapsedMilliseconds}',
        );
        return;
      }
      // 首行可能跨网络分块，最多保留清单头和换行，避免缓存整份正文。
      const header = '#EXTM3U';
      final prefix = <int>[];
      var bytes = 0;
      await for (final chunk in response) {
        bytes += chunk.length;
        if (prefix.length < header.length + 2) {
          prefix.addAll(chunk.take(header.length + 2 - prefix.length));
        }
        if (bytes >= 64 * 1024) break;
      }
      final line = String.fromCharCodes(prefix);
      if (line != header &&
          !line.startsWith('$header\n') &&
          !line.startsWith('$header\r\n')) {
        trace?.call('cdn.probe index=$index invalid playlist');
        return;
      }
      trace?.call(
        'cdn.probe index=$index ok bytes=$bytes ms=${watch.elapsedMilliseconds}',
      );
      if (!winner.isCompleted) winner.complete(index);
    } catch (error) {
      trace?.call(
        'cdn.probe index=$index error ms=${watch.elapsedMilliseconds} '
        'error=$error',
      );
    } finally {
      clients.remove(client);
      client.close(force: true);
    }
  }

  Future<void> warmUp() async {
    await Future.wait([for (var i = 0; i < urls.length; i++) probe(i)]);
    timer.cancel();
    if (!winner.isCompleted) winner.complete(preferredIndex);
  }

  unawaited(warmUp());
  return winner.future;
}
