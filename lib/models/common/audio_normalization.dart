import 'dart:ffi';
import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:PiliPlus/models/video/play/url.dart' show Volume;
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:media_kit/ffi/ffi.dart';
import 'package:media_kit/media_kit.dart' show NativePlayer, Player;

enum AudioNormalization {
  disable('禁用'),
  // ref https://github.com/KRTirtho/spotube/commit/da10ab2e291d4ba4d3082b9a6ae535639fb8f1b7
  dynaudnorm('预设 dynaudnorm', 'dynaudnorm=g=5:f=250:r=0.9:p=0.5'),
  loudnorm('预设 loudnorm', 'loudnorm=I=-16:LRA=11:TP=-1.5'),
  custom('自定义参数'),
  ;

  final String title;
  final String param;
  const AudioNormalization(this.title, [this.param = '']);

  static String getTitleFromConfig(String config) => switch (config) {
    '0' => disable.title,
    '1' => dynaudnorm.title,
    '2' => loudnorm.title,
    _ => config,
  };

  static String getParamFromConfig(String config) => switch (config) {
    '0' => disable.param,
    '1' => dynaudnorm.param,
    '2' => loudnorm.param,
    _ => config,
  };

  static final loudnormRegExp = RegExp('loudnorm=([^,]+)');

  static String parse(Volume? volume, String param) {
    if (volume != null && volume.isNotEmpty) {
      return param.replaceFirstMapped(
        loudnormRegExp,
        (i) =>
            'loudnorm=${volume.format(
              Map.fromEntries(
                i.group(1)!.split(':').map((item) {
                  final parts = item.split('=');
                  return MapEntry(parts[0].toLowerCase(), num.parse(parts[1]));
                }),
              ),
            )}',
      );
    } else {
      return param.replaceFirst(
        loudnormRegExp,
        AudioNormalization.getParamFromConfig(Pref.fallbackNormalization),
      );
    }
  }
}

mixin AudioNormalizationMixin {
  late final _audioNormalization = Pref.audioNormalization;
  late final enableAudioNormalization =
      Platform.isAndroid && _audioNormalization != '0';
  late final _param = AudioNormalization.getParamFromConfig(
    _audioNormalization,
  );

  static const _kNormalizationKey = 'lavfi-complex';

  Map<String, String>? audioFilterExtras(
    Volume? volume, {
    Map<String, String>? map,
  }) {
    if (!enableAudioNormalization) return map;
    var audioNormalization = AudioNormalization.parse(volume, _param);
    if (audioNormalization.isEmpty) return map;
    audioNormalization = '"[aid1] $audioNormalization [ao]"';
    if (map != null) {
      map[_kNormalizationKey] = audioNormalization;
      return map;
    }
    return {_kNormalizationKey: audioNormalization};
  }

  static const _kBoostLabel = 'piliexoVol';
  String? _targetGain;
  String? _installedGain;
  String? _appliedGain;
  Player? _volumePlayer;

  /// mpv 的 volume 属性是三次方曲线（`gain = (volume / 100) ^ 3`），且这层
  /// 增益直接乘在 PCM 样值上：200% 就是 8 倍（+18dB），300% 是 27 倍
  /// （+28.6dB）。B 站音频峰值本就接近满刻度，放大后越过 0dBFS 被硬削波，
  /// 听感就是粗糙、发闷、带毛刺。
  ///
  /// 这里让 mpv 的 volume 恒 <= 100，把 >100% 的增益挪进 af 滤镜链，用
  /// alimiter 自身的 level_in 放大、再限幅在 0dBFS 以内。增益按 mpv 原来的
  /// 三次方曲线换算，听感响度与旧版一致，只是不再破音。
  ///
  /// 只用 alimiter 是因为 Android 版 media_kit 自带的 libmpv 只编进了
  /// alimiter / aresample / equalizer / dynaudnorm / loudnorm 几个音频滤镜，
  /// 没有 libavfilter 的 volume 滤镜，用它会导致整条音频链初始化失败（静音）。
  ///
  /// mpv 的 af 链作用在 lavfi-complex（音频归一化）之后、实际输出之前
  /// （见 mpv 手册 --lavfi-complex 一节），两层互不冲突。
  ///
  /// [volume] 为线性倍数，1.0 即 100%
  Future<void> setVolumeCapped(Player? player, double volume) async {
    assert(volume >= 0);
    if (player == null) return;
    if (!identical(_volumePlayer, player)) {
      _volumePlayer = player;
      _installedGain = _appliedGain = null;
    }
    _targetGain = _boostGain(volume)?.toStringAsFixed(3);
    _applyGain(player);
    await player.setVolume(math.min(1.0, volume) * 100);
  }

  // mpv 重建滤镜图后会恢复到安装时的参数，运行时命令需要重新应用。
  void onAudioReconfigured(Player player) {
    if (!identical(player, _volumePlayer)) return;
    _appliedGain = _installedGain;
    _applyGain(player);
  }

  void _applyGain(Player player) {
    final gain = _targetGain;
    if (_appliedGain == gain) return;
    if (gain == null) {
      _removeBoost(player);
      return;
    }
    if (_installedGain != null) {
      final result = runFilterCommand(player, [
        'af-command',
        _kBoostLabel,
        'level_in',
        gain,
        'alimiter',
      ]);
      if (result >= 0) {
        _appliedGain = gain;
        return;
      }
    }
    // 首帧前滤镜图可能尚不可用。同标签替换保留其他音频滤镜。
    final result = runFilterCommand(player, [
      'af',
      'add',
      '@$_kBoostLabel:alimiter=level_in=$gain:level_out=1:limit=1:level=0',
    ]);
    if (result >= 0) {
      _installedGain = _appliedGain = gain;
    } else if (_installedGain != null) {
      // 调低音量失败时避免沿用上次的高增益，保留目标以便下次重试。
      _removeBoost(player);
    }
  }

  void _removeBoost(Player player) {
    if (runFilterCommand(player, ['af', 'remove', '@$_kBoostLabel']) >= 0) {
      _installedGain = _appliedGain = null;
    }
  }

  // media-kit 的 command 只将负回执发到错误流。这里需要 mpv 的实际返回值。
  int runFilterCommand(Player player, List<String> args) {
    if (player.disposed || player.ctx == nullptr) return -1;
    return using((arena) {
      final argv = arena<Pointer<Uint8>>(args.length + 1);
      for (var i = 0; i < args.length; i++) {
        argv[i] = args[i].toNativeUtf8(allocator: arena);
      }
      argv[args.length] = nullptr;
      return NativePlayer.mpv.mpv_command(player.ctx, argv);
    });
  }

  /// level=0 关闭 alimiter 的自动电平（不做归一化），limit=1 即 0dBFS。
  static double? _boostGain(double volume) {
    if (volume <= 1.0) return null;
    // mpv 的音量是三次方曲线：gain = v^3
    final db = (60 * math.log(volume) / math.ln10 * 2).round() / 2;
    return math.pow(10, db / 20).toDouble();
  }
}
