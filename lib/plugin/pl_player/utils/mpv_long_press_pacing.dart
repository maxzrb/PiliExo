import 'dart:math' show max, min;

/// 只在按住期间根据实际音画差收紧临时倍率。解码前的非参考帧减负仍由核心负责。
class MpvLongPressPacing {
  MpvLongPressPacing({required this.base, required this.target});

  final double base;
  final double target;
  double _lastLag = 0;
  int _lastMs = 0;
  int _changedMs = 0;

  void resetWindow(int nowMs) {
    _lastLag = 0;
    _changedMs = _lastMs = nowMs;
  }

  double? sample({
    required int nowMs,
    required double? lag,
    required double rate,
  }) {
    if (lag == null || !lag.isFinite || nowMs <= _lastMs) {
      resetWindow(nowMs);
      return null;
    }
    final elapsedMs = nowMs - _lastMs;
    final growth = lag - _lastLag;
    _lastMs = nowMs;
    _lastLag = lag;
    // 给解码器一次短窗估算和一次复速过渡的机会，不把切速时的队列当成稳态。
    if (rate <= base ||
        lag < 0.12 ||
        nowMs - _changedMs < 350 ||
        elapsedMs > 500 ||
        growth < -0.01) {
      return null;
    }
    // 音频每秒多走的媒体时间就是超出视频吞吐的倍率。向下取到 0.25 倍，
    // 每次最多降三分之一，避免一次卡顿直接跌到常速。
    final excess = growth * 1000 / elapsedMs;
    final step = min(rate / 3, max(0.25, (excess * 4).ceil() / 4));
    final next = max(base, ((rate - step) * 100).round() / 100);
    if (next >= rate) return null;
    _changedMs = nowMs;
    return next;
  }
}
