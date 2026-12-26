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
  int? _lastMs;
  int? _lastPositionMs;
  int _sustainedMs = 0;
  double? _lastLag;

  void resetWindow(int nowMs) {
    _startMs = nowMs;
    _lastMs = null;
    _lastPositionMs = null;
    _sustainedMs = 0;
    _lastLag = null;
  }

  double? sample({
    required int nowMs,
    required int positionMs,
    required double? lag,
    required double rate,
  }) {
    if (lag == null || !lag.isFinite) {
      resetWindow(nowMs);
      return null;
    }
    final previous = _lastLag;
    _lastLag = lag;
    final elapsed = nowMs - _startMs;
    // 切速后音频队列可能还在播放常速样本，此时音画差接近零不代表有解码余量。
    // 先等视频真正按试运行倍率推进，至少覆盖一轮 500ms 的解码预算测量。
    if (_probing && rate < target) {
      final dt = nowMs - (_lastMs ?? nowMs);
      final advance = positionMs - (_lastPositionMs ?? positionMs);
      _lastMs = nowMs;
      _lastPositionMs = positionMs;
      if (lag > 0.08) {
        _probing = false;
      } else if (dt > 0 &&
          dt <= 400 &&
          lag.abs() <= 0.08 &&
          advance >= 0.9 * rate * dt &&
          advance <= 1.1 * rate * dt) {
        _sustainedMs += dt;
        if (_sustainedMs >= 500) {
          _probing = false;
          resetWindow(nowMs);
          return target;
        }
      } else {
        _sustainedMs = 0;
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
