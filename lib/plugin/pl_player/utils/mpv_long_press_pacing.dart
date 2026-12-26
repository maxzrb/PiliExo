import 'dart:math' show max, min;

/// 以音画时钟检查解码前减负后的实际余量，不改用户的基础倍率和长按目标。
class MpvLongPressPacing {
  MpvLongPressPacing({required this.base, required this.target});

  final double base;
  final double target;

  // 高倍率先试两倍，保留设置的高倍率作为解码器初始化时的吞吐申请。
  double get initialRate => min(target, max(base, 2.0));

  bool _probing = true;
  int _startMs = 0;
  double _peakLag = 0;
  double? _lastLag;

  void resetWindow(int nowMs) {
    _startMs = nowMs;
    _peakLag = 0;
    _lastLag = null;
  }

  double? sample({
    required int nowMs,
    required double? lag,
    required double rate,
  }) {
    if (lag == null || !lag.isFinite) {
      resetWindow(nowMs);
      return null;
    }
    final previous = _lastLag;
    _lastLag = lag;
    _peakLag = max(_peakLag, lag);
    final elapsed = nowMs - _startMs;
    // 首窗覆盖解码预算的 500ms 测量周期。高负载下即便只保留参考帧，
    // 视频也可能刚好只能追上当前倍率，此时不再向音频下发更高目标。
    if (_probing && elapsed >= 500) {
      _probing = false;
      if (rate < target && _peakLag <= 0.08) {
        resetWindow(nowMs);
        return target;
      }
    }
    // 切速会重算解码预算。等前一窗口的音频排空，避免因同一批积压连续降档。
    if (previous == null ||
        elapsed < 800 ||
        rate <= base ||
        lag < 0.30 ||
        previous < 0.30 ||
        lag < previous - 0.01) {
      return null;
    }
    resetWindow(nowMs);
    // 如果试升后跟不上，先退回已验证的速度；更慢的设备再逐档降低。
    return rate > initialRate ? initialRate : max(base, rate - 0.25);
  }
}
