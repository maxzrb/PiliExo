/// Android 纹理输出降速后，判断视频是否仍有能力自行追上音频。
/// 每次降速只允许一次校正，不在正常播放、持续加速或用户跳转时追帧。
class MpvRateRecovery {
  // 与原生恢复窗口采用相同的 50ms 同步容差和进展尺度。
  static const _tolerance = 0.05;
  double? _previousLag;
  bool _pending = false;

  bool get pending => _pending;

  void reset() {
    _pending = false;
    _previousLag = null;
  }

  void changeRate(double from, double to) {
    reset();
    _pending = from > 1.01 && to > 0 && to <= 1.01;
  }

  /// 复用播放期间的秒级采样。仅音频持续领先且视频没有追近时对齐。
  bool shouldRealign(double? lag) {
    if (!_pending) return false;
    if (lag == null || !lag.isFinite || lag <= _tolerance) {
      reset();
      return false;
    }
    final previous = _previousLag;
    _previousLag = lag;
    if (previous == null || previous - lag >= _tolerance) return false;
    reset();
    return true;
  }
}
