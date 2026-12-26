/// Android 纹理输出降速后，判断视频是否仍有能力自行追上音频。
/// 每次降速只允许一次校正，不在正常播放、持续加速或用户跳转时追帧。
class MpvRateRecovery {
  // 与原生恢复窗口采用相同的 50ms 同步容差和 3 秒恢复预算。
  static const _tolerance = 0.05;
  static const _recoverySeconds = 3;
  double? _previousLag;
  int _samples = 0;
  bool _pending = false;

  bool get pending => _pending;

  void reset() {
    _pending = false;
    _previousLag = null;
    _samples = 0;
  }

  void changeRate(double from, double to) {
    reset();
    _pending = from > 1.01 && to > 0 && to <= 1.01;
  }

  /// 复用每秒一次的播放采样。仅在音频持续领先、视频无法及时追平时对齐。
  bool shouldRealign(double? lag) {
    if (!_pending) return false;
    if (lag == null || !lag.isFinite || lag <= _tolerance) {
      reset();
      return false;
    }
    final previous = _previousLag;
    _previousLag = lag;
    _samples++;
    // 松手后声卡中仍有高速样本，前两次读数可能先增后减。小于一秒的
    // 积压先交给原生解码预算，避免为短时过渡触发一次更慢的精确跳转。
    if (previous == null || (lag < 1 && _samples < _recoverySeconds)) {
      return false;
    }
    // 4K60 满载时每秒仅追回约 50ms，多秒积压会让输出长时间连续丢帧。
    // 按当前进展能在恢复预算内追平的小误差，继续交给播放时钟消化。
    final gain = previous - lag;
    if (gain * _recoverySeconds >= lag - _tolerance) return false;
    reset();
    return true;
  }
}
