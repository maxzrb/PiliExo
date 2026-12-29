import 'dart:convert';

import 'package:media_kit/media_kit.dart';

/// 每次打开点播源时随 mpv 观察客户端创建，切源时丢弃旧故障。
class MpvAudioRecovery {
  double? audioPts;
  String? output;
  bool muted = false;
  bool seeking = false;
  bool switchingTrack = false;

  bool _recovering = false;
  bool _deadOutput = false;
  bool _outputReloaded = false;
  bool _hadAudio = false;
  Duration? _lastPosition;
  double? _lastAudio;
  int _missing = 0;
  int _healthy = 0;

  static String externalFile(String url) => '%${utf8.encode(url).length}%$url';

  void startFile() {
    interrupt();
    _hadAudio = _deadOutput = false;
    audioPts = null;
  }

  // mpv 0.42 的局部重建没有启动新 AudioTrack。只识别驱动本身的
  // 失效通知，普通欠载、解码警告和其他输出设备不触发重载。
  void onOutputLog(String message) {
    if (message.startsWith('AudioTrack.write failed with ERROR_DEAD_OBJECT') ||
        message.startsWith('AudioTrack_Recreate failed')) {
      _deadOutput = true;
    }
  }

  void interrupt() {
    _lastPosition = null;
    _lastAudio = null;
    _healthy = _missing = 0;
  }

  /// 仅由播放中的每秒采样调用。真正的设备失效不依赖音画时钟仍在走。
  Future<void>? check(
    NativePlayer player, {
    required String? externalAudio,
    required void Function() onReopened,
  }) {
    if (_recovering ||
        switchingTrack ||
        seeking ||
        muted ||
        !player.state.playing ||
        player.state.completed ||
        player.state.buffering) {
      interrupt();
      return null;
    }
    if (_deadOutput && output != null) {
      _deadOutput = false;
      if (output == 'audiotrack' && !_outputReloaded) {
        _outputReloaded = true;
        return _recover(player.command(const ['ao-reload']));
      }
    }

    final position = player.state.position;
    final previous = _lastPosition;
    final pts = audioPts;
    final previousPts = _lastAudio;
    _lastPosition = position;
    _lastAudio = pts;
    if (previous == null || position <= previous) {
      _healthy = _missing = 0;
      return null;
    }

    // 音轨确实播出过才允许重开。恢复后连续正常推进才重新允许下一次，
    // 防止服务器持续断流或输出反复失效时循环打开。
    if (pts != null && previousPts != null && pts > previousPts) {
      _missing = 0;
      if (++_healthy >= 2) {
        _hadAudio = true;
        _outputReloaded = false;
      }
      return null;
    }
    _healthy = 0;
    // 音频 EOF 后 audio-pts 不可用；未结束但停止供数时可能停在旧时间。
    final audioStopped =
        pts == null ||
        (pts == previousPts &&
            pts < position.inMicroseconds / Duration.microsecondsPerSecond);
    if (!_hadAudio ||
        !audioStopped ||
        externalAudio == null ||
        externalAudio.isEmpty ||
        player.current.lastOrNull?.extras?.containsKey('audio-files-append') !=
            true ||
        player.state.duration - position <= const Duration(seconds: 5)) {
      _missing = 0;
      return null;
    }
    if (++_missing < 3) return null;

    // 归一化使用 lavfi-complex 绑定 aid1，单独删除再添加音轨会断开滤镜。
    // 用当前配音地址和原文件选项重开，避免恢复成切换配音前的语言。
    _hadAudio = false;
    final media = player.current.last;
    final next = media.copyWith(
      start: position,
      extras: {
        ...?media.extras,
        'audio-files-append': externalFile(externalAudio),
      },
    );
    return _recover(
      player.open(next).then((_) {
        if (!player.disposed && identical(player.current.lastOrNull, next)) {
          onReopened();
        }
      }),
    );
  }

  Future<void> _recover(Future<void> action) async {
    interrupt();
    _recovering = true;
    try {
      await action;
    } finally {
      _recovering = false;
    }
  }
}
