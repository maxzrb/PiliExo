import 'dart:async';
import 'dart:io';

import 'package:PiliPlus/plugin/pl_player/models/audio_output_type.dart';
import 'package:PiliPlus/plugin/pl_player/models/bluetooth_latency.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:media_kit/media_kit.dart';

/// 读取 Android 当前蓝牙输出并把补偿量同步到 mpv / Media3。
class BluetoothLatencyService extends ChangeNotifier
    with WidgetsBindingObserver {
  BluetoothLatencyService._();

  static final instance = BluetoothLatencyService._();
  static const _channel = MethodChannel(
    'com.maxzrb.piliexo/bluetooth_latency',
  );
  static const _monitorInterval = Duration(seconds: 2);

  final ValueNotifier<BluetoothAudioInfo?> info = ValueNotifier(null);
  final ValueNotifier<int> signedDelayMs = ValueNotifier(0);

  Future<void>? _refreshing;
  Timer? _monitor;
  final Map<AudioOutput, int> _liveTrim = {};
  bool _observerAdded = false;
  bool _appResumed = true;

  bool get hasBluetoothOutput => info.value?.canCompensate ?? false;
  bool get isCompensationActive =>
      hasBluetoothOutput && Pref.bluetoothLatencyCompensation;

  BluetoothAudioCodec get codec =>
      BluetoothAudioCodec.fromName(Pref.bluetoothLatencyCodec);

  AudioOutput get audioOutput => AudioOutput.fromValue(Pref.audioOutput);

  int get trimMs => trimMsFor(audioOutput);

  int trimMsFor(AudioOutput output) =>
      _liveTrim[output] ?? Pref.bluetoothLatencyTrimMsFor(output);

  int get videoDelayMs =>
      BluetoothLatencyPolicy.videoDelayMs(signedDelayMs.value);

  int get media3VideoDelayMs => BluetoothLatencyPolicy.videoDelayMs(
    computeDelayMs(audioOutput: AudioOutput.audiotrack),
  );

  String get mpvAudioDelaySeconds =>
      (signedDelayMs.value / 1000).toStringAsFixed(3);

  String get statusText {
    if (!Platform.isAndroid) return '仅 Android 蓝牙输出可用';
    final current = info.value;
    if (current == null) return '尚未检测';
    if (!current.isBluetooth || !current.connected) {
      return '当前未检测到蓝牙音频输出';
    }
    final name = current.deviceName.trim().isEmpty
        ? '蓝牙设备'
        : current.deviceName.trim();
    final active = current.active ? '' : '（未确认正在输出）';
    return '$name · ${current.protocol.desc}$active';
  }

  String get summaryText =>
      '$statusText · ${audioOutput.label}；预计画面延后 $videoDelayMs ms';

  int computeDelayMs({int? trimMs, AudioOutput? audioOutput}) {
    final output = audioOutput ?? this.audioOutput;
    return BluetoothLatencyPolicy.computeDelayMs(
      enabled: Pref.bluetoothLatencyCompensation,
      info: info.value,
      codec: codec,
      trimMs: trimMs ?? trimMsFor(output),
      audioOutputOffsetMs: output.bluetoothVideoDelayOffsetMs,
    );
  }

  void previewTrimMs(int value, {AudioOutput? output}) {
    final target = output ?? audioOutput;
    _liveTrim[target] = value.clamp(
      BluetoothLatencyPolicy.minTrimMs,
      BluetoothLatencyPolicy.maxTrimMs,
    );
    final delay = computeDelayMs(audioOutput: target);
    if (target == audioOutput && signedDelayMs.value != delay) {
      signedDelayMs.value = delay;
    }
    final media3Delay = BluetoothLatencyPolicy.videoDelayMs(
      target == AudioOutput.audiotrack
          ? delay
          : computeDelayMs(audioOutput: AudioOutput.audiotrack),
    );
    if (Platform.isAndroid) {
      unawaited(_applyMedia3Delay(media3Delay));
    }
    notifyListeners();
  }

  Future<void> setTrimMs(int value, {AudioOutput? output}) async {
    final target = output ?? audioOutput;
    _liveTrim.remove(target);
    final overrides = Map<String, int>.from(
      Pref.bluetoothLatencyTrimByOutput,
    );
    overrides[target.name] = value.clamp(
      BluetoothLatencyPolicy.minTrimMs,
      BluetoothLatencyPolicy.maxTrimMs,
    );
    await GStorage.setting.put(
      SettingBoxKey.bluetoothLatencyTrimByOutput,
      overrides,
    );
    await refreshAndApply();
  }

  Future<void> refreshAndApply() async {
    await _refreshing;
    return _refreshing ??= _refreshAndApply().whenComplete(
      () => _refreshing = null,
    );
  }

  Future<void> _refreshAndApply() async {
    _ensureObserver();
    var current = BluetoothAudioInfo.none;
    if (Platform.isAndroid) {
      try {
        final map = await _channel.invokeMapMethod<Object?, Object?>(
          'getOutputInfo',
        );
        if (map != null) current = BluetoothAudioInfo.fromMap(map);
      } on MissingPluginException {
        // 单元测试或未注册插件的宿主直接按无蓝牙处理。
      } catch (_) {
        // 音频设备切换瞬间失败时不打断播放。
      }
    }

    final enabled = Pref.bluetoothLatencyCompensation;
    info.value = current;
    final delay = computeDelayMs(
      audioOutput: audioOutput,
      trimMs: trimMsFor(audioOutput),
    );
    final media3VideoDelay = BluetoothLatencyPolicy.videoDelayMs(
      BluetoothLatencyPolicy.computeDelayMs(
        enabled: enabled,
        info: current,
        codec: codec,
        trimMs: trimMsFor(AudioOutput.audiotrack),
        audioOutputOffsetMs: AudioOutput.audiotrack.bluetoothVideoDelayOffsetMs,
      ),
    );

    if (signedDelayMs.value != delay) {
      signedDelayMs.value = delay;
    }

    if (Platform.isAndroid) {
      await _applyMedia3Delay(media3VideoDelay);
    }

    _syncMonitor(enabled);
    notifyListeners();
  }

  Future<void> _applyMedia3Delay(int delayMs) async {
    try {
      await _channel.invokeMethod<void>('setVideoDelayMs', delayMs);
    } catch (_) {
      // 插件尚未注册或旧宿主不支持时，mpv 路线仍可独立工作。
    }
  }

  /// 把当前时间线偏移同步给 mpv；无播放器时安全忽略。
  void applyToMpv(Player? player) {
    if (player == null) return;
    try {
      player.setProperty('audio-delay', mpvAudioDelaySeconds);
    } catch (_) {}
  }

  void _syncMonitor(bool enabled) {
    if (!enabled || !Platform.isAndroid || !_appResumed) {
      _monitor?.cancel();
      _monitor = null;
      return;
    }
    _monitor ??= Timer.periodic(
      _monitorInterval,
      (_) => unawaited(refreshAndApply()),
    );
  }

  void _ensureObserver() {
    if (_observerAdded) return;
    _observerAdded = true;
    WidgetsBinding.instance.addObserver(this);
    if (Platform.isAndroid) {
      _channel.setMethodCallHandler((call) async {
        if (call.method != 'outputChanged') return;
        await refreshAndApply();
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _appResumed = state == AppLifecycleState.resumed;
    if (_appResumed) {
      unawaited(refreshAndApply());
    } else {
      _monitor?.cancel();
      _monitor = null;
    }
  }
}
