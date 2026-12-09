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
  final probes = <Future<void>>[];

  Future<void> probe(int index) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 2)
      ..idleTimeout = const Duration(seconds: 2);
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
      var bytes = 0;
      await for (final chunk in response) {
        bytes += chunk.length;
        if (bytes >= 64 * 1024) break;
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
      client.close(force: true);
    }
  }

  for (var index = 0; index < urls.length; index++) {
    probes.add(probe(index));
  }
  final timer = Timer(budget, () {
    if (!winner.isCompleted) {
      trace?.call('cdn.probe timeout budget=${budget.inMilliseconds}ms');
      winner.complete(preferredIndex);
    }
  });
  final selected = await winner.future;
  timer.cancel();
  // 未完成的探测继续预热边缘，不阻塞起播。
  unawaited(Future.wait(probes));
  return selected;
}
