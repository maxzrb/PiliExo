import 'dart:async';

import 'package:PiliPlus/plugin/pl_player/models/playback_insight.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_drop_accounting.dart';
import 'package:flutter/foundation.dart';

/// 每个播放会话独立结算掉帧。切源和退出都必须取消未结束的统计窗口。
class PlaybackInsightPublisher {
  PlaybackInsightPublisher({
    required this.read,
    required this.poll,
    int Function()? elapsedMs,
  }) : _elapsedMs = elapsedMs ?? _monotonicClock();

  static int Function() _monotonicClock() {
    final clock = Stopwatch()..start();
    return () => clock.elapsedMilliseconds;
  }

  final PlaybackInsightSnapshot Function() read;
  final VoidCallback poll;
  final int Function() _elapsedMs;
  final snapshot = ValueNotifier(const PlaybackInsightSnapshot());
  final _dropAccounting = PlaybackDropAccounting();
  Timer? _startupDropMaskTimer;
  Timer? _longPressDropRecoveryTimer;
  static const _longPressDropRecoveryDuration = Duration(milliseconds: 500);

  void reset() {
    cancelTimers();
    _dropAccounting.reset();
    snapshot.value = const PlaybackInsightSnapshot();
  }

  void cancelTimers() {
    _startupDropMaskTimer?.cancel();
    _startupDropMaskTimer = null;
    _longPressDropRecoveryTimer?.cancel();
    _longPressDropRecoveryTimer = null;
  }

  void _finishStartupDropMask() {
    _startupDropMaskTimer = null;
    poll();
    publish(finishInterval: true);
  }

  void publish({bool finishInterval = false}) {
    final raw = read();
    final now = _elapsedMs();
    if (raw.firstFrame && raw.isPlaying && _dropAccounting.firstFrame(now)) {
      _startupDropMaskTimer?.cancel();
      _startupDropMaskTimer = Timer(
        const Duration(milliseconds: PlaybackDropAccounting.startupMaskMs),
        _finishStartupDropMask,
      );
    }
    if (raw.droppedFramesAvailable) {
      _dropAccounting.sample(
        raw.droppedFrames,
        nowMs: now,
        finishInterval: finishInterval,
        isPlaying: raw.isPlaying,
        isBuffering: raw.isBuffering,
      );
    }
    snapshot.value = raw.withDropCounts(
      droppedFrames: _dropAccounting.droppedFrames,
      recentDroppedFrames: _dropAccounting.recentDroppedFrames,
      excludedDroppedFrames: _dropAccounting.excludedDroppedFrames,
    );
  }

  void beginDropTransition({bool reuseAllowance = false}) {
    // 先建立容差，再收取后端计数并一次性发布过滤后的快照，避免先告警再排除。
    _dropAccounting.speedTransition(
      _elapsedMs(),
      reuseAllowance: reuseAllowance,
    );
    poll();
    publish();
  }

  void beginLongPressDropRecovery() {
    // 先结清松手前的丢帧，正常播放及长按期间的统计不能被恢复窗口吞掉。
    finishLongPressDropRecovery();
    poll();
    publish();
    _dropAccounting.beginLongPressRecovery();
    _longPressDropRecoveryTimer = Timer(
      _longPressDropRecoveryDuration,
      finishLongPressDropRecovery,
    );
  }

  void finishLongPressDropRecovery() {
    if (_longPressDropRecoveryTimer == null) return;
    _longPressDropRecoveryTimer?.cancel();
    _longPressDropRecoveryTimer = null;
    // 在边界主动收取一次，避免每秒采样在窗口关闭后补算恢复期间的丢帧。
    poll();
    publish();
    _dropAccounting.endLongPressRecovery();
  }
}
