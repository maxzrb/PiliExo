import 'dart:async';

import 'package:PiliPlus/http/browser_ua.dart';
import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:flutter/services.dart';

/// 每条音轨只有一个原生地址，重试和跳转不改变 mpv 的音轨 ID。
class MpvAudioStream {
  MpvAudioStream._(this.uri);

  static const _channel = OptionalMethodChannel('com.maxzrb.piliexo/mpv_audio');
  static final _refreshers = <String, Future<List<String>> Function()>{};
  final String uri;

  // 插件不可用时保留原有 mpv 直连路径，关闭期间也可能已解绑通道。
  static Future<T?> _invoke<T>(String method, Object arguments) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on PlatformException {
      return null;
    }
  }

  // 只在播放器创建后、交给页面之前注册一次，避免使用已释放的原生句柄。
  static Future<bool> install(int handle) async {
    _channel.setMethodCallHandler(_onMethod);
    return await _invoke<bool>('install', handle) ?? false;
  }

  static Future<List<String>> _onMethod(MethodCall call) async {
    if (call.method != 'refresh') throw MissingPluginException();
    final uri = call.arguments as String;
    final refresh = _refreshers[uri];
    if (refresh == null) return const [];
    final urls = await refresh();
    return identical(_refreshers[uri], refresh) ? urls : const [];
  }

  static Future<MpvAudioStream?> prepare(MpvAudioSource source) async {
    final uri = await _invoke<String>('prepare', {
      'urls': source.urls,
      'userAgent': BrowserUa.pc,
      'referer': HttpString.baseUrl,
    });
    if (uri == null) return null;
    _refreshers[uri] = source.refresh;
    return MpvAudioStream._(uri);
  }

  // 复用现有 1 Hz 采样。音频数据始终在原生层，不需要为超时创建轮询器。
  void updateClock(double audioPts, double speed) {
    if (!_refreshers.containsKey(uri) ||
        !audioPts.isFinite ||
        audioPts < 0 ||
        !speed.isFinite ||
        speed <= 0) {
      return;
    }
    unawaited(_invoke<void>('clock', [uri, (audioPts * 1000).round(), speed]));
  }

  void close() {
    if (_refreshers.remove(uri) != null) {
      unawaited(_invoke<void>('release', uri));
    }
  }
}
