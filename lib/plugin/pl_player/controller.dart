import 'package:PiliPlus/plugin/pl_player/widgets/screenshot_layout.dart';

import 'dart:async';
import 'dart:convert' show ascii, utf8;
import 'dart:io' show Platform;
import 'dart:math' show max, min;
import 'dart:ui' as ui;

import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/http/browser_ua.dart';
import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/video.dart';
import 'package:PiliPlus/models/common/account_type.dart';
import 'package:PiliPlus/models/common/audio_normalization.dart';
import 'package:PiliPlus/models/common/super_resolution_type.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
import 'package:PiliPlus/models/user/danmaku_rule.dart';
import 'package:PiliPlus/models/video/play/url.dart';
import 'package:PiliPlus/models_new/video/video_shot/data.dart';
import 'package:PiliPlus/pages/danmaku/danmaku_model.dart';
import 'package:PiliPlus/pages/setting/models/play_settings.dart'
    show kMaxVolume;
import 'package:PiliPlus/pages/sponsor_block/block_mixin.dart';
import 'package:PiliPlus/plugin/pl_player/models/ambient_frame.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:PiliPlus/plugin/pl_player/backends/media3_hdr.dart';
import 'package:PiliPlus/plugin/pl_player/backends/mpv_audio_stream.dart';
import 'package:PiliPlus/plugin/pl_player/backends/mpv_hdr.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_status.dart';
import 'package:PiliPlus/plugin/pl_player/models/double_tap_type.dart';
import 'package:PiliPlus/plugin/pl_player/models/duration.dart';
import 'package:PiliPlus/plugin/pl_player/models/fullscreen_mode.dart';
import 'package:PiliPlus/plugin/pl_player/models/heart_beat_type.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_repeat.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_status.dart';
import 'package:PiliPlus/plugin/pl_player/models/playback_resume.dart';
import 'package:PiliPlus/plugin/pl_player/models/playback_insight.dart';
import 'package:PiliPlus/plugin/pl_player/models/playback_telemetry.dart';
import 'package:PiliPlus/plugin/pl_player/models/video_fit_type.dart';
import 'package:PiliPlus/plugin/pl_player/utils/danmaku_options.dart';
import 'package:PiliPlus/plugin/pl_player/utils/decoder_operating_rate.dart';
import 'package:PiliPlus/plugin/pl_player/utils/bluetooth_latency_service.dart';
import 'package:PiliPlus/plugin/pl_player/utils/mpv_audio_options.dart';
import 'package:PiliPlus/plugin/pl_player/utils/mpv_audio_recovery.dart';
import 'package:PiliPlus/plugin/pl_player/utils/mpv_frame_drop_policy.dart';
import 'package:PiliPlus/plugin/pl_player/utils/mpv_long_press_pacing.dart';
import 'package:PiliPlus/plugin/pl_player/utils/mpv_rate_recovery.dart';
import 'package:PiliPlus/plugin/pl_player/utils/fullscreen.dart';
import 'package:PiliPlus/plugin/pl_player/utils/hdr_switch_trace.dart';
import 'package:PiliPlus/plugin/pl_player/utils/hdr_fallback_diagnostic.dart';
import 'package:PiliPlus/plugin/pl_player/utils/live_startup_trace.dart';
import 'package:PiliPlus/plugin/pl_player/utils/live_video_startup.dart';
import 'package:PiliPlus/plugin/pl_player/utils/media_bitrate.dart';
import 'package:PiliPlus/plugin/pl_player/utils/mpv_runtime_observer.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_insight_builder.dart'
    as insight;
import 'package:PiliPlus/plugin/pl_player/utils/playback_insight_publisher.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_requests.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_rate_coordinator.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_seek_policy.dart';
import 'package:PiliPlus/services/service_locator.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/android/android_helper.dart';
import 'package:PiliPlus/utils/android/bindings.g.dart';
import 'package:PiliPlus/utils/asset_utils.dart';
import 'package:PiliPlus/utils/device_utils.dart';
import 'package:PiliPlus/utils/duration_utils.dart';
import 'package:PiliPlus/utils/extension/box_ext.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/extension/size_ext.dart';
import 'package:PiliPlus/utils/feed_back.dart';
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:PiliPlus/utils/ios/pip_helper.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:archive/archive.dart' show getCrc32;
import 'package:canvas_danmaku/canvas_danmaku.dart';
import 'package:easy_debounce/easy_throttle.dart';
import 'package:flutter/foundation.dart'
    show ValueNotifier, VoidCallback, kDebugMode, visibleForTesting;
import 'package:flutter/services.dart'
    show DeviceOrientation, HapticFeedback, KeyDownEvent, LogicalKeyboardKey;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_volume_controller/flutter_volume_controller.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:native_device_orientation/native_device_orientation.dart';
import 'package:path/path.dart' as path;
import 'package:screen_brightness_platform_interface/screen_brightness_platform_interface.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:window_manager/window_manager.dart';

typedef PlayCallback = Future<void>? Function();
typedef PlayOwner = ({String tag, Type? type});

class PlPlayerController with BlockConfigMixin, AudioNormalizationMixin {
  Player? _videoPlayerController;
  final Rxn<VideoController> _videoController = Rxn<VideoController>();
  MpvHdrController? _mpvHdrController;
  StreamSubscription<String>? _mpvHdrErrors;
  final RxBool mpvHdrActive = false.obs;
  String? _pendingMpvHdrError;
  bool _mpvHdrFallbackInProgress = false;

  MpvHdrController? get mpvHdrController => _mpvHdrController;
  HdrMedia3Controller? _hdrMedia3Controller;
  bool _startupAudioPending = false;
  StreamSubscription<HdrMedia3Event>? _hdrSubscription;
  final RxBool media3HdrActive = false.obs;

  /// 播放页视频输出已经可以挂载；mpv 控制器创建完成后单独通知页面。
  final RxBool videoOutputReady = false.obs;
  final RxBool waitingForLiveVideoFrame = false.obs;
  LiveVideoStartup? _liveVideoStartup;
  Player? _liveVideoStartupPlayer;
  MpvRuntimeObserver? _liveStartupObserver;
  Timer? _liveStartupProbeTimer;
  Timer? _liveStartupLogTimer;

  bool get _waitForLiveVideoFrame =>
      Platform.isAndroid && isLive && !onlyPlayAudio.value;

  /// 退出前移除视频及底板，防止原生容器在返回动画中缩成黑窗。
  final RxBool videoOutputHidden = false.obs;
  Future<void>? _hideOutputFuture;
  bool _routeExitPending = false;

  /// 播放页顶部系统状态栏使用的低分辨率视频环境帧。
  final ValueNotifier<ui.Image?> statusBarAmbientFrame = ValueNotifier(null);
  final ValueNotifier<AmbientTextureFrame?> statusBarAmbientTexture =
      ValueNotifier(null);

  /// 播放器洞察面板使用的实时数据。
  ValueNotifier<PlaybackInsightSnapshot> get playbackInsight =>
      _insights.snapshot;
  late final _insights = PlaybackInsightPublisher(
    read: _readPlaybackInsight,
    poll: () => _mpvRuntimeObserver?.poll(),
  );
  PlaybackTelemetry _playbackTelemetry = const PlaybackTelemetry();
  num? _media3VideoBitrateBitsPerSecond;
  num? _media3AudioBitrateBitsPerSecond;
  num? _media3MediaBitrateBitsPerSecond;
  MpvMediaBitrateSampler? _mpvMediaBitrateSampler;
  MpvRuntimeObserver? _mpvRuntimeObserver;
  bool _audioProtocolInstalled = false;
  MpvAudioStream? _audioStream;
  MpvAudioStream? _pendingAudioStream;
  final _rateRecovery = MpvRateRecovery();
  Timer? _paceTimer;
  MpvLongPressPacing? _pacing;
  MpvRuntimeObserver? _hdrTraceObserver;
  Timer? _hdrTraceTimer;
  int _hdrTraceSource = 0;
  int _hdrTraceOperation = 0;
  Timer? _bandwidthRefreshTimer;
  Timer? _completedSeekGuardTimer;
  Duration? _completedSeekRecoveryTarget;
  static const _completedSeekGuardDuration = Duration(seconds: 5);
  bool _hdrFallbackInProgress = false;
  bool _hdrFallbackToastShown = false;
  bool _bluetoothLatencyBound = false;
  VoidCallback? _onInitCallback;

  static PlPlayerController? _instance;

  final playerStatus = PlPlayerStatus(.playing);

  final Rx<DataStatus> dataStatus = Rx(.none);

  Duration? seekToPos;
  bool hasToasted = false;
  final RxBool isSeeking = false.obs;

  final RxInt position = RxInt(0);
  final Rxn<Duration> _bufferingSeekTarget = Rxn<Duration>();
  int get bufferingDisplayPosition =>
      _bufferingSeekTarget.value?.inSeconds ?? position.value;
  final StreamController<Duration> _positionEventController =
      StreamController<Duration>.broadcast();

  Stream<Duration> get positionStream => _positionEventController.stream;

  final RxInt seekPosition = RxInt(0);
  int get progress => isSeeking.value ? seekPosition.value : position.value;

  int get positionInMilliseconds =>
      _hdrMedia3Controller?.position.inMilliseconds ??
      videoPlayerController?.state.position.inMilliseconds ??
      0;

  Duration get currentPosition =>
      _hdrMedia3Controller?.position ??
      videoPlayerController?.state.position ??
      Duration.zero;

  Duration get currentDuration =>
      _hdrMedia3Controller?.duration ??
      videoPlayerController?.state.duration ??
      Duration.zero;

  double get currentRate =>
      _hdrMedia3Controller?.speed ?? videoPlayerController?.state.rate ?? 1.0;

  bool get isPlaying =>
      _hdrMedia3Controller?.isPlaying ??
      videoPlayerController?.state.playing ??
      false;

  /// 用户最后一次选择的播放意图。
  ///
  /// 后端在缓冲、切换 Surface 或重新打开媒体时可能暂时报告未出帧，
  /// 不能用瞬时 `isPlaying` 代替这个状态，否则画质切换会误进入封面暂停态。
  bool get playWhenReady => _playWhenReady;

  bool get isMedia3Hdr => _hdrMedia3Controller != null;
  bool get hasPlaybackBackend =>
      _playerCount > 0 &&
      (_hdrMedia3Controller?.isReady ??
          (_videoPlayerController?.disposed == false));

  bool _canResumeAfterSeek(int generation, Object? backend) =>
      !_processing &&
      !_routeExitPending &&
      hasPlaybackBackend &&
      generation == _sourceGeneration &&
      identical(backend, _hdrMedia3Controller ?? _videoPlayerController);

  bool get supportsVideoShaders =>
      !isMedia3Hdr && !(_mpvHdrController?.directOutput ?? false);

  HdrMedia3Controller? get hdrMedia3Controller => _hdrMedia3Controller;

  void setStatusBarAmbientTexture(AmbientTextureFrame frame) {
    final old = statusBarAmbientFrame.value;
    statusBarAmbientFrame.value = null;
    old?.dispose();
    statusBarAmbientTexture.value = frame;
  }

  void setStatusBarAmbientFrame(ui.Image? image) {
    statusBarAmbientTexture.value = null;
    final old = statusBarAmbientFrame.value;
    if (identical(old, image)) return;
    statusBarAmbientFrame.value = image;
    old?.dispose();
  }

  void clearStatusBarAmbientFrame() {
    statusBarAmbientTexture.value = null;
    final old = statusBarAmbientFrame.value;
    if (old == null) return;
    statusBarAmbientFrame.value = null;
    old.dispose();
  }

  void _resetPlaybackInsight() {
    _rateRecovery.reset();
    if (HdrSwitchTrace.enabled) _stopHdrTrace();
    _finishCompletedSeekRecovery();
    _stopBandwidthRefresh();
    _playbackTelemetry = const PlaybackTelemetry();
    _media3VideoBitrateBitsPerSecond = null;
    _media3AudioBitrateBitsPerSecond = null;
    _media3MediaBitrateBitsPerSecond = null;
    _mpvRuntimeObserver?.dispose();
    _mpvRuntimeObserver = null;
    _mpvMediaBitrateSampler?.reset();
    _mpvMediaBitrateSampler = null;
    _insights.reset();
  }

  PlaybackInsightSnapshot get playbackInsightSnapshot => playbackInsight.value;

  PlaybackInsightSnapshot _readPlaybackInsight() {
    final hdr = _hdrMedia3Controller;
    if (hdr != null) {
      return insight.media3Snapshot(
        hdr: hdr,
        source: dataSource,
        current: _playbackTelemetry,
        bitrate: _currentMediaBitrate(),
      );
    }
    final player = _videoPlayerController;
    if (player == null) return const PlaybackInsightSnapshot();
    return insight.mpvSnapshot(
      state: player.state,
      source: dataSource,
      metrics: _mpvRuntimeObserver?.metrics,
      audioOnly: onlyPlayAudio.value,
      nativeOutput: mpvHdrActive.value,
      hdr: _mpvHdrController,
      bitrate: _currentMediaBitrate(),
    );
  }

  /// 播放期间定期刷新媒体消耗带宽；优先使用当前媒体缓存窗口的实际消耗。
  void _startBandwidthRefresh() {
    if (_bandwidthRefreshTimer != null) return;
    _bandwidthRefreshTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _refreshBandwidthEstimate(),
    );
    _refreshBandwidthEstimate();
  }

  void _stopBandwidthRefresh() {
    _mpvRuntimeObserver?.audioRecovery?.interrupt();
    _bandwidthRefreshTimer?.cancel();
    _bandwidthRefreshTimer = null;
  }

  void _refreshBandwidthEstimate() {
    if (_bandwidthRefreshTimer == null) return;
    _mpvRuntimeObserver?.poll();
    final recovery = _mpvRuntimeObserver?.audioRecovery;
    // 长按倍速时尤其要按实际速率计算余量。暂停、定位和换轨时的时钟不能沿用。
    if (_audioStream != null &&
        _playWhenReady &&
        isPlaying &&
        !_processing &&
        !_routeExitPending &&
        !isSeeking.value &&
        _bufferingSeekTarget.value == null &&
        recovery != null &&
        !recovery.seeking &&
        !recovery.switchingTrack &&
        recovery.audioPts != null) {
      _audioStream?.updateClock(recovery.audioPts!, currentRate);
    }
    _checkAudioRecovery();
    _checkRateRecovery();
    _playbackTelemetry = _playbackTelemetry.copyWith(
      bandwidthEstimate: insight.formatBitrate(
        _currentMediaBitrate(sampleMpv: true),
      ),
    );
    _insights.publish(finishInterval: true);
  }

  void _checkAudioRecovery() {
    final recovery = _mpvRuntimeObserver?.audioRecovery;
    if (recovery == null) return;
    final player = _videoPlayerController;
    if (player == null ||
        player.disposed ||
        _processing ||
        _routeExitPending ||
        !_playWhenReady ||
        isLive ||
        onlyPlayAudio.value ||
        isSeeking.value ||
        _bufferingSeekTarget.value != null ||
        _playbackResume?.hasUserTarget == true ||
        _rateCoordinator.isTemporary ||
        _rateRecovery.pending) {
      recovery.interrupt();
      return;
    }
    final source = dataSource;
    final action = recovery.check(
      player,
      // 原生流会按字节续传。此时只处理音频设备异常，不能打断视频去重开同一地址。
      externalAudio: _audioStream == null && source is NetworkSource
          ? source.audioSource
          : null,
      onReopened: () {
        // open 清空外挂字幕。只让原页面恢复当前选中的字幕。
        if (!_routeExitPending &&
            identical(recovery, _mpvRuntimeObserver?.audioRecovery) &&
            identical(source, dataSource)) {
          _onInitCallback?.call();
        }
      },
    );
    if (action != null) {
      unawaited(
        action.catchError((Object error, StackTrace stack) {
          Utils.reportError('恢复点播音频失败：${error.runtimeType}', stack);
        }),
      );
    }
  }

  void _checkRateRecovery() {
    if (!_rateRecovery.pending || _rateCoordinator.isTemporary) return;
    final player = _videoPlayerController;
    if (player == null ||
        _processing ||
        !_playWhenReady ||
        !player.state.playing ||
        isLive ||
        onlyPlayAudio.value ||
        _mpvHdrController != null ||
        isMedia3Hdr ||
        isBuffering.value ||
        _bufferingSeekTarget.value != null) {
      return;
    }
    final lag = double.tryParse(player.getProperty('avsync'));
    if (!_rateRecovery.shouldRealign(lag)) return;

    // 解码已满载时，丢弃解码后的帧并不能消化积压。以已听到的音频位置
    // 为准，只在可跳转的点播中重建一次同步，不回退到落后的视频进度。
    final audio = double.tryParse(player.getProperty('audio-pts'));
    final video = _nativePosition;
    if (audio == null ||
        !audio.isFinite ||
        video == null ||
        audio <= video.inMicroseconds / Duration.microsecondsPerSecond ||
        audio >=
            currentDuration.inMicroseconds / Duration.microsecondsPerSecond ||
        player.getProperty('seekable') != 'yes' ||
        player.getProperty('seeking') == 'yes') {
      return;
    }
    unawaited(
      player.command([
        'no-osd',
        'seek',
        audio.toString(),
        'absolute+exact',
      ]),
    );
  }

  void _notifyPlaybackInsight([Object? _]) {
    _insights.publish();
  }

  /// 原生属性查询只由采样定时器触发，界面getter和交互回调只读缓存。
  num? _currentMediaBitrate({bool sampleMpv = false}) {
    if (_hdrMedia3Controller != null) {
      final measured = _validBitrate(_media3MediaBitrateBitsPerSecond);
      if (measured != null) return measured;
      return MediaBitrate.sum(
        _validBitrate(_media3VideoBitrateBitsPerSecond) ??
            _validBitrate(dataSource.videoBitrate),
        _validBitrate(_media3AudioBitrateBitsPerSecond) ??
            _validBitrate(dataSource.audioBitrate),
      );
    }

    final player = _videoPlayerController;
    if (player == null) {
      return MediaBitrate.sum(
        dataSource.videoBitrate,
        dataSource.audioBitrate,
      );
    }
    final state = player.state;
    final fallback = MediaBitrate.sum(
      _validBitrate(dataSource.videoBitrate) ??
          _validBitrate(state.track.video.bitrate),
      _validBitrate(dataSource.audioBitrate) ??
          _validBitrate(state.track.audio.bitrate),
    );
    final observer = _mpvRuntimeObserver;
    if (observer != null) {
      return observer.metrics.mediaBitsPerSecond ?? fallback;
    }
    return (_mpvMediaBitrateSampler ??= MpvMediaBitrateSampler(
      player.getProperty,
    )).sample(
      isPlaying: sampleMpv && state.playing,
      fallbackBitsPerSecond: fallback,
    );
  }

  static num? _validBitrate(num? bitrate) {
    if (bitrate == null || bitrate <= 0 || !bitrate.isFinite) return null;
    return bitrate;
  }

  static String _formatRawValue(num? value) {
    if (value == null || value <= 0) return '';
    return value.toString();
  }

  static String _formatChannelLayout(num? channelMask) {
    if (channelMask != null && channelMask > 0) {
      return '0x${channelMask.toInt().toRadixString(16).toUpperCase()}';
    }
    return '';
  }

  static List<PlaybackFallbackRecord> _parseFallbackHistory(dynamic value) {
    if (value is! List) return const <PlaybackFallbackRecord>[];
    return [
      for (final item in value)
        if (item is Map)
          PlaybackFallbackRecord(
            from: item['from']?.toString() ?? '',
            to: item['to']?.toString() ?? '',
            reason: item['reason']?.toString() ?? '',
            errorCode: item['errorCode']?.toString() ?? '',
            message: item['message']?.toString() ?? '',
          ),
    ];
  }

  static String _formatFallbackReason(HdrMedia3Event event) {
    final errorCode =
        event.value<num>('errorCode')?.toString() ??
        event.value<String>('errorCode') ??
        '';
    final reason = event.value<String>('reason') ?? '';
    final message = event.value<String>('message') ?? '';
    return [
      if (reason.isNotEmpty) reason,
      if (errorCode.isNotEmpty) 'code=$errorCode',
      if (message.isNotEmpty) message,
    ].join(' · ');
  }

  static String _formatHdrColor(num? colorSpace, num? colorTransfer) {
    final space = switch (colorSpace?.toInt()) {
      6 => 'BT.2020',
      final value? => '色彩空间 $value',
      _ => null,
    };
    final transfer = switch (colorTransfer?.toInt()) {
      6 => 'PQ',
      7 => 'HLG',
      final value? => '传输 $value',
      _ => null,
    };
    return [space, transfer].whereType<String>().join(' / ');
  }

  final RxInt buffered = RxInt(0);

  final RxInt duration = RxInt(0);

  int durationInMilliseconds = 0;

  void updateDuration(Duration value) {
    duration.value = value.inSeconds;
    durationInMilliseconds = value.inMilliseconds;
  }

  int _playerCount = 0;

  final RxDouble _playbackSpeed = Pref.playSpeedDefault.obs;
  late final _rateCoordinator = PlaybackRateCoordinator(
    initialRate: _playbackSpeed.value,
    apply: _applyPlaybackRate,
    onConfirmed: _onPlaybackRateConfirmed,
  );

  double get longPressTargetSpeed {
    // 提示文字的 Obx 始终订阅手势状态，不能只读取普通配置或协调器字段。
    final temporaryRate = longPressStatus.value
        ? _pacing?.target ?? _rateCoordinator.temporaryRate
        : null;
    return temporaryRate ??
        (enableAutoLongPressSpeed
            ? _rateCoordinator.baseRate * 2
            : longPressSpeed);
  }

  String get longPressRateLabel {
    final target = longPressTargetSpeed;
    final applied = playbackSpeed;
    if (_pacing != null && applied < target) {
      return '目标 $target× · $applied 倍速';
    }
    return '$target倍速';
  }

  // 应用内音量与系统媒体音量相互独立，后台播放只检查系统音量。
  final systemMediaMuted = false.obs;
  final RxDouble volume = RxDouble(
    PlatformUtils.isDesktop
        ? Pref.desktopVolume
        : Pref.enableAppVolume
        ? Pref.appVolume
        : 1.0,
  );
  final setSystemBrightness = Pref.setSystemBrightness;

  final RxDouble brightness = (-1.0).obs;

  final RxBool showControls = false.obs;

  final RxBool showBrightnessStatus = false.obs;

  final RxBool longPressStatus = false.obs;
  final RxBool longPressSpeedLocked = false.obs;

  final RxBool controlsLock = false.obs;

  final RxBool isFullScreen = false.obs;
  final _fullscreenTransitionLandscape = RxnBool();
  bool useFullscreenLayout(Size viewport) => useFullscreenViewportLayout(
    viewport: viewport,
    fullscreen: isFullScreen.value,
    targetLandscape: _fullscreenTransitionLandscape.value,
  );

  bool isLive = false;

  bool _isVertical = false;

  final Rx<VideoFitType> videoFit = Rx(.contain);

  late final RxBool continuePlayInBackground =
      Pref.continuePlayInBackground.obs;

  bool _playWhenReady = false;

  // 记录历史记录
  int? _aid;
  String? _bvid;
  int? cid;
  int? _epid;
  int? _seasonId;
  int? _pgcType;
  VideoType _videoType = VideoType.ugc;
  int _heartDuration = 0;
  PlaybackResume? _playbackResume;
  int? width;
  int? height;

  late final tryLook = !Accounts.get(AccountType.video).isLogin && Pref.p1080;

  late DataSource dataSource;

  Timer? _timer;

  Box setting = GStorage.setting;

  // final Durations durations;

  String get bvid => _bvid!;

  /// 视频播放速度
  double get playbackSpeed => _playbackSpeed.value;

  // 长按倍速
  double get longPressSpeed => Pref.longPressSpeedDefault;

  /// [videoPlayerController] instance of Player
  Player? get videoPlayerController => _videoPlayerController;

  /// [videoController] instance of Player
  VideoController? get videoController => _videoController.value;

  bool isMuted = false;

  /// 听视频
  late final RxBool onlyPlayAudio = false.obs;

  /// 镜像
  late final RxBool flipX = false.obs;

  late final RxBool flipY = false.obs;

  final RxBool isBuffering = true.obs;

  /// 全屏方向
  // ignore: unnecessary_getters_setters
  bool get isVertical => _isVertical;

  set isVertical(bool value) {
    _isVertical = value;
  }

  /// 弹幕开关
  late final RxBool enableShowDanmaku = Pref.enableShowDanmaku.obs;
  late final RxBool enableShowLiveDanmaku = Pref.enableShowLiveDanmaku.obs;
  RxBool get enableShowDanmakuAdaptive =>
      isLive ? enableShowLiveDanmaku : enableShowDanmaku;

  late final bool autoPiP = Pref.autoPiP;
  bool get isPipMode =>
      (Platform.isAndroid && AndroidHelper.isPipMode) ||
      (PlatformUtils.isDesktop && isDesktopPip);
  late bool isDesktopPip = false;
  late Rect _lastWindowBounds;
  static Rect? _lastPipBounds;

  Rect _adjustPipBounds(Rect lastRect, Size size, double aspectRatio) {
    final lastSize = lastRect.size;
    final lastOrientation = lastSize.orientation;
    final orientation = size.orientation;

    if (lastOrientation != orientation) {
      final double width, height;
      switch (orientation) {
        case .portrait:
          if (lastSize.width > size.height) {
            height = min(lastSize.width, _lastWindowBounds.size.height);
            width = height * aspectRatio;
          } else {
            height = size.height;
            width = size.width;
          }
        case .landscape:
          if (lastSize.height > size.width) {
            width = lastSize.height;
            height = width / aspectRatio;
          } else {
            height = size.height;
            width = size.width;
          }
      }

      return _lastPipBounds = Rect.fromLTWH(
        lastRect.left,
        lastRect.top,
        width,
        height,
      );
    }
    return _lastPipBounds = Rect.fromLTWH(
      lastRect.left,
      lastRect.top,
      lastSize.width,
      lastSize.width / aspectRatio,
    );
  }

  bool updatePipBounds() {
    if (isDesktopPip) {
      windowManager.getBounds().then((rect) {
        if (isDesktopPip) _lastPipBounds = rect;
      });
      return true;
    }
    return false;
  }

  late final showWindowTitleBar = Pref.showWindowTitleBar;
  late final RxBool isAlwaysOnTop = false.obs;
  Future<void> setAlwaysOnTop(bool value) {
    isAlwaysOnTop.value = value;
    return windowManager.setAlwaysOnTop(value);
  }

  Future<void> exitDesktopPip() {
    isDesktopPip = false;
    return Future.wait([
      if (showWindowTitleBar)
        windowManager.setTitleBarStyle(TitleBarStyle.normal),
      windowManager.setMinimumSize(const Size(400, 700)),
      windowManager.setBounds(_lastWindowBounds),
      setAlwaysOnTop(false),
      windowManager.setAspectRatio(0),
    ]);
  }

  Future<void> enterDesktopPip() async {
    if (isFullScreen.value) return;

    isDesktopPip = true;

    _lastWindowBounds = await windowManager.getBounds();

    if (showWindowTitleBar) {
      windowManager.setTitleBarStyle(TitleBarStyle.hidden);
    }

    const shortSide = 280.0;
    const minShortSide = 160.0;
    final Size size;
    final Size minimumSize;
    final state = videoPlayerController!.state;
    int width = state.width;
    int height = state.height;
    if (width == 0) width = this.width ?? 16;
    if (height == 0) height = this.height ?? 9;
    final aspectRatio = width / height;
    if (height > width) {
      size = Size(shortSide, shortSide / aspectRatio);
      minimumSize = Size(minShortSide, minShortSide / aspectRatio);
    } else {
      size = Size(shortSide * aspectRatio, shortSide);
      minimumSize = Size(minShortSide * aspectRatio, minShortSide);
    }

    await windowManager.setMinimumSize(minimumSize);
    setAlwaysOnTop(true);
    if (_lastPipBounds != null) {
      windowManager.setBounds(
        _adjustPipBounds(_lastPipBounds!, size, aspectRatio),
      );
    } else {
      windowManager.setSize(size);
    }
    windowManager.setAspectRatio(width / height);
  }

  void toggleDesktopPip() {
    if (isDesktopPip) {
      exitDesktopPip();
    } else {
      enterDesktopPip();
    }
  }

  late bool _isAutoEnterPip = false;
  bool get isAutoEnterPip => _isAutoEnterPip;

  static bool get _isCurrVideoPage {
    final routing = Get.routing;
    if (routing.route is! GetPageRoute) {
      return false;
    }
    return _isVideoPage(routing.current);
  }

  static bool _isVideoPage(String routeName) {
    return routeName == '/videoV' || routeName == '/liveRoom';
  }

  void enterPip({bool autoEnter = false}) {
    if (isMedia3Hdr) {
      PageUtils.enterPip(
        autoEnter: autoEnter,
        width: width,
        height: height,
        isLive: isLive,
        isPlaying: playerStatus.isPlaying,
      );
      return;
    }
    if (videoPlayerController case NativePlayer(:final state)) {
      if (Platform.isIOS) {
        if (videoController?.id.value case final textureId?) {
          IOSPipHelper.enter(
            textureId,
            width: state.width == 0 ? width : state.width,
            height: state.height == 0 ? height : state.height,
            autoEnter: autoEnter,
            state: _iosPipState(state),
          );
        }
        return;
      }
      PageUtils.enterPip(
        autoEnter: autoEnter,
        width: state.width == 0 ? width : state.width,
        height: state.height == 0 ? height : state.height,
        isLive: isLive,
        isPlaying: playerStatus.isPlaying,
      );
    }
  }

  void _disableAutoEnterPip() {
    if (_isAutoEnterPip) {
      if (Platform.isIOS) {
        IOSPipHelper.disableAutoEnter();
      } else {
        PiliAndroidHelper.disableAutoEnterPip();
      }
    }
  }

  Map<String, Object> _iosPipState(PlayerState state, [Duration? position]) {
    return {
      'isPlaying': playerStatus.isPlaying,
      'isBuffering': isBuffering.value,
      'isLive': isLive,
      'position': (position ?? state.position).inMilliseconds,
      'duration': durationInMilliseconds,
      'speed': state.rate,
    };
  }

  void _updateIOSPip([Duration? position]) {
    if (Platform.isIOS && IOSPipHelper.needsUpdate) {
      if (_videoPlayerController case final player?) {
        IOSPipHelper.update(_iosPipState(player.state, position));
      }
    }
  }

  // 弹幕相关配置
  late final enableTwoFingerDoubleTapDm =
      PlatformUtils.isMobile && Pref.enableTwoFingerDoubleTapDm;
  late final enableTapDm = PlatformUtils.isMobile && Pref.enableTapDm;
  late RuleFilter filters = Pref.danmakuFilterRule;
  // 关联弹幕控制器
  DanmakuController<DanmakuExtra>? danmakuController;
  bool showDanmaku = true;
  Set<int> dmState = <int>{};
  late final mergeDanmaku = Pref.mergeDanmaku;
  late final String midHash = getCrc32(
    ascii.encode(Accounts.main.mid.toString()),
    0,
  ).toRadixString(16);
  late final RxDouble danmakuOpacity = Pref.danmakuOpacity.obs;

  late List<double> speedList = Pref.speedList;
  late bool enableAutoLongPressSpeed = Pref.enableAutoLongPressSpeed;
  late final showControlDuration = Pref.enableLongShowControl
      ? const Duration(seconds: 30)
      : const Duration(seconds: 3);
  // 字幕
  late double subtitleFontScale = Pref.subtitleFontScale;
  late double subtitleFontScaleFS = Pref.subtitleFontScaleFS;
  late int subtitlePaddingH = Pref.subtitlePaddingH;
  int? tmpSubtitlePaddingB;
  late int subtitlePaddingB = Pref.subtitlePaddingB;
  late double subtitleBgOpacity = Pref.subtitleBgOpacity;
  final bool showVipDanmaku = Pref.showVipDanmaku; // loop unswitching
  late double subtitleStrokeWidth = Pref.subtitleStrokeWidth;
  late int subtitleFontWeight = Pref.subtitleFontWeight;

  // settings
  late final showFSActionItem = Pref.showFSActionItem;
  late final enableShrinkVideoSize = Pref.enableShrinkVideoSize;
  late final darkVideoPage = Pref.darkVideoPage;
  late final enableSlideVolumeBrightness = Pref.enableSlideVolumeBrightness;
  late final enableSlideFS = Pref.enableSlideFS;
  late final enableScrollVolume = Pref.enableScrollVolume;
  late final enableDragSubtitle = Pref.enableDragSubtitle;
  late final fastForBackwardInSeconds = Pref.fastForBackwardDuration;
  late final fastForBackwardDuration = Duration(
    seconds: fastForBackwardInSeconds,
  );

  late final horizontalSeasonPanel = Pref.horizontalSeasonPanel;
  late final preInitPlayer = Pref.preInitPlayer;
  late final showRelatedVideo = Pref.showRelatedVideo;
  late final showVideoReply = Pref.showVideoReply;
  late final showBangumiReply = Pref.showBangumiReply;
  late final reverseFromFirst = Pref.reverseFromFirst;
  late final horizontalPreview = Pref.horizontalPreview;
  late final showDmChart = Pref.showDmChart;
  late final showViewPoints = Pref.showViewPoints;
  late final showFsScreenshotBtn = Pref.showFsScreenshotBtn;
  late final showFsLockBtn = Pref.showFsLockBtn;
  late final keyboardControl = Pref.keyboardControl;
  late final uiScale = Pref.uiScale;

  late final bool autoEnterFullScreen = Pref.autoEnterFullScreen;
  late final bool autoExitFullscreen = Pref.autoExitFullscreen;
  late final bool autoPlayEnable = Pref.autoPlayEnable;
  late final bool enableVerticalExpand = Pref.enableVerticalExpand;
  late final bool pipNoDanmaku = Pref.pipNoDanmaku;

  late final bool tempPlayerConf = Pref.tempPlayerConf;

  late int? cacheVideoQa = PlatformUtils.isMobile ? null : Pref.defaultVideoQa;
  late int cacheAudioQa = Pref.defaultAudioQa;
  bool enableHeart = true;
  late final String? hwdec = Pref.enableHA ? Pref.hardwareDecoding : null;

  late final progressType = Pref.btmProgressBehavior;
  late final enableQuickDouble = Pref.enableQuickDouble;
  late final fullScreenGestureReverse = Pref.fullScreenGestureReverse;

  late final isRelative = Pref.useRelativeSlide;
  late final offset = isRelative
      ? Pref.sliderDuration / 100
      : Pref.sliderDuration * 1000;

  num get sliderScale => isRelative ? durationInMilliseconds * offset : offset;

  // 播放顺序相关
  late PlayRepeat playRepeat = Pref.playRepeat;

  TextStyle get subTitleStyle => TextStyle(
    height: 1.5,
    fontSize:
        16 * (isFullScreen.value ? subtitleFontScaleFS : subtitleFontScale),
    letterSpacing: 0.1,
    wordSpacing: 0.1,
    color: Colors.white,
    fontWeight: FontWeight.values[subtitleFontWeight],
    backgroundColor: subtitleBgOpacity == 0
        ? null
        : Colors.black.withValues(alpha: subtitleBgOpacity),
  );

  late final Rx<SubtitleViewConfiguration> subtitleConfig = getSubConfig.obs;

  SubtitleViewConfiguration get getSubConfig {
    final subTitleStyle = this.subTitleStyle;
    return SubtitleViewConfiguration(
      style: subTitleStyle,
      strokeStyle: subtitleBgOpacity == 0
          ? subTitleStyle.copyWith(
              color: null,
              background: null,
              backgroundColor: null,
              foreground: Paint()
                ..color = Colors.black
                ..style = PaintingStyle.stroke
                ..strokeWidth = subtitleStrokeWidth,
            )
          : null,
      padding: EdgeInsets.only(
        left: subtitlePaddingH.toDouble(),
        right: subtitlePaddingH.toDouble(),
        bottom: subtitlePaddingB.toDouble(),
      ),
      textScaleFactor: 1,
    );
  }

  void updateSubtitleStyle() {
    subtitleConfig.value = getSubConfig;
    if (_hdrMedia3Controller case final hdr?) {
      unawaited(
        hdr.setSubtitleStyle(
          fontScale: isFullScreen.value
              ? subtitleFontScaleFS
              : subtitleFontScale,
          bottomPadding: subtitlePaddingB.toDouble(),
          horizontalPadding: subtitlePaddingH.toDouble(),
          backgroundOpacity: subtitleBgOpacity,
        ),
      );
    }
  }

  Future<void> setSubtitleVtt(
    String vtt, {
    String? language,
    String? label,
  }) async {
    final hdr = _hdrMedia3Controller;
    if (hdr == null) return;
    await hdr.setSubtitle(vtt: vtt, language: language, label: label);
  }

  Future<void> clearSubtitle() async {
    await _hdrMedia3Controller?.clearSubtitle();
  }

  // 路由退出前先清理 HDR 的独立 Surface，避免下一页显示期间暂留上一帧。
  Future<void> hideHdrSurface() => _hideOutputFuture ??= _hideVideoOutput();

  /// 页面重新可见时恢复视频层；弹层返回可能留下过期的隐藏标记。
  void restoreVideoOutput() {
    if (_isCloseAll) return;
    _hideOutputFuture = null;
    _routeExitPending = false;
    if (videoOutputHidden.value) {
      videoOutputHidden.value = false;
    }
  }

  Future<void> _hideVideoOutput() async {
    videoOutputHidden.value = true;
    if (Platform.isAndroid) {
      // 视图先同步隐藏，原生 detach/release 在后台完成；返回动画不等待 worker。
      if (_mpvHdrController case final controller?) {
        unawaited(controller.hideSurface().catchError((_) {}));
      }
      if (_hdrMedia3Controller case final controller?) {
        unawaited(controller.hideSurface().catchError((_) {}));
      }
    }
    // 等 Flutter 和原生平台视图提交隐藏，再开始返回路由动画。
    await WidgetsBinding.instance.endOfFrame;
  }

  void onUpdatePadding(EdgeInsets padding) {
    tmpSubtitlePaddingB = null;
    subtitlePaddingB = padding.bottom.round().clamp(0, 200);
    updateSubtitleStyle();
    putSubtitleSettings();
  }

  static PlPlayerController? get instance => _instance;

  static bool instanceExists() {
    return _instance != null;
  }

  static void setPlayCallBack(
    PlayCallback? playCallBack, {
    PlayOwner? playOwner,
  }) {
    _playCallBack = playCallBack;
    _playOwner = playOwner;
  }

  static PlayOwner? _playOwner;
  static PlayOwner? get playOwner => _playOwner;
  static PlayCallback? _playCallBack;

  static Future<void>? playIfExists() {
    return _playCallBack?.call();
  }

  // try to get PlayerStatus
  static PlayerStatus? getPlayerStatusIfExists() {
    return _instance?.playerStatus.value;
  }

  static Future<void> pauseIfExists({
    bool notify = true,
    bool isInterrupt = false,
  }) async {
    if (_instance?.playerStatus.isPlaying ?? false) {
      await _instance?.pause(notify: notify, isInterrupt: isInterrupt);
    }
  }

  static Future<void>? seekToIfExists(Duration position) {
    return _instance?.seekTo(position);
  }

  static double? getVolumeIfExists() {
    return _instance?.volume.value;
  }

  static Future<void>? refreshVolumeModeIfExists() =>
      _instance?._refreshVolumeMode();

  static Future<void>? setVolumeIfExists(
    double volumeNew, {
    bool showIndicator = true,
  }) {
    return _instance?.setVolume(volumeNew, showIndicator: showIndicator);
  }

  Box video = GStorage.video;

  bool visible = true;
  // 和定位完成的判断使用相同容差，忽略不足一秒的时钟抖动。
  static const _positionTolerance = Duration(seconds: 1);
  Duration? _backgroundFilePosition;
  bool _reportedMutedStall = false;
  ({Duration start, double rate, Stopwatch clock})? _mutedBackground;

  void onVideoLifecycleChanged(AppLifecycleState state) {
    visible = state == .resumed;
    if (state == .paused) {
      final playingFile =
          dataStatus.loaded &&
          isFileSource &&
          continuePlayInBackground.value &&
          isPlaying &&
          !isCompleted &&
          !isSeeking.value &&
          !_processing &&
          _playbackResume?.pendingTarget == null &&
          _bufferingSeekTarget.value == null;
      _backgroundFilePosition = playingFile ? currentPosition : null;
      // 解冻时位置回调可能早于 resumed，不能用已经刷新的媒体卡片判断停顿。
      _mutedBackground =
          playingFile &&
              Platform.isAndroid &&
              !_reportedMutedStall &&
              systemMediaMuted.value &&
              !isBuffering.value &&
              currentRate > 0
          ? (
              start: currentPosition,
              rate: currentRate,
              clock: Stopwatch()..start(),
            )
          : null;
    } else if (visible) {
      final muted = _mutedBackground;
      _mutedBackground = null;
      // 有些位置事件先于 resumed 到达，回前台时再核实是否需要定位。
      final last = _backgroundFilePosition;
      if (last == null) return;
      final current = currentPosition;
      if (last - current >= _positionTolerance) {
        _onPositionChanged(current);
      } else if (isPlaying &&
          !isCompleted &&
          !isBuffering.value &&
          !isSeeking.value &&
          !_routeExitPending &&
          continuePlayInBackground.value) {
        videoPlayerServiceHandler?.syncResumedPosition(current);
        if (muted != null &&
            systemMediaMuted.value &&
            currentRate == muted.rate &&
            current >= muted.start &&
            muted.clock.elapsed - (current - muted.start) * (1 / muted.rate) >=
                const Duration(seconds: 5)) {
          _reportedMutedStall = true;
          SmartDialog.showToast('静音时后台播放曾停顿，可调高媒体音量或在亮屏时用画中画');
        }
      }
    }
  }

  DeviceOrientation? _orientation;
  late final checkIsAutoRotate = Platform.isAndroid && mode != .gravity;
  StreamSubscription<OrientationParams>? _orientationListener;

  void _stopOrientationListener() {
    _orientationListener?.cancel();
    _orientationListener = null;
  }

  void _onOrientationChanged(OrientationParams param) {
    _orientation = param.orientation;
    if (Platform.isIOS && !visible) return;
    if (controlsLock.value) return;
    final orientation = param.orientation;
    final isFullScreen = this.isFullScreen.value;
    if (checkIsAutoRotate &&
        param.isAutoRotate != true &&
        (!isFullScreen ||
            _isVertical ||
            orientation == .portraitUp ||
            orientation == .portraitDown)) {
      return;
    }
    switch (orientation) {
      case .portraitUp:
        if (!horizontalScreen && !_isVertical && isFullScreen) {
          if (!isManualFS) {
            triggerFullScreen(status: false, orientation: orientation);
          }
        } else {
          portraitUpMode();
        }
      case .portraitDown:
        if (!horizontalScreen) return;
        portraitDownMode();
      case .landscapeLeft:
        if (!horizontalScreen && !isFullScreen) {
          triggerFullScreen(orientation: orientation, isManualFS: false);
        } else {
          landscapeLeftMode();
        }
      case .landscapeRight:
        if (!horizontalScreen && !isFullScreen) {
          triggerFullScreen(orientation: orientation, isManualFS: false);
        } else {
          landscapeRightMode();
        }
    }
  }

  @visibleForTesting
  PlPlayerController.forTesting(Player player)
    : _videoPlayerController = player {
    _playerCount = 1;
    enableHeart = false;
    _startListeners(player);
  }

  @visibleForTesting
  PlPlayerController.forTestingMedia3(
    HdrMedia3Controller controller,
    DataSource source,
  ) {
    _playerCount = 1;
    enableHeart = false;
    dataSource = source;
    _hdrMedia3Controller = controller;
    _listenToHdr(controller);
  }

  // 添加一个私有构造函数
  PlPlayerController._() {
    if (PlatformUtils.isMobile && !DeviceUtils.isChromeOS) {
      _orientationListener = NativeDeviceOrientationPlatform.instance
          .onOrientationChanged(
            checkIsAutoRotate: checkIsAutoRotate,
            angleDegrees: Platform.isAndroid ? Pref.angleDegrees : null,
          )
          .listen(_onOrientationChanged);
    }

    if (!Accounts.heartbeat.isLogin || Pref.historyPause) {
      enableHeart = false;
    }

    if (Platform.isAndroid && autoPiP) {
      if (DeviceUtils.sdkInt < 31) {
        final callback = Runnable.implement($Runnable(run: _onUserLeaveHint));
        AndroidHelper$ToDart.onUserLeaveHint = callback;
        callback.release();
      } else {
        _isAutoEnterPip = true;
      }
    } else if (Platform.isIOS && autoPiP && IOSPipHelper.isAvailable) {
      _isAutoEnterPip = true;
    }
  }

  void _onUserLeaveHint() {
    if (playerStatus.isPlaying && _isCurrVideoPage) {
      enterPip();
    }
  }

  // 获取实例 传参
  static PlPlayerController getInstance({bool isLive = false}) {
    // 如果实例尚未创建，则创建一个新实例
    final controller = _instance ??= PlPlayerController._();
    controller._previousContextWasLive = controller.isLive;
    return controller
      ..isLive = isLive
      .._playerCount += 1;
  }

  bool _processing = false;
  int _sourceGeneration = 0;
  bool _previousContextWasLive = false;
  bool get processing => _processing;

  // offline
  bool get isFileSource => dataSource is FileSource;

  bool ownsVideo(String videoBvid, int videoCid) =>
      !isLive && _bvid == videoBvid && cid == videoCid;

  // 初始化资源
  Future<void> setDataSource(
    DataSource dataSource, {
    bool isLive = false,
    PlaybackRequest? liveRequest,
    bool autoplay = true,
    // 初始化播放位置
    Duration? seekTo,
    PlaybackResume? playbackResume,
    // 初始化播放速度
    double speed = 1.0,
    int? width,
    int? height,
    Duration? duration,
    // 方向
    bool? isVertical,
    // 记录历史记录
    int? aid,
    String? bvid,
    int? cid,
    int? epid,
    int? seasonId,
    int? pgcType,
    VideoType? videoType,
    VoidCallback? onInit,
    Volume? volume,
    bool autoFullScreenFlag = false,
  }) async {
    if (liveRequest?.isCurrent == false) return;
    _sourceGeneration++;
    _backgroundFilePosition = null;
    videoOutputHidden.value = false;
    _startupAudioPending = false;
    _cancelLiveVideoStartup();
    _hideOutputFuture = null;
    _routeExitPending = false;
    try {
      _processing = true;
      _playbackResume = playbackResume;
      if (_previousContextWasLive && !isLive) {
        onlyPlayAudio.value = false;
      }
      _previousContextWasLive = isLive;
      _pendingMpvHdrError = null;
      _stopLongPressPacing();
      _rateCoordinator.resetForSource();
      longPressSpeedLocked.value = false;
      longPressStatus.value = false;
      _playbackSpeed.value = _rateCoordinator.baseRate;
      this.isLive = isLive;
      _videoType = videoType ?? VideoType.ugc;
      this.width = width;
      this.height = height;
      if (HdrSwitchTrace.enabled) {
        _hdrTraceSource = HdrSwitchTrace.nextId();
        _hdrTraceOperation = _hdrTraceSource;
        _recordHdrTrace('source.begin', {
          'fromMedia3': _hdrMedia3Controller != null,
          'fromMpvHdr': _mpvHdrController != null,
          'target': switch (dataSource) {
            HdrNetworkSource(:final useMpvHdr) =>
              useMpvHdr ? 'mpvHdr' : 'media3Hdr',
            NetworkSource(:final hdrCompatibility) =>
              hdrCompatibility ? 'mpvCompatHdr' : 'mpvCompat',
            FileSource() => 'mpvFile',
          },
          'width': width,
          'height': height,
          'startMs': seekTo?.inMilliseconds,
          'durationMs': duration?.inMilliseconds,
          'autoplay': autoplay,
          'audioOnly': onlyPlayAudio.value,
        });
      }
      this.dataSource = dataSource;
      _bufferingSeekTarget.value = null;
      if (const bool.fromEnvironment('PILIEXO_MPV_HDR_SOURCE_TRACE')) {
        // 仅本机固定码流对照构建启用；普通构建不记录签名媒体地址。
        debugPrint(
          'PiliSourceTrace video=${dataSource.videoSource} '
          'audio=${dataSource.audioSource}',
        );
      }
      clearStatusBarAmbientFrame();
      _resetPlaybackInsight();
      // 初始化视频倍速
      // _playbackSpeed.value = speed;
      // 初始化数据加载状态
      dataStatus.value = DataStatus.loading;
      // 初始化全屏方向
      _isVertical = isVertical ?? false;
      _aid = aid;
      _bvid = bvid;
      this.cid = cid;
      _epid = epid;
      _seasonId = seasonId;
      _pgcType = pgcType;
      if (onInit != null) {
        _onInitCallback = onInit;
      }
      if (dataSource is HdrNetworkSource) {
        _hdrFallbackInProgress = false;
        _hdrFallbackToastShown = false;
      }

      if (showSeekPreview) {
        _clearPreview();
      }
      cancelLongPressTimer();
      if (isPlaying) {
        await pause(notify: false);
      }
      if (liveRequest?.isCurrent == false) return;
      // pause() 会清除旧后端的意图；在新后端创建前恢复本次请求的目标状态。
      _playWhenReady = autoplay;

      if (_playerCount == 0) {
        return;
      }
      _closeAudioStreams();
      // 配置Player 音轨、字幕等等
      await _createVideoController(
        dataSource,
        seekTo,
        volume,
        liveRequest,
        autoplay: autoplay,
      );
      if (liveRequest?.isCurrent == false) return;

      if (_playerCount == 0) {
        await _disposeHdrController();
        await _disposeMpvHdrController();
        _removeListeners();
        _videoPlayerController?.dispose();
        _videoPlayerController = null;
        _videoController.value = null;
        return;
      }

      updateDuration(duration ?? currentDuration);
      position.value = buffered.value = seekTo?.inSeconds ?? 0;

      dataStatus.value = .loaded;

      if (autoFullScreenFlag && autoEnterFullScreen) {
        triggerFullScreen(status: true);
      }

      await _initializePlayer(liveRequest, autoplay: autoplay);
      if (liveRequest?.isCurrent == false) return;
      if (HdrSwitchTrace.enabled) _recordHdrTrace('source.initialized');
      if (autoplay) _startBandwidthRefresh();
      onInit?.call();
    } catch (err, stackTrace) {
      if (liveRequest?.isCurrent == false) return;
      _cancelLiveVideoStartup();
      if (HdrSwitchTrace.enabled) _recordHdrTrace('source.failed');
      if (dataSource is HdrNetworkSource && dataSource.useMpvHdr) {
        await _fallbackMpvHdrToMedia3(
          dataSource,
          err.toString(),
          initialPosition: seekTo,
          initialDuration: duration,
        );
        return;
      }
      if (dataSource is HdrNetworkSource) {
        if (!_hdrFallbackInProgress) {
          await _fallbackHdrToMpv(
            errorCode: err.runtimeType.toString(),
            errorMessage: err.toString(),
          );
        }
        return;
      }
      dataStatus.value = DataStatus.error;
      if (kDebugMode) {
        debugPrint(stackTrace.toString());
        debugPrint('plPlayer err:  $err');
      }
    } finally {
      _processing = false;
      await _updatePlaybackResume();
      if (_pendingMpvHdrError case final message?) {
        _pendingMpvHdrError = null;
        if (this.dataSource case final HdrNetworkSource source
            when source.useMpvHdr) {
          unawaited(_fallbackMpvHdrToMedia3(source, message));
        }
      }
    }
  }

  String? shadersDirPath;
  Future<String> get copyShadersToExternalDirectory async {
    if (shadersDirPath != null) {
      return shadersDirPath!;
    }

    return shadersDirPath = await AssetUtils.getOrCopy(
      'assets/shaders',
      Assets.mpvAnime4KShaders.followedBy(Assets.mpvAnime4KShadersLite),
      path.join(appSupportDirPath, 'anime_shaders'),
    );
  }

  late final isAnim = _pgcType == 1 || _pgcType == 4;
  late final Rx<SuperResolutionType> superResolutionType =
      (isAnim ? Pref.superResolutionType : SuperResolutionType.disable).obs;
  Future<void> setShader([SuperResolutionType? type, NativePlayer? pp]) async {
    // 原生解码 Surface 不经过 shader 管线；不修改超分偏好，GPU 路径仍使用原设置。
    if (!supportsVideoShaders) return;
    if (type == null) {
      type = superResolutionType.value;
    } else {
      superResolutionType.value = type;
      if (isAnim && !tempPlayerConf) {
        setting.put(SettingBoxKey.superResolutionType, type.index);
      }
    }
    pp ??= _videoPlayerController!;
    switch (type) {
      case SuperResolutionType.disable:
        return pp.command(const ['change-list', 'glsl-shaders', 'clr', '']);
      case SuperResolutionType.efficiency:
        return pp.command([
          'change-list',
          'glsl-shaders',
          'set',
          PathUtils.buildShadersAbsolutePath(
            await copyShadersToExternalDirectory,
            Assets.mpvAnime4KShadersLite,
          ),
        ]);
      case SuperResolutionType.quality:
        return pp.command([
          'change-list',
          'glsl-shaders',
          'set',
          PathUtils.buildShadersAbsolutePath(
            await copyShadersToExternalDirectory,
            Assets.mpvAnime4KShaders,
          ),
        ]);
    }
  }

  Future<Player> _initPlayer({HdrNetworkSource? nativeHdrSource}) async {
    assert(_videoPlayerController == null);
    final opt = {
      'video-sync': Pref.videoSync,
      'audio-delay': BluetoothLatencyService.instance.mpvAudioDelaySeconds,
      ...MpvAudioOptions.forOutput(
        isAndroid: Platform.isAndroid,
        output: Pref.audioOutput,
        isLive: isLive,
      ),
      'volume-max': kMaxVolume.toString(),
      if (nativeHdrSource != null) 'hwdec': hwdec ?? 'no',
    };
    final autosync = Pref.autosync;
    opt['autosync'] = autosync;

    liveStartupTrace('player.create.begin');
    final player = await Player.create(
      configuration: PlayerConfiguration(
        logLevel: kDebugMode ? .warn : .error,
        options: opt,
      ),
    );
    liveStartupTrace('player.create.reply');

    // >100% 的音量走 af 增益+限幅，避免直接放大 mpv volume 导致削波
    liveStartupTrace('player.volume.begin');
    final registration = Platform.isAndroid
        ? MpvAudioStream.install(player.handle)
        : null;
    await setVolumeCapped(
      player,
      _effectivePlayerVolume,
    );
    _audioProtocolInstalled = await registration ?? false;
    liveStartupTrace('player.volume.reply');

    assert(videoController == null);

    if (nativeHdrSource != null) {
      final output = MpvHdrController(
        player,
        codecs: nativeHdrSource.video.codecs,
        hardwareEnabled: hwdec != null,
        qualityCode: nativeHdrSource.qualityCode,
        width: nativeHdrSource.video.width,
        height: nativeHdrSource.video.height,
      );
      _mpvHdrController = output;
      _mpvHdrErrors = output.errors.listen((message) {
        if (!identical(_mpvHdrController, output)) return;
        if (processing) {
          _pendingMpvHdrError = message;
        } else if (dataSource case final HdrNetworkSource source) {
          unawaited(_fallbackMpvHdrToMedia3(source, message));
        }
      });
      try {
        await output.initialize();
        output.diagnostics.addListener(_notifyPlaybackInsight);
      } catch (_) {
        await _disposeMpvHdrController();
        await player.dispose();
        rethrow;
      }
    } else {
      _videoController.value = await VideoController.create(
        player,
        configuration: VideoControllerConfiguration(
          enableHardwareAcceleration: hwdec != null,
          // 立即挂载 Surface 保持起播速度；真实尺寸就绪后再放行首帧通知。
          androidAttachSurfaceAfterVideoParameters: false,
          hwdec: hwdec,
        ),
      );
      liveStartupTrace('video.controller.reply');
    }

    if (Platform.isAndroid) {
      // 避免切源期间的 mpv 空闲画面重设暂停视频的输出尺寸。
      player.setProperty('force-window', 'no');
    }
    // keep-open 保留结尾画面；pause=no 让用户拖回时间轴后可直接继续解码。
    player
      ..setProperty('keep-open', Pref.keepLastFrame ? 'yes' : 'no')
      ..setProperty('keep-open-pause', 'no')
      ..setMediaHeader(
        userAgent: BrowserUa.pc,
        referer: HttpString.baseUrl,
      );

    _startListeners(player);

    return player;
  }

  late final buffer = Pref.initBuffer(_playbackSpeed.value);
  late final liveBuffer = Pref.initLiveBuffer();

  bool _canUseMedia3Hdr(DataSource source) =>
      Platform.isAndroid &&
      !isLive &&
      // 播放页创建 HDR 源前已应用全局设置或本页覆盖，不再覆盖用户热切换。
      source is HdrNetworkSource &&
      !source.useMpvHdr;

  Future<void> _disposeMpvHdrController() async {
    final controller = _mpvHdrController;
    _mpvHdrController = null;
    mpvHdrActive.value = false;
    await _mpvHdrErrors?.cancel();
    _mpvHdrErrors = null;
    if (controller != null) {
      controller.diagnostics.removeListener(_notifyPlaybackInsight);
      try {
        await controller.hideSurface();
      } finally {
        await controller.dispose();
      }
    }
  }

  Future<void> _fallbackMpvHdrToMedia3(
    HdrNetworkSource source,
    String message, {
    Duration? initialPosition,
    Duration? initialDuration,
  }) async {
    if (_mpvHdrFallbackInProgress ||
        _playerCount == 0 ||
        !identical(dataSource, source)) {
      return;
    }
    _mpvHdrFallbackInProgress = true;
    final position = initialPosition ?? currentPosition;
    final autoplay = playWhenReady || isPlaying;
    final duration = initialDuration ?? currentDuration;
    final rate = playbackSpeed;
    try {
      if (kDebugMode) debugPrint('mpv HDR 回退：$message');
      SmartDialog.showToast('mpv HDR 输出不可用，已切换 ExoPlayer');
      await setDataSource(
        HdrNetworkSource(
          mpvAudio: source.mpvAudio,
          qualityCode: source.qualityCode,
          video: source.video,
          audio: source.audio,
          headers: source.headers,
          videoRepresentations: source.videoRepresentations,
        ),
        seekTo: position,
        playbackResume: _playbackResume,
        duration: duration,
        width: width,
        height: height,
        autoplay: autoplay,
        speed: rate,
        isVertical: _isVertical,
        aid: _aid,
        bvid: _bvid,
        cid: cid,
        epid: _epid,
        seasonId: _seasonId,
        pgcType: _pgcType,
        videoType: _videoType,
        onInit: _onInitCallback,
      );
    } finally {
      _mpvHdrFallbackInProgress = false;
    }
  }

  Future<void> _disposeHdrController() async {
    videoOutputReady.value = false;
    final subscription = _hdrSubscription;
    _hdrSubscription = null;
    await subscription?.cancel();
    final controller = _hdrMedia3Controller;
    _hdrMedia3Controller = null;
    if (controller != null) {
      try {
        await controller.hideSurface();
      } catch (_) {
        // 页面退出或引擎重启时通道可能已经关闭，仍需继续释放播放器状态。
      }
    }
    media3HdrActive.value = false;
    await controller?.dispose();
  }

  Future<void> _createHdrVideoController(
    HdrNetworkSource source,
    Duration? seekTo, {
    required bool autoplay,
  }) async {
    isBuffering.value = true;
    videoOutputReady.value = false;
    _heartDuration = 0;
    danmakuController?.clear();
    _initVideoFit();

    // HDR 与 mpv 切换时，先释放 mpv 的 Surface，避免两个解码器同时占用硬件。
    await _disposeMpvHdrController();
    if (_videoPlayerController != null) {
      _removeListeners();
      await _videoPlayerController?.dispose();
      _videoPlayerController = null;
      _videoController.value = null;
    }

    final controller = _hdrMedia3Controller ??= HdrMedia3Controller();
    final needsSubscription = _hdrSubscription == null;
    if (needsSubscription) {
      _listenToHdr(controller);
    }
    try {
      // 先订阅会话事件再初始化原生通道，避免首次进入时初始化阶段的
      // 格式/解码器事件落在两个 broadcast stream 的订阅间隙中。
      await controller.initialize(
        enableVideoDelay: Pref.bluetoothLatencyCompensation,
      );
    } catch (_) {
      if (needsSubscription) {
        await _hdrSubscription?.cancel();
        _hdrSubscription = null;
      }
      rethrow;
    }
    // 原生会话创建完成后再允许建立平台视图，避免视图工厂抢在会话前挂载。
    media3HdrActive.value = true;
    final resizeMode = videoFit.value.hdrResizeMode;
    if (controller.resizeMode != resizeMode) {
      await controller.setResizeMode(resizeMode);
    }
    if (usesAppVolume) await controller.setVolume(_effectivePlayerVolume);
    await controller.load(
      source,
      startPosition: seekTo ?? Duration.zero,
      playWhenReady: autoplay,
      keepLastFrame: Pref.keepLastFrame,
    );
    videoOutputReady.value = true;
    updateSubtitleStyle();
  }

  Future<MpvAudioStream?> _prepareAudioStream(MpvAudioSource? source) async {
    if (!_audioProtocolInstalled || source == null) return null;
    return MpvAudioStream.prepare(source);
  }

  void _closeAudioStreams() {
    _audioStream?.close();
    _audioStream = null;
    _pendingAudioStream?.close();
    _pendingAudioStream = null;
  }

  // 配置播放器
  Future<void> _createVideoController(
    DataSource dataSource,
    Duration? seekTo,
    Volume? volume,
    PlaybackRequest? liveRequest, {
    required bool autoplay,
  }) async {
    isBuffering.value = false;
    _heartDuration = 0;
    danmakuController?.clear();

    liveStartupTrace('bluetooth.begin');
    // 默认路径不等待平台查询；开启补偿时再同步当前蓝牙输出。
    if (Platform.isAndroid && Pref.bluetoothLatencyCompensation) {
      await BluetoothLatencyService.instance.refreshAndApply();
    }
    if (liveRequest?.isCurrent == false) return;
    liveStartupTrace('bluetooth.reply');
    _bindBluetoothLatency();

    if (_canUseMedia3Hdr(dataSource)) {
      await _createHdrVideoController(
        dataSource as HdrNetworkSource,
        seekTo,
        autoplay: autoplay,
      );
      return;
    }

    final wasMedia3 = _hdrMedia3Controller != null;
    final wasMpvHdr = _mpvHdrController != null;
    if (wasMedia3) {
      await _disposeHdrController();
      if (HdrSwitchTrace.enabled) _recordHdrTrace('media3.disposed');
    }

    var player = _videoPlayerController;
    var createdPlayer = false;

    final nativeSource = dataSource is HdrNetworkSource && dataSource.useMpvHdr
        ? dataSource
        : null;
    final waitForLiveFrame = _waitForLiveVideoFrame;
    // media-kit 每个纹理只发送一次首帧通知，直播换源需要重新等待。
    if (player != null &&
        (waitForLiveFrame ||
            (nativeSource != null) != (_mpvHdrController != null) ||
            (nativeSource != null &&
                _mpvHdrController?.matchesSource(
                      nativeSource,
                      hardwareEnabled: hwdec != null,
                    ) !=
                    true))) {
      await _disposeMpvHdrController();
      _removeListeners();
      await player.dispose();
      if (HdrSwitchTrace.enabled) _recordHdrTrace('mpv.disposed');
      player = null;
      _videoPlayerController = null;
      _videoController.value = null;
    }

    if (player == null) {
      player = await _initPlayer(nativeHdrSource: nativeSource);
      createdPlayer = true;
      if (_playerCount == 0) {
        await _disposeMpvHdrController();
        _removeListeners();
        player.dispose();
        player = null;
        _videoController.value = null;
        return;
      }
      _videoPlayerController = player;
      mpvHdrActive.value = _mpvHdrController != null;
      // 先挂载已创建的纹理，再打开媒体，避免暂停切换时首帧早于视图挂载。
      videoOutputReady.value = true;
      if (isAnim && superResolutionType.value != .disable) {
        await setShader();
      }
    }

    final startupAudio =
        createdPlayer &&
        Platform.isAndroid &&
        !isLive &&
        nativeSource == null &&
        !onlyPlayAudio.value;

    final Map<String, String> extras = {
      if (Platform.isAndroid)
        'framedrop': MpvFrameDropPolicy.optionFor(
          nativeHdr: nativeSource != null,
          hdrCompatibility:
              dataSource is NetworkSource && dataSource.hdrCompatibility,
          speed: _rateCoordinator.baseRate,
        ),
      // 文件局部选项在本次解码初始化前生效；切源不沿用上一段视频的需求。
      ...DecoderOperatingRate.options(
        plannedRate: DecoderOperatingRate.plan(
          isAndroid: Platform.isAndroid,
          hardwareEnabled:
              hwdec != null && !(_mpvHdrController?.profile5 ?? false),
          isLive: isLive,
          audioOnly: onlyPlayAudio.value,
          frameRate: dataSource.videoFrameRate,
          baseRate: _rateCoordinator.baseRate,
          temporaryRate: longPressTargetSpeed,
        ),
      ),
      if (dataSource is FileSource)
        'cache': 'no'
      else if (isLive)
        ...liveBuffer
      else
        ...buffer,
      // 直播接口返回的流可能仍包含视频轨，按当前模式显式选择轨道。
      'vid': onlyPlayAudio.value ? 'no' : 'auto',
      // 直播在首帧合成前保持静音；点播不在首帧前静音，避免吞掉开头声音。
      if (waitForLiveFrame) 'mute': 'yes',
    };

    String video = dataSource.videoSource;
    if (dataSource.audioSource case final audio? when (audio.isNotEmpty)) {
      if (onlyPlayAudio.value) {
        video = audio;
      } else if (Platform.isAndroid && !isLive && dataSource is NetworkSource) {
        // 独立读取在线分轨音频，避免视频积压触顶时音频被判读完。
        final stream = await _prepareAudioStream(dataSource.mpvAudio);
        if (_playerCount == 0 ||
            !identical(this.dataSource, dataSource) ||
            !identical(_videoPlayerController, player)) {
          stream?.close();
          return;
        }
        _audioStream = stream;
        extras['audio-files-append'] = MpvAudioRecovery.externalFile(
          stream?.uri ?? audio,
        );
        extras['demuxer-lavf-piliexo-refresh-mov-index'] = 'yes';
      } else {
        // dely_open need provide length
        video =
            ('edl://'
            '!no_chapters;'
            // '!delay_open,media_type=video;'
            '%${isFileSource ? utf8.encode(video).length : video.length}%$video;'
            '!new_stream;!no_chapters;'
            // '!delay_open,media_type=audio;'
            '%${isFileSource ? utf8.encode(audio).length : audio.length}%$audio');
      }
      audioFilterExtras(volume, map: extras);
    }

    // 独立音频流由 Android 按节点设置 Range，这里只计算 FFmpeg 实际拉取的轨道。
    if (dataSource is NetworkSource &&
        !isLive &&
        VideoUtils.needsAkamaiBoundedRange(
          dataSource.videoSource,
          _audioStream == null ? dataSource.audioSource : null,
          onlyAudio: onlyPlayAudio.value,
        )) {
      extras['stream-lavf-o'] = 'request_size=4194304';
    }

    if (HdrSwitchTrace.enabled &&
        Platform.isAndroid &&
        !isLive &&
        !onlyPlayAudio.value) {
      _bindHdrTrace(player, dataSource);
      _recordHdrTrace('mpv.open.request', {
        'positionMs': seekTo?.inMilliseconds,
        'externalAudio': extras.containsKey('audio-files-append'),
        'refreshMovIndex':
            extras['demuxer-lavf-piliexo-refresh-mov-index'] == 'yes',
      });
    }
    LiveVideoStartup? startup;
    if (liveRequest?.isCurrent == false) return;
    if (waitForLiveFrame) {
      startup = _liveVideoStartup = LiveVideoStartup(
        trace: liveStartupTraceEnabled ? liveStartupTrace : null,
      );
      _liveVideoStartupPlayer = player;
      waitingForLiveVideoFrame.value = true;
      _startLiveStartupProbe(player);
    }
    liveStartupTrace('mpv.open.request');
    await player.open(
      Media(
        video,
        start: _playbackResume?.pendingTarget ?? seekTo,
        extras:
            _mpvHdrController?.mediaOptions(extras) ??
            (extras.isEmpty ? null : extras),
      ),
      play: false,
    );
    if (liveRequest?.isCurrent == false) {
      if (startup != null && identical(_liveVideoStartup, startup)) {
        _cancelLiveVideoStartup(restoreAudio: false);
      }
      return;
    }
    liveStartupTrace('mpv.open.reply');
    _startupAudioPending = startupAudio;
    if (startup != null && identical(_liveVideoStartup, startup)) {
      // 音轨已在打开时静音并保持挂载，首帧后只恢复音量与静音状态。
      liveStartupTrace('audio.mute.begin');
      await player.setVolume(0);
      liveStartupTrace('audio.muted');
      final livePlayer = player;
      unawaited(
        startup.waitForFrame(
          firstTextureFrame: _waitForLiveVideoOutputFrame(videoController!),
          presentFrame: () {
            if (!identical(_liveVideoStartup, startup)) {
              return Future<void>.value();
            }
            // 首帧到达后立即撤掉启动遮罩。直播仍在持续供流时，
            // media_kit 的 buffering 状态可能迟于实际画面落地。
            _logLiveStartupFrameSnapshot(livePlayer);
            _stopLiveStartupProbe();
            waitingForLiveVideoFrame.value = false;
            isBuffering.value = false;
            liveStartupTrace('ui.loadingHidden');
            return WidgetsBinding.instance.endOfFrame;
          },
          enableAudio: () => _restoreLiveVideoAudio(livePlayer),
        ),
      );
    }
    if (HdrSwitchTrace.enabled) _recordHdrTrace('mpv.open.reply');
    if ((wasMedia3 || wasMpvHdr) && !autoplay && !onlyPlayAudio.value) {
      if (HdrSwitchTrace.enabled) _recordHdrTrace('texture.paused_redraw');
      await _restorePausedMpvFrame(player, dataSource, seekTo ?? Duration.zero);
    }
    if (Platform.isAndroid) {
      _mpvRuntimeObserver?.dispose();
      _mpvRuntimeObserver = MpvRuntimeObserver.create(
        player,
        monitorAudio: !isLive && !onlyPlayAudio.value,
      );
    }
    videoOutputReady.value = true;
    _notifyPlaybackInsight();
  }

  /// 保留当前视频链，在选中目标音轨前先打开独立的音频 DASH 资源。
  Future<AudioTrackSwitchResult> switchPlaybackAudioTrack(
    HdrTrackSource track, {
    MpvAudioSource? mpvAudio,
    required bool Function() canApply,
  }) async {
    if (!Platform.isAndroid ||
        processing ||
        isLive ||
        onlyPlayAudio.value ||
        dataSource is! NetworkSource) {
      return AudioTrackSwitchResult.unavailable;
    }
    final source = dataSource as NetworkSource;
    if (_hdrMedia3Controller case final hdr?) {
      final result = await hdr.switchAudioTrack(track);
      if (result == AudioTrackSwitchResult.switched) {
        if (!identical(_hdrMedia3Controller, hdr) ||
            !identical(dataSource, source)) {
          return AudioTrackSwitchResult.failed;
        }
        dataSource = source.withAudioTrack(track, mpvAudio: mpvAudio);
        _media3AudioBitrateBitsPerSecond = _validBitrate(track.bitrate);
        final audioBitrate = insight.formatBitrate(track.bitrate);
        if (audioBitrate.isNotEmpty) {
          _playbackTelemetry = _playbackTelemetry.copyWith(
            audioBitrate: audioBitrate,
          );
        }
        _notifyPlaybackInsight();
      }
      return result;
    }
    if (enableAudioNormalization || _videoPlayerController is! NativePlayer) {
      return AudioTrackSwitchResult.unavailable;
    }
    final player = _videoPlayerController!;
    final previousId = player.getProperty('current-tracks/audio/id');
    if (source.audioSource == null ||
        int.tryParse(previousId) == null ||
        player.getProperty('current-tracks/audio/external') != 'yes' ||
        player.getProperty('eof-reached') == 'yes') {
      return AudioTrackSwitchResult.unavailable;
    }

    bool samePlayback() =>
        !processing &&
        identical(_videoPlayerController, player) &&
        identical(dataSource, source) &&
        _playerCount != 0;

    final recovery = _mpvRuntimeObserver?.audioRecovery;
    recovery?.switchingTrack = true;
    recovery?.interrupt();
    MpvAudioStream? next;
    try {
      next = await _prepareAudioStream(mpvAudio);
      if (!samePlayback() || !canApply()) return AudioTrackSwitchResult.failed;
      _pendingAudioStream = next;
      const title = 'PiliExo 配音';
      await player.command([
        'audio-add',
        next?.uri ?? track.urls.first,
        'auto',
        title,
      ]);
      if (!samePlayback()) return AudioTrackSwitchResult.failed;

      // media-kit 的命令错误走事件流，需确认轨道实际已挂入。
      final count = int.tryParse(player.getProperty('track-list/count')) ?? 0;
      String? targetId;
      for (var index = count - 1; index >= 0; index--) {
        final prefix = 'track-list/$index';
        final id = player.getProperty('$prefix/id');
        if (id != previousId &&
            player.getProperty('$prefix/type') == 'audio' &&
            player.getProperty('$prefix/title') == title) {
          targetId = id;
          break;
        }
      }
      if (targetId == null) return AudioTrackSwitchResult.failed;
      if (canApply()) {
        await player.command(['set', 'aid', targetId]);
        final wait = Stopwatch()..start();
        while (samePlayback() && canApply()) {
          if (player.getProperty('current-tracks/audio/id') == targetId &&
              double.tryParse(player.getProperty('audio-pts'))?.isFinite ==
                  true) {
            dataSource = source.withAudioTrack(track, mpvAudio: mpvAudio);
            final old = _audioStream;
            _audioStream = next;
            _pendingAudioStream = null;
            next = null;
            _notifyPlaybackInsight();
            try {
              await player.command(['audio-remove', previousId]);
            } finally {
              old?.close();
            }
            return AudioTrackSwitchResult.switched;
          }
          if (wait.elapsed >= const Duration(seconds: 3)) break;
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
      }
      if (samePlayback()) {
        if (player.getProperty('current-tracks/audio/id') != previousId) {
          await player.command(['set', 'aid', previousId]);
        }
        if (samePlayback()) await player.command(['audio-remove', targetId]);
      }
      return AudioTrackSwitchResult.failed;
    } finally {
      if (identical(_pendingAudioStream, next)) _pendingAudioStream = null;
      next?.close();
      recovery?.switchingTrack = false;
    }
  }

  /// 暂停热切换时，纹理调整尺寸后的新输出需要重新绘制当前位置。
  Future<void> _restorePausedMpvFrame(
    Player player,
    DataSource source,
    Duration target,
  ) async {
    final output = videoController;
    if (output == null) return;
    final ready = Completer<void>();
    void checkSize() {
      if (output.rect.value?.isEmpty == false && !ready.isCompleted) {
        ready.complete();
      }
    }

    output.rect.addListener(checkSize);
    checkSize();
    try {
      await ready.future.timeout(const Duration(seconds: 5));
      if (identical(player, _videoPlayerController) &&
          identical(source, dataSource) &&
          !playWhenReady &&
          !isPlaying) {
        // 只在这一次暂停交接时精确重绘，不启动播放或加入周期性 seek。
        await player.seek(target);
      }
    } on TimeoutException {
      // 网络尚未给出尺寸时保留原有加载流程，不能把等待超时当作解码失败。
    } finally {
      output.rect.removeListener(checkSize);
    }
  }

  Future<void>? refreshPlayer() {
    if (dataSource is FileSource) {
      return null;
    }
    if (_hdrMedia3Controller case final hdr?) {
      return hdr.reload();
    }
    if (_videoPlayerController case final ctr? when (ctr.current.isNotEmpty)) {
      if (_waitForLiveVideoFrame) {
        if (processing) return null;
        return setDataSource(dataSource, isLive: true, isVertical: isVertical);
      }
      final media = ctr.current.last;
      final audio = _audioStream?.uri;
      return ctr.open(
        media.copyWith(
          start: _playbackResume?.pendingTarget ?? ctr.state.position,
          extras: audio == null
              ? null
              : {
                  ...?media.extras,
                  'audio-files-append': MpvAudioRecovery.externalFile(audio),
                },
        ),
        play: true,
      );
    }
    return null;
  }

  /// 直播首帧诊断：独立观察 mpv 事件，并每 200ms 记录缓存与解码状态。
  ///
  /// 只在试机 trace 包中运行，普通构建不会创建观察客户端或计时器。
  void _startLiveStartupProbe(NativePlayer player) {
    if (!liveStartupTraceEnabled || !isLive) return;
    _stopLiveStartupProbe();
    final observer = MpvRuntimeObserver.create(
      player,
      onTraceEvent: (name, data) {
        final fields = data.entries
            .map((entry) => '${entry.key}=${entry.value}')
            .join(' ');
        liveStartupTrace('mpv.$name${fields.isEmpty ? '' : ' $fields'}');
      },
    );
    _liveStartupObserver = observer;
    liveStartupTrace('probe.begin observer=${observer != null}');
    _liveStartupLogTimer = Timer.periodic(
      const Duration(milliseconds: 50),
      (_) {
        if (!identical(player, _videoPlayerController) || player.disposed) {
          _stopLiveStartupProbe();
          return;
        }
        observer?.poll();
      },
    );
    var tick = 0;
    _liveStartupProbeTimer = Timer.periodic(
      const Duration(milliseconds: 200),
      (_) {
        if (!identical(player, _videoPlayerController) || player.disposed) {
          _stopLiveStartupProbe();
          return;
        }
        observer?.poll();
        tick++;
        final props = observer?.traceProperties ?? const <String, Object?>{};
        String value(String key) => props[key]?.toString() ?? '-';
        liveStartupTrace(
          'probe t=${tick * 200}ms '
          'fw=${value('demuxer-cache-state/fw-bytes')} '
          'dur=${value('demuxer-cache-state/cache-duration')} '
          'speed=${value('cache-speed')} '
          'cacheTime=${value('demuxer-cache-time')} '
          'hwdec=${value('hwdec-current')} '
          'codec=${value('video-format')} '
          'w=${value('video-out-params/w')} '
          'h=${value('video-out-params/h')} '
          'vo=${value('vo-configured')} '
          'pause=${value('pause')} '
          'pfc=${value('paused-for-cache')} '
          'idle=${value('core-idle')}',
        );
        if (tick >= 75) _stopLiveStartupProbe();
      },
    );
  }

  void _logLiveStartupFrameSnapshot(NativePlayer player) {
    if (!liveStartupTraceEnabled || !isLive) return;
    final props =
        _liveStartupObserver?.traceProperties ?? const <String, Object?>{};
    String value(String key) => props[key]?.toString() ?? '-';
    String read(String key) {
      try {
        return player.getProperty(key);
      } catch (_) {
        return '-';
      }
    }

    liveStartupTrace(
      'frame.snapshot '
      'fw=${value('demuxer-cache-state/fw-bytes')} '
      'dur=${value('demuxer-cache-state/cache-duration')} '
      'speed=${value('cache-speed')} '
      'cacheTime=${value('demuxer-cache-time')} '
      'hwdec=${read('hwdec-current')} '
      'videoDecoder=${read('current-tracks/video/decoder-desc')} '
      'audioDecoder=${read('current-tracks/audio/decoder-desc')} '
      'codec=${read('video-format')} '
      'w=${read('video-params/w')} '
      'h=${read('video-params/h')} '
      'fps=${read('container-fps')} '
      'vo=${read('vo-configured')} '
      'aid=${read('aid')}',
    );
  }

  void _stopLiveStartupProbe() {
    _liveStartupLogTimer?.cancel();
    _liveStartupLogTimer = null;
    _liveStartupProbeTimer?.cancel();
    _liveStartupProbeTimer = null;
    _liveStartupObserver?.dispose();
    _liveStartupObserver = null;
  }

  Future<void> _waitForLiveVideoOutputFrame(VideoController output) async {
    bool outputReady() {
      final rect = output.rect.value;
      return rect != null &&
          rect.width.isFinite &&
          rect.height.isFinite &&
          rect.width > 1 &&
          rect.height > 1;
    }

    final outputReadyFuture = Completer<void>();
    void checkOutput() {
      if (outputReady() && !outputReadyFuture.isCompleted) {
        outputReadyFuture.complete();
      }
    }

    if (!outputReady()) output.rect.addListener(checkOutput);
    try {
      await Future.wait<void>([
        output.waitUntilFirstFrameRendered,
        if (outputReady()) Future<void>.value() else outputReadyFuture.future,
      ]);
    } finally {
      output.rect.removeListener(checkOutput);
    }
  }

  Future<void> _restoreLiveVideoAudio(Player player) async {
    if (!identical(_liveVideoStartupPlayer, player)) return;
    liveStartupTrace('audio.restore.begin');
    try {
      await _fadeInMpvAudio(player);
      if (!player.disposed) {
        liveStartupTrace('audio.output.unmuted');
      }
    } catch (error) {
      if (kDebugMode) debugPrint('恢复直播音频失败：$error');
    }
    if (!identical(_liveVideoStartupPlayer, player)) return;
    _liveVideoStartupPlayer = null;
    _liveVideoStartup = null;
    waitingForLiveVideoFrame.value = false;
  }

  Future<void> _fadeInMpvAudio(
    Player player, {
    int steps = 8,
    Duration stepDelay = const Duration(milliseconds: 12),
  }) async {
    if (player.disposed) return;
    final target = _effectivePlayerVolume;
    final targetVolume = (target.clamp(0.0, 1.0) * 100).toDouble();
    try {
      await player.setVolume(0);
      if (!identical(player, _videoPlayerController) || player.disposed) {
        return;
      }
      player.setProperty('mute', 'no');
      for (var i = 1; i <= steps; i++) {
        if (!identical(player, _videoPlayerController) || player.disposed) {
          return;
        }
        await player.setVolume(targetVolume * i / steps);
        await Future<void>.delayed(stepDelay);
      }
      if (!identical(player, _videoPlayerController) || player.disposed) {
        return;
      }
      await setVolumeCapped(player, target);
    } catch (error) {
      if (kDebugMode) debugPrint('恢复播放器音频失败：$error');
    }
  }

  void _cancelLiveVideoStartup({bool restoreAudio = true}) {
    _stopLiveStartupProbe();
    final mutedPlayer = _liveVideoStartupPlayer;
    _liveVideoStartupPlayer = null;
    _liveVideoStartup?.cancel();
    _liveVideoStartup = null;
    waitingForLiveVideoFrame.value = false;
    if (restoreAudio && mutedPlayer != null && !mutedPlayer.disposed) {
      liveStartupTrace('audio.restore.cancelledStartup');
      unawaited(_fadeInMpvAudio(mutedPlayer));
    }
  }

  // 开始播放
  Future<void> _initializePlayer(
    PlaybackRequest? liveRequest, {
    required bool autoplay,
  }) async {
    if (_instance == null) return;
    // 设置倍速
    final targetSpeed = isLive ? 1.0 : playbackSpeed;
    if (currentRate != targetSpeed) {
      await setPlaybackSpeed(targetSpeed);
    }
    if (liveRequest?.isCurrent == false) return;
    _initVideoFit();
    // if (_looping) {
    //   await setLooping(_looping);
    // }

    // 跳转播放
    // if (seekTo != Duration.zero) {
    //   await this.seekTo(seekTo);
    // }

    // 自动播放
    if (autoplay) {
      // 直接启动当前后端，不能依赖页面层的全局回调，否则 HDR/SDR
      // 切换期间回调可能仍指向旧页面或尚未重新挂载的播放器。
      if (isLive && liveStartupTraceEnabled) {
        liveStartupTrace('play.begin');
        final watch = Stopwatch()..start();
        await play();
        liveStartupTrace('play.reply ${watch.elapsedMilliseconds}ms');
      } else {
        await play();
      }
    }
  }

  List<StreamSubscription>? _subscriptions;
  final Set<ValueChanged<Duration>> _positionListeners = {};
  final Set<ValueChanged<PlayerStatus>> _statusListeners = {};

  Timer? _wakeLockTimer;

  void _stopWakeLockTimer() {
    _wakeLockTimer?.cancel();
    _wakeLockTimer = null;
  }

  void _stopWakeLock() {
    WakelockPlus.disable();
    _updatePlaybackState(fromVideoPause: true);
  }

  void _updatePlaybackState({
    Duration? position,
    bool force = false,
    bool fromVideoPause = false,
  }) {
    videoPlayerServiceHandler?.onUpdateState(
      playerStatus.value,
      isBuffering.value,
      isLive,
      position: position ?? currentPosition,
      speed: currentRate,
      force: force,
      fromVideoPause: fromVideoPause,
    );
    _updateIOSPip(position);
  }

  void _onPlayingChanged(bool playing) {
    if (!playing) _mutedBackground = null;
    if (playing) {
      _confirmCompletedSeekRecovery(currentPosition);
      _startBandwidthRefresh();
      _stopWakeLockTimer();
      WakelockPlus.enable();
      if (_isAutoEnterPip) {
        if (_isCurrVideoPage) {
          enterPip(autoEnter: true);
        } else {
          _disableAutoEnterPip();
        }
      }
      playerStatus.value = .playing;
      audioSessionHandler?.setActive(true);
      _updatePlaybackState();
    } else {
      _confirmCompletedSeekRecovery(currentPosition);
      if (_completedSeekRecoveryTarget != null) return;
      unawaited(setLongPressStatus(false));
      _stopBandwidthRefresh();
      _disableAutoEnterPip();
      playerStatus.value = .paused;
      _updateIOSPip();
      audioSessionHandler?.setActive(false);
      _wakeLockTimer?.cancel();
      _wakeLockTimer = Timer(
        const Duration(milliseconds: 500),
        _stopWakeLock,
      );
    }

    for (final element in _statusListeners) {
      element(playing ? .playing : .paused);
    }

    final seconds = positionInMilliseconds ~/ 1000;
    if (seconds != 0) {
      makeHeartBeat(seconds, type: .status);
    }
    _notifyPlaybackInsight();
  }

  void _onCompleted() {
    // 后端可能把片尾旧 completed 排在新 seek 或 play 之后发送。
    // 在观察位置越过新目标前，不能再用当前的片尾位置判断事件新旧。
    if (_completedSeekRecoveryTarget != null) return;
    unawaited(setLongPressStatus(false));
    _backgroundFilePosition = null;
    _playWhenReady = false;
    _stopBandwidthRefresh();
    playerStatus.value = .completed;
    for (final element in _statusListeners) {
      element(.completed);
    }
    makeHeartBeat(-1, type: .completed);
    _wakeLockTimer?.cancel();
    _wakeLockTimer = Timer(
      const Duration(milliseconds: 500),
      _stopWakeLock,
    );
    _notifyPlaybackInsight();
  }

  void _onPositionChanged(Duration value) {
    // 跟随后台实际播放，直到前台首个位置。主动定位、播完或换源都会取消保护。
    if (_backgroundFilePosition case final last?) {
      if (_bufferingSeekTarget.value == last) {
        // 定位命令提交后仍可能收到旧的零值，不能重复发起定位。
        if (value.inSeconds == 0) return;
      } else if (last - value >= _positionTolerance &&
          !_routeExitPending &&
          !isCompleted) {
        if (!visible) return;
        // 回调可能落后于 mpv。原生时钟仍正常时只校准显示，不打断声音。
        final native = _nativePosition;
        if (native == null) return;
        if (last - native >= _positionTolerance) {
          unawaited(_seekPlayer(last));
          return;
        }
        value = native;
      }
      _backgroundFilePosition = visible ? null : value;
    }
    unawaited(_updatePlaybackResume());
    if (!_positionEventController.isClosed) {
      _positionEventController.add(value);
    }
    _confirmCompletedSeekRecovery(value);
    final posInSeconds = value.inSeconds;
    if (posInSeconds != position.value) {
      position.value = posInSeconds;
      _updatePlaybackState(position: value);
      makeHeartBeat(posInSeconds);
    }
    if (_bufferingSeekTarget.value case final target?
        when !isBuffering.value &&
            (value - target).abs() < _positionTolerance) {
      _bufferingSeekTarget.value = null;
    }
    for (final element in _positionListeners) {
      element(value);
    }
    _notifyPlaybackInsight();
  }

  void _onBufferingChanged(bool buffering) {
    if (buffering) _mutedBackground = null;
    isBuffering.value = buffering;
    final status = playerStatus.value;
    if (!status.isCompleted) {
      _stopWakeLockTimer();
      _updatePlaybackState();
    }
    _notifyPlaybackInsight();
  }

  void _onBufferChanged(Duration buffer) {
    buffered.value = buffer.inSeconds;
    _notifyPlaybackInsight();
  }

  void _onDurationChanged(Duration value) {
    updateDuration(value);
    _updateIOSPip();
    _notifyPlaybackInsight();
  }

  void _listenToHdr(HdrMedia3Controller controller) {
    _hdrSubscription = controller.events.listen(
      (event) => _onHdrEvent(controller, event),
    );
  }

  void _onHdrEvent(HdrMedia3Controller controller, HdrMedia3Event event) {
    if (!identical(controller, _hdrMedia3Controller)) return;
    switch (event.type) {
      case 'loading':
        final source = dataSource;
        _media3MediaBitrateBitsPerSecond = null;
        _media3VideoBitrateBitsPerSecond = MediaBitrate.preferDeclared(
          _validBitrate(event.value<num>('representationBitrate')),
          _validBitrate(source.videoBitrate),
        );
        _media3AudioBitrateBitsPerSecond = _validBitrate(source.audioBitrate);
        final qualityCode = event.value<num>('qualityCode')?.toInt();
        final representationWidth =
            event.value<num>('representationWidth')?.toInt() ?? 0;
        final representationHeight =
            event.value<num>('representationHeight')?.toInt() ?? 0;
        final resolution = insight.formatResolution(
          representationWidth,
          representationHeight,
        );
        final representationBitrate = insight.formatBitrate(
          event.value<num>('representationBitrate'),
        );
        _playbackTelemetry = _playbackTelemetry.copyWith(
          engine: 'Media3 原生 HDR',
          quality: qualityCode?.toString(),
          representation: event.value<String>('representation'),
          representationId: event.value<String>('representationId'),
          resolution: resolution.isNotEmpty ? resolution : null,
          videoMimeType: event.value<String>('videoMimeType'),
          videoCodecString: event.value<String>('videoCodecs'),
          frameRate: event.value<String>('videoFrameRate'),
          videoBitrate: representationBitrate.isNotEmpty
              ? representationBitrate
              : null,
          audioMimeType: event.value<String>('audioMimeType'),
          audioCodecString: event.value<String>('audioCodecs'),
          audioBitrate: insight.formatBitrate(source.audioBitrate),
          cdnUri: source.videoSource,
          cdnHost: insight.mediaHost(source.videoSource),
          bandwidthEstimate: insight.formatBitrate(_currentMediaBitrate()),
          playerState: '缓冲中',
          lastEvent: '正在加载媒体',
        );
        _onBufferingChanged(true);
        return;
      case 'ready':
        final durationMs = event.value<num>('durationMs')?.toInt() ?? 0;
        if (durationMs > 0) updateDuration(Duration(milliseconds: durationMs));
        width = event.value<num>('width')?.toInt() ?? width;
        height = event.value<num>('height')?.toInt() ?? height;
        final readyWidth = event.value<num>('width')?.toInt() ?? 0;
        final readyHeight = event.value<num>('height')?.toInt() ?? 0;
        final resolution = insight.formatResolution(readyWidth, readyHeight);
        _playbackTelemetry = _playbackTelemetry.copyWith(
          representation: event.value<String>('representation'),
          representationId: event.value<String>('representationId'),
          resolution: resolution.isNotEmpty ? resolution : null,
          playerState: '已就绪',
          lastEvent: '媒体已就绪',
        );
        _onBufferingChanged(false);
        return;
      case 'state':
        final value = event.value<String>('value');
        _playbackTelemetry = _playbackTelemetry.copyWith(
          playerState: value,
          lastEvent: value,
        );
        break;
      case 'buffering':
        final buffering = event.value<bool>('value') ?? false;
        _playbackTelemetry = _playbackTelemetry.copyWith(
          playerState: buffering ? '缓冲中' : '已就绪',
          lastEvent: buffering ? '开始缓冲' : '缓冲完成',
        );
        _onBufferingChanged(buffering);
        return;
      case 'position':
        final positionMs = event.value<num>('positionMs')?.toInt() ?? 0;
        final durationMs = event.value<num>('durationMs')?.toInt() ?? 0;
        if (durationMs > 0 && durationMs != durationInMilliseconds) {
          updateDuration(Duration(milliseconds: durationMs));
        }
        final bufferedMs = event.value<num>('bufferedPositionMs')?.toInt() ?? 0;
        if (durationInMilliseconds > 0) {
          buffered.value = (bufferedMs ~/ 1000).clamp(0, duration.value);
        }
        _media3MediaBitrateBitsPerSecond =
            _validBitrate(event.value<num>('mediaBitrateEstimate')) ??
            _media3MediaBitrateBitsPerSecond;
        final uri = event.value<String>('cdnUri');
        _playbackTelemetry = _playbackTelemetry.copyWith(
          droppedFrames: event.value<num>('droppedFrames')?.toInt(),
          recentDroppedFrames: event.value<num>('recentDroppedFrames')?.toInt(),
          cdnUri: uri,
          cdnHost: uri == null || uri == _playbackTelemetry.cdnUri
              ? null
              : insight.mediaHost(uri),
          playerState: event.value<String>('playerState'),
        );
        _onPositionChanged(Duration(milliseconds: positionMs));
        return;
      case 'playing':
        final playing = event.value<bool>('value') ?? false;
        _playbackTelemetry = _playbackTelemetry.copyWith(
          playerState: playing ? '播放中' : '已暂停',
          lastEvent: playing ? '开始播放' : '已暂停',
        );
        _onPlayingChanged(playing);
        return;
      case 'completed':
        _playbackTelemetry = _playbackTelemetry.copyWith(
          playerState: '已结束',
          lastEvent: '播放完成',
        );
        _onCompleted();
        return;
      case 'inputFormat':
        if (event.value<String>('track') == 'audio') {
          _media3AudioBitrateBitsPerSecond = MediaBitrate.preferDeclared(
            _validBitrate(_media3AudioBitrateBitsPerSecond),
            _validBitrate(event.value<num>('bitrate')),
          );
          final bitrate = insight.formatBitrate(
            MediaBitrate.preferDeclared(
              _validBitrate(dataSource.audioBitrate),
              _validBitrate(event.value<num>('bitrate')),
            ),
          );
          _playbackTelemetry = _playbackTelemetry.copyWith(
            audioCodec: event.value<String>('codec'),
            audioCodecString: event.value<String>('codecs'),
            audioMimeType: event.value<String>('mimeType'),
            audioSampleRate: insight.formatSampleRate(
              event.value<num>('sampleRate'),
            ),
            audioChannelCount: insight.formatChannelCount(
              event.value<num>('channelCount'),
            ),
            audioChannelLayout: _formatChannelLayout(
              event.value<num>('channelMask'),
            ),
            audioBitrate:
                _playbackTelemetry.audioBitrate.isEmpty && bitrate.isNotEmpty
                ? bitrate
                : null,
            lastEvent: '已确认音频格式',
          );
        } else {
          _media3VideoBitrateBitsPerSecond = MediaBitrate.preferDeclared(
            _validBitrate(_media3VideoBitrateBitsPerSecond),
            _validBitrate(event.value<num>('bitrate')),
          );
          final bitrate = insight.formatBitrate(
            MediaBitrate.preferDeclared(
              _validBitrate(dataSource.videoBitrate),
              _validBitrate(event.value<num>('bitrate')),
            ),
          );
          final frameRate = insight.formatFrameRate(
            event.value<num>('frameRate'),
          );
          final videoWidth = event.value<num>('width')?.toInt() ?? 0;
          final videoHeight = event.value<num>('height')?.toInt() ?? 0;
          final resolution = insight.formatResolution(videoWidth, videoHeight);
          _playbackTelemetry = _playbackTelemetry.copyWith(
            videoCodec: event.value<String>('codec'),
            videoCodecString: event.value<String>('codecs'),
            videoMimeType: event.value<String>('mimeType'),
            videoProfile: _formatRawValue(event.value<num>('profile')),
            videoLevel: _formatRawValue(event.value<num>('level')),
            dolbyVisionProfile: event.value<String>('dolbyVisionProfile'),
            dolbyVisionLevel: event.value<String>('dolbyVisionLevel'),
            hdrType: event.value<String>('hdrType'),
            resolution: resolution.isNotEmpty ? resolution : null,
            frameRate: frameRate.isNotEmpty ? frameRate : null,
            videoBitrate:
                _playbackTelemetry.videoBitrate.isEmpty && bitrate.isNotEmpty
                ? bitrate
                : null,
            videoColor: _formatHdrColor(
              event.value<num>('colorSpace'),
              event.value<num>('colorTransfer'),
            ),
            lastEvent: '已确认视频格式',
          );
        }
        break;
      case 'decoder':
        final decoder = event.value<String>('name') ?? '';
        if (event.value<String>('track') == 'audio') {
          _playbackTelemetry = _playbackTelemetry.copyWith(
            audioDecoder: decoder,
            audioDecoderType: event.value<String>('decoderType'),
            lastEvent: '音频解码器已初始化',
          );
        } else {
          _playbackTelemetry = _playbackTelemetry.copyWith(
            videoDecoder: decoder,
            videoDecoderType: event.value<String>('decoderType'),
            lastEvent: '视频解码器已初始化',
          );
        }
        break;
      case 'firstFrame':
        _playbackTelemetry = _playbackTelemetry.copyWith(
          lastEvent: '首帧已渲染',
        );
        break;
      case 'droppedFrames':
        _playbackTelemetry = _playbackTelemetry.copyWith(
          droppedFrames:
              event.value<num>('cumulative')?.toInt() ??
              (_playbackTelemetry.droppedFrames +
                  (event.value<num>('count')?.toInt() ?? 0)),
          recentDroppedFrames: event.value<num>('recent')?.toInt(),
          lastEvent: '记录掉帧',
        );
        break;
      case 'loadStarted':
      case 'loadCompleted':
        final uri = event.value<String>('uri');
        _playbackTelemetry = _playbackTelemetry.copyWith(
          cdnUri: uri,
          cdnHost: uri == null ? null : insight.mediaHost(uri),
          lastEvent: event.type == 'loadStarted' ? '开始加载媒体' : '媒体加载完成',
        );
        break;
      case 'loadError':
        final uri = event.value<String>('uri');
        _playbackTelemetry = _playbackTelemetry.copyWith(
          cdnUri: uri,
          cdnHost: uri == null ? null : insight.mediaHost(uri),
          lastError: event.value<String>('message'),
          lastEvent: '媒体加载失败',
        );
        break;
      case 'bandwidthEstimate':
        // 原生事件是网络下载吞吐，只用于播放器内部诊断，不作为媒体消耗带宽展示。
        break;
      case 'decoderCounters':
        _playbackTelemetry = _playbackTelemetry.copyWith(
          lastEvent: event.value<String>('track') == 'audio'
              ? '音频解码器统计已更新'
              : '视频解码器统计已更新',
        );
        break;
      case 'representationFallback':
        _media3MediaBitrateBitsPerSecond = null;
        _media3VideoBitrateBitsPerSecond = MediaBitrate.preferDeclared(
          _validBitrate(event.value<num>('representationBitrate')),
          _validBitrate(dataSource.videoBitrate),
        );
        final history = _parseFallbackHistory(event.data['fallbackHistory']);
        final representationWidth =
            event.value<num>('representationWidth')?.toInt() ?? 0;
        final representationHeight =
            event.value<num>('representationHeight')?.toInt() ?? 0;
        final qualityCode = event
            .value<num>('representationQualityCode')
            ?.toInt();
        final resolution = insight.formatResolution(
          representationWidth,
          representationHeight,
        );
        final representationBitrate = insight.formatBitrate(
          event.value<num>('representationBitrate'),
        );
        _playbackTelemetry = _playbackTelemetry.copyWith(
          representation: event.value<String>('representation'),
          representationId: event.value<String>('representationId'),
          quality: qualityCode?.toString(),
          resolution: resolution.isNotEmpty ? resolution : null,
          videoBitrate: representationBitrate.isNotEmpty
              ? representationBitrate
              : null,
          fallbackReason: _formatFallbackReason(event),
          fallbackHistory: history.isEmpty ? null : history,
          lastError: '',
          playerState: '缓冲中',
          lastEvent: '已切换 Representation',
        );
        _onBufferingChanged(true);
        return;
      case 'representationFallbackExhausted':
        final history = _parseFallbackHistory(event.data['fallbackHistory']);
        _playbackTelemetry = _playbackTelemetry.copyWith(
          fallbackReason: _formatFallbackReason(event),
          fallbackHistory: history.isEmpty ? null : history,
          playerState: '播放错误',
          lastEvent: 'Representation 已全部失败',
        );
        break;
      case 'videoCodecError':
      case 'audioCodecError':
        _playbackTelemetry = _playbackTelemetry.copyWith(
          lastError: event.value<String>('message'),
          lastEvent: event.type == 'videoCodecError'
              ? '视频 Codec 错误'
              : '音频 Codec 错误',
        );
        break;
      case 'error':
        final history = _parseFallbackHistory(event.data['fallbackHistory']);
        final errorCode = event.value<String>('code');
        final errorMessage = event.value<String>('message') ?? 'Media3 播放失败';
        _playbackTelemetry = _playbackTelemetry.copyWith(
          lastError: HdrFallbackDiagnostic.describe(
            errorMessage,
            code: errorCode,
          ),
          fallbackHistory: history.isEmpty ? null : history,
          playerState: '播放错误',
          lastEvent: '播放错误',
        );
        unawaited(
          _fallbackHdrToMpv(
            errorCode: errorCode,
            errorMessage: errorMessage,
            fallbackHistory: history.isEmpty ? null : history,
          ),
        );
        break;
    }
    _notifyPlaybackInsight();
  }

  Future<void> _fallbackHdrToMpv({
    String? errorCode,
    String? errorMessage,
    List<PlaybackFallbackRecord>? fallbackHistory,
  }) async {
    if (_hdrFallbackInProgress || dataSource is! HdrNetworkSource) return;
    _hdrFallbackInProgress = true;
    final hdrSource = dataSource as HdrNetworkSource;
    final seekTo = currentPosition;
    final autoplay = playWhenReady;
    final speed = playbackSpeed;
    final sourceDuration = currentDuration;
    final width = this.width;
    final height = this.height;
    final failure = HdrFallbackDiagnostic.describe(
      errorMessage,
      code: errorCode,
    );
    final history = <PlaybackFallbackRecord>[
      ...(fallbackHistory ?? _playbackTelemetry.fallbackHistory),
      if (failure.isNotEmpty)
        PlaybackFallbackRecord(
          from: 'Media3 原生 HDR',
          to: 'mpv 兼容',
          reason: errorCode ?? '',
          message: HdrFallbackDiagnostic.describe(errorMessage),
        ),
    ];

    try {
      await _disposeHdrController();
      if (!_hdrFallbackToastShown) {
        _hdrFallbackToastShown = true;
        SmartDialog.showToast('Media3 HDR 播放失败，已切换兼容播放器');
      }
      await setDataSource(
        NetworkSource(
          hdrCompatibility: true,
          videoSource: hdrSource.videoSource,
          audioSource: hdrSource.audioSource,
          mpvAudio: hdrSource.mpvAudio,
          videoBitrate: hdrSource.videoBitrate,
          audioBitrate: hdrSource.audioBitrate,
          videoFrameRate: hdrSource.videoFrameRate,
          videoCodecString: hdrSource.videoCodecString,
          audioCodecString: hdrSource.audioCodecString,
          videoMimeType: hdrSource.videoMimeType,
          audioMimeType: hdrSource.audioMimeType,
        ),
        seekTo: seekTo,
        playbackResume: _playbackResume,
        duration: sourceDuration,
        width: width,
        height: height,
        autoplay: autoplay,
        speed: speed,
        isVertical: _isVertical,
        aid: _aid,
        bvid: _bvid,
        cid: cid,
        epid: _epid,
        seasonId: _seasonId,
        pgcType: _pgcType,
        videoType: _videoType,
        onInit: _onInitCallback,
      );
      if (failure.isNotEmpty) {
        // 兼容路线会重置遥测；回退完成后恢复 Media3 的原始错误，
        // 让洞察面板仍可复制真正的失败码，而不是只剩“已切换”状态。
        _playbackTelemetry = _playbackTelemetry.copyWith(
          lastError: failure,
          fallbackReason: failure,
          fallbackHistory: history,
          lastEvent: '已切换兼容播放器',
        );
        _notifyPlaybackInsight();
      }
    } finally {
      _hdrFallbackInProgress = false;
    }
  }

  /// 播放事件监听
  void _startListeners(NativePlayer player) {
    assert(_subscriptions == null);
    final stream = player.stream;
    _subscriptions = [
      /// playing
      stream.playing.listen(_onPlayingChanged),

      ///completed
      stream.completed.listen((bool completed) {
        if (completed) _onCompleted();
      }),

      /// position
      stream.position.listen(_onPositionChanged),
      stream.duration.listen(_onDurationChanged),
      stream.buffer.listen(_onBufferChanged),
      stream.audioParams.listen((params) {
        if (params.sampleRate != null &&
            identical(player, _videoPlayerController)) {
          onAudioReconfigured(player);
        }
        _notifyPlaybackInsight();
      }),
      stream.videoParams.listen(_notifyPlaybackInsight),
      stream.track.listen(_notifyPlaybackInsight),
      stream.size.listen(_notifyPlaybackInsight),
      stream.buffering.listen(_onBufferingChanged),
      if (kDebugMode)
        stream.log.listen(((PlayerLog log) {
          if (log.level == 'error' || log.level == 'fatal') {
            Utils.reportError(
              '${log.level}: ${log.prefix}: ${log.text}\n${player.state.playlist}',
              null,
            );
          } else {
            debugPrint(log.toString());
          }
        })),
      stream.error.listen((String event) {
        if (liveStartupTraceEnabled && isLive) {
          final kind = event.startsWith('tcp: ffurl_read returned ')
              ? 'ffurl_read'
              : event.startsWith('Failed to open https://')
              ? 'open_https'
              : event.startsWith('Can not open external file https://')
              ? 'open_external'
              : event.startsWith('Could not open codec')
              ? 'codec'
              : 'other';
          liveStartupTrace('mpv.error $kind');
        }
        if (dataSource is FileSource &&
            event.startsWith("Failed to open file")) {
          return;
        }
        if (isLive) {
          if (event.startsWith('tcp: ffurl_read returned ') ||
              event.startsWith("Failed to open https://") ||
              event.startsWith("Can not open external file https://")) {
            final source = dataSource;
            Future.delayed(const Duration(seconds: 3), () {
              if (identical(player, _videoPlayerController) &&
                  identical(source, dataSource)) {
                return refreshPlayer();
              }
            });
          }
          return;
        }
        if (event.startsWith("Failed to open https://") ||
            event.startsWith("Can not open external file https://") ||
            //tcp: ffurl_read returned 0xdfb9b0bb
            //tcp: ffurl_read returned 0xffffff99
            event.startsWith('tcp: ffurl_read returned ')) {
          EasyThrottle.throttle(
            'controllerStream.error.listen',
            const Duration(milliseconds: 10000),
            () {
              final source = dataSource;
              final media = player.current.lastOrNull;
              Future.delayed(const Duration(seconds: 3), () {
                // 分轨恢复可能已原位重开同一地址，旧错误不能再次打断新媒体。
                if (!identical(player, _videoPlayerController) ||
                    !identical(source, dataSource) ||
                    !identical(media, player.current.lastOrNull) ||
                    !_playWhenReady ||
                    _routeExitPending) {
                  return;
                }
                if (isBuffering.value && buffered.value == 0) {
                  SmartDialog.showToast(
                    '视频链接打开失败，重试中',
                    displayTime: const Duration(milliseconds: 500),
                  );
                  refreshPlayer();
                }
              });
            },
          );
        } else if (event.startsWith('Could not open codec')) {
          SmartDialog.showToast('无法加载解码器, $event，可能会切换至软解');
        } else if (!onlyPlayAudio.value) {
          if (event.startsWith("error running") ||
              event.startsWith("Failed to open .") ||
              event.startsWith("Cannot open") ||
              event.startsWith("Can not open")) {
            return;
          }
          if (!kDebugMode) {
            Utils.reportError('$event\n${player.state.playlist}');
          }
          // SmartDialog.showToast('视频加载错误, $event');
        }
      }),
    ];
  }

  /// 移除事件监听
  void _removeListeners() {
    _closeAudioStreams();
    if (HdrSwitchTrace.enabled) _stopHdrTrace();
    _stopBandwidthRefresh();
    _finishCompletedSeekRecovery();
    _mpvRuntimeObserver?.dispose();
    _mpvRuntimeObserver = null;
    _subscriptions?.forEach((e) => e.cancel());
    _subscriptions?.clear();
    _subscriptions = null;
  }

  void _recordHdrTrace(String event, [Map<String, Object?> data = const {}]) {
    HdrSwitchTrace.record(event, {
      'source': _hdrTraceSource,
      'operation': _hdrTraceOperation,
      ...data,
    });
  }

  void _bindHdrTrace(NativePlayer player, DataSource source) {
    _hdrTraceObserver = MpvRuntimeObserver.create(
      player,
      onTraceEvent: _recordHdrTrace,
    );
    final output = videoController;
    _recordHdrTrace('mpv.output', {
      'texture': output != null,
      'observing': _hdrTraceObserver != null,
    });
    if (output != null) {
      final traceSource = _hdrTraceSource;
      unawaited(
        output.waitUntilFirstFrameRendered.then<void>(
          (_) {
            if (identical(output, videoController) &&
                identical(source, dataSource) &&
                traceSource == _hdrTraceSource) {
              _recordHdrTrace('texture.first_frame');
            }
          },
          onError: (Object _, StackTrace _) {
            if (traceSource == _hdrTraceSource) {
              _recordHdrTrace('texture.first_frame_failed');
            }
          },
        ),
      );
    }
    _sampleHdrTrace();
  }

  void _sampleHdrTrace() {
    _hdrTraceTimer?.cancel();
    final observer = _hdrTraceObserver;
    if (observer == null) return;
    _hdrTraceTimer = HdrSwitchTrace.sample(
      observer,
      source: _hdrTraceSource,
      operation: _hdrTraceOperation,
      appState: () {
        final rect = videoController?.rect.value;
        return {
          'positionMs': currentPosition.inMilliseconds,
          'buffering': isBuffering.value,
          'status': playerStatus.value.name,
          'playWhenReady': _playWhenReady,
          'outputReady': videoOutputReady.value,
          'outputHidden': videoOutputHidden.value,
          'textureWidth': rect?.width,
          'textureHeight': rect?.height,
        };
      },
    );
  }

  void _stopHdrTrace() {
    _hdrTraceTimer?.cancel();
    _hdrTraceTimer = null;
    _hdrTraceObserver?.dispose();
    _hdrTraceObserver = null;
  }

  /// 跳转至指定位置；加载期间的手动目标只保留最新一次。
  Future<void> seekTo(Duration position, {bool userInitiated = true}) async {
    if (_playerCount == 0) return;
    if (position < Duration.zero) {
      position = Duration.zero;
    }
    _backgroundFilePosition = null;
    if (userInitiated) {
      if (_processing ||
          _nativePosition == null ||
          _playbackResume?.hasUserTarget == true) {
        (_playbackResume ??= PlaybackResume()).selectByUser(position);
        _heartDuration = position.inSeconds;
        _updatePlaybackState(position: position, force: true);
        return;
      }
      _playbackResume?.cancel();
    } else if (_processing || _playbackResume?.hasUserTarget == true) {
      return;
    }
    await _seekPlayer(position);
  }

  Duration? get _nativePosition {
    if (_hdrMedia3Controller case final hdr?) {
      final position = hdr.position;
      return position < Duration.zero ? null : position;
    }
    final player = _videoPlayerController;
    if (player == null) return null;
    try {
      final seconds = double.tryParse(player.getProperty('time-pos'));
      if (seconds == null || !seconds.isFinite || seconds < 0) return null;
      return Duration(
        microseconds: (seconds * Duration.microsecondsPerSecond).round(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void>? _updatePlaybackResume() {
    final resume = _playbackResume;
    if (_processing ||
        _playerCount == 0 ||
        dataStatus.value != DataStatus.loaded ||
        resume?.pendingTarget == null) {
      return null;
    }
    final position = _nativePosition;
    if (position == null) return null;
    if (resume!.takeUserSeek() case final target?) {
      return _seekPlayer(target);
    }
    final userSelected = resume.hasUserTarget;
    if (resume.confirm(position)) {
      _heartDuration = position.inSeconds;
      if (!userSelected) SmartDialog.showToast('已跳转至上次观看位置');
    }
    return null;
  }

  Future<void> _seekPlayer(Duration position) async {
    final generation = _sourceGeneration;
    _mpvRuntimeObserver?.audioRecovery?.interrupt();
    _rateRecovery.reset();
    if (!isLive) _bufferingSeekTarget.value = position;
    final traceOperation = HdrSwitchTrace.enabled && _hdrTraceObserver != null
        ? HdrSwitchTrace.nextId()
        : null;
    if (traceOperation != null) {
      _hdrTraceObserver?.poll();
      _hdrTraceOperation = traceOperation;
      _recordHdrTrace('seek.request', {
        'targetMs': position.inMilliseconds,
        'positionMs': currentPosition.inMilliseconds,
        'playWhenReady': _playWhenReady,
      });
      _sampleHdrTrace();
    }
    final resumeAfterCompletedSeek =
        PlaybackSeekPolicy.shouldResumeAfterCompletedSeek(
          isLive: isLive,
          wasCompleted: playerStatus.value.isCompleted || isCompleted,
          playWhenReady: _playWhenReady,
          target: position,
          duration: currentDuration,
        );
    if (resumeAfterCompletedSeek) {
      // 片尾冻结后的第一次拖动恢复播放意图，并立即广播给系统播放服务。
      _beginCompletedSeekRecovery(position);
      _playWhenReady = true;
      playerStatus.value = .playing;
      for (final listener in _statusListeners) {
        listener(.playing);
      }
    }
    _heartDuration = position.inSeconds;
    _updatePlaybackState(position: position, force: true);

    if (_hdrMedia3Controller case final hdr?) {
      danmakuController?.clear();
      try {
        _insights.beginDropTransition();
        await hdr.seekTo(position);
        if (resumeAfterCompletedSeek && _canResumeAfterSeek(generation, hdr)) {
          await play(hideControls: false);
        }
      } catch (e) {
        if (_bufferingSeekTarget.value == position) {
          _bufferingSeekTarget.value = null;
        }
        if (kDebugMode) debugPrint('seek failed: $e');
      }
      return;
    }

    _mpvMediaBitrateSampler?.reset();
    danmakuController?.clear();
    try {
      _insights.beginDropTransition();
      final player = _videoPlayerController;
      await player?.seek(position);
      if (traceOperation != null && traceOperation == _hdrTraceOperation) {
        _recordHdrTrace('seek.reply');
      }
      _updateIOSPip(position);
      if (resumeAfterCompletedSeek && _canResumeAfterSeek(generation, player)) {
        await play(hideControls: false);
      }
    } catch (e) {
      if (traceOperation != null && traceOperation == _hdrTraceOperation) {
        _recordHdrTrace('seek.failed');
      }
      if (_bufferingSeekTarget.value == position) {
        _bufferingSeekTarget.value = null;
        _backgroundFilePosition = null;
      }
      if (kDebugMode) debugPrint('seek failed: $e');
    }
  }

  void _beginCompletedSeekRecovery(Duration target) {
    _completedSeekGuardTimer?.cancel();
    _completedSeekRecoveryTarget = target;
    _completedSeekGuardTimer = Timer(
      _completedSeekGuardDuration,
      _finishCompletedSeekRecovery,
    );
  }

  void _confirmCompletedSeekRecovery(Duration observed) {
    final target = _completedSeekRecoveryTarget;
    if (target == null) return;
    if (PlaybackSeekPolicy.hasAdvancedFromCompletedSeek(
      observed: observed,
      target: target,
      duration: currentDuration,
    )) {
      _finishCompletedSeekRecovery();
    }
  }

  void _finishCompletedSeekRecovery() {
    _completedSeekGuardTimer?.cancel();
    _completedSeekGuardTimer = null;
    _completedSeekRecoveryTarget = null;
  }

  /// 速度属性异步提交；松手恢复不等待旧命令回复或seek/open操作锁。
  Future<void> _applyPlaybackRate(
    double speed,
    bool Function() isCurrent,
  ) async {
    if (_hdrMedia3Controller case final hdr?) {
      if (isCurrent()) {
        final applied = hdr.setSpeed(speed);
        _insights.beginDropTransition();
        await applied;
      }
      return;
    }
    final player = _videoPlayerController;
    if (player == null) throw StateError('倍速请求没有可用播放器');
    if (!isCurrent() ||
        !identical(player, _videoPlayerController) ||
        _hdrMedia3Controller != null) {
      return;
    }
    if (Platform.isAndroid &&
        _mpvHdrController == null &&
        !isLive &&
        !onlyPlayAudio.value) {
      _rateRecovery.changeRate(player.state.rate, speed);
    } else {
      _rateRecovery.reset();
    }
    // 这里只设置speed，不执行seek/open；命令向同一mpv句柄按发送顺序入队。
    // setRate在发送前更新状态，回复后不再回写速度，避免旧确认覆盖松手目标。
    final applied = player.setRate(speed, synchronized: false);
    if (Platform.isAndroid && _mpvHdrController == null) {
      unawaited(
        player.command([
          'no-osd',
          'set',
          'framedrop',
          MpvFrameDropPolicy.optionFor(
            nativeHdr: false,
            hdrCompatibility: switch (dataSource) {
              NetworkSource(:final hdrCompatibility) => hdrCompatibility,
              _ => false,
            },
            speed: speed,
          ),
        ]),
      );
    }
    _insights.beginDropTransition(reuseAllowance: longPressStatus.value);
    await applied;
  }

  void _onPlaybackRateConfirmed(double speed) {
    if (_mutedBackground?.rate != speed) _mutedBackground = null;
    if (!isLive) _playbackSpeed.value = speed;
    _updatePlaybackState();
    if (danmakuController != null) {
      try {
        danmakuController?.updateOption(
          danmakuController!.option.copyWith(
            duration: DanmakuOptions.danmakuDuration / speed,
            staticDuration: DanmakuOptions.danmakuStaticDuration / speed,
          ),
        );
      } catch (_) {}
    }
  }

  /// 用户选择的基础倍速不会被长按请求改写。
  Future<void> setPlaybackSpeed(double speed) {
    _stopLongPressPacing();
    _insights.finishLongPressDropRecovery();
    longPressSpeedLocked.value = false;
    longPressStatus.value = false;
    return _rateCoordinator.setBaseRate(
      isMedia3Hdr ? speed.clamp(0.1, 4.0).toDouble() : speed,
    );
  }

  // 还原默认速度
  double playSpeedDefault = Pref.playSpeedDefault;
  Future<void> setDefaultSpeed() => setPlaybackSpeed(playSpeedDefault);

  /// 播放视频
  Future<void> play({
    bool repeat = false,
    bool hideControls = true,
    bool userInitiated = false,
  }) async {
    if (_playerCount == 0) return;
    final startupAudioPlayer = _startupAudioPending
        ? _videoPlayerController
        : null;
    _startupAudioPending = false;
    if (startupAudioPlayer != null && !startupAudioPlayer.disposed) {
      await audioSessionHandler?.setActive(true);
    }
    _playWhenReady = true;
    // 播放时自动隐藏控制条
    if (hideControls) controls = false;
    // repeat为true，将从头播放
    if (repeat) {
      await seekTo(Duration.zero, userInitiated: userInitiated);
    }

    if (!isPlaying) _insights.beginDropTransition(reuseAllowance: repeat);
    if (_hdrMedia3Controller case final hdr?) {
      await hdr.play();
    } else {
      if (HdrSwitchTrace.enabled && _hdrTraceObserver != null) {
        _recordHdrTrace('mpv.play.request');
      }
      await _videoPlayerController?.play();
      if (HdrSwitchTrace.enabled && _hdrTraceObserver != null) {
        _recordHdrTrace('mpv.play.reply');
      }
    }
    _startBandwidthRefresh();

    audioSessionHandler?.setActive(true);

    playerStatus.value = PlayerStatus.playing;
    _updatePlaybackState(force: true);
    // screenManager.setOverlays(false);
  }

  /// 暂停播放
  Future<void> pause({bool notify = true, bool isInterrupt = false}) async {
    await setLongPressStatus(false);
    _finishCompletedSeekRecovery();
    _playWhenReady = false;
    _stopBandwidthRefresh();
    if (isPlaying) _insights.beginDropTransition(reuseAllowance: true);
    if (_hdrMedia3Controller case final hdr?) {
      await hdr.pause();
    } else {
      await _videoPlayerController?.pause();
    }
    playerStatus.value = PlayerStatus.paused;

    // 主动暂停时让出音频焦点
    if (!isInterrupt) {
      audioSessionHandler?.setActive(false);
    }
  }

  bool tripling = false;

  /// 隐藏控制条
  void hideTaskControls() {
    _timer?.cancel();
    _timer = Timer(showControlDuration, () {
      if (!isSeeking.value && !tripling) {
        controls = false;
      }
      _timer = null;
    });
  }

  void onSeekStart(int seekFrom) {
    seekPosition.value = seekFrom;
    isSeeking.value = true;
  }

  void onSeekEnd() {
    if (showSeekPreview) {
      showPreview.value = false;
    }
    hasToasted = false;
    isSeeking.value = false;
    hideTaskControls();
  }

  final RxBool volumeIndicator = false.obs;
  Timer? volumeTimer;
  bool volumeInterceptEventStream = false;

  bool get usesAppVolume => PlatformUtils.isMobile && Pref.enableAppVolume;
  double get maxVolume => PlatformUtils.isDesktop
      ? Pref.maxVolume
      : usesAppVolume && Pref.enableVolumeBoost
      ? 2.0
      : 1.0;
  bool _appVolumeDucked = false;

  double get _effectivePlayerVolume => PlatformUtils.isDesktop
      ? volume.value
      : usesAppVolume
      ? volume.value * (_appVolumeDucked ? 0.5 : 1.0)
      : Pref.playerVolume / 100;

  Future<void> applyPlayerVolume() async {
    if (_hdrMedia3Controller case final hdr?) {
      await hdr.setVolume(usesAppVolume ? _effectivePlayerVolume : 1.0);
    } else {
      await setVolumeCapped(_videoPlayerController, _effectivePlayerVolume);
    }
  }

  Future<void> _refreshVolumeMode() async {
    if (!PlatformUtils.isMobile) return;
    _appVolumeDucked = false;
    if (usesAppVolume) {
      volume.value = Pref.appVolume;
    } else {
      volume.value = await FlutterVolumeController.getVolume() ?? 1.0;
      await FlutterVolumeController.updateShowSystemUI(true);
    }
    await applyPlayerVolume();
  }

  void updateDuckedAppVolume(bool ducked) {
    if (_appVolumeDucked == ducked) return;
    _appVolumeDucked = ducked;
    unawaited(applyPlayerVolume());
  }

  Future<void> setVolume(double volume, {bool showIndicator = true}) async {
    volume = volume.clamp(0.0, maxVolume);
    volumeInterceptEventStream = !usesAppVolume;
    if (this.volume.value != volume) {
      this.volume.value = volume;
      try {
        if (PlatformUtils.isDesktop || usesAppVolume) {
          if (usesAppVolume) {
            unawaited(
              setting.put(SettingBoxKey.appVolume, volume.toPrecision(3)),
            );
          }
          await applyPlayerVolume();
        } else {
          FlutterVolumeController.updateShowSystemUI(false);
          await FlutterVolumeController.setVolume(volume);
        }
      } catch (err) {
        if (kDebugMode) debugPrint(err.toString());
      }
    }
    if (showIndicator) {
      volumeIndicator.value = true;
    }
    volumeTimer?.cancel();
    volumeTimer = Timer(const Duration(milliseconds: 200), () {
      volumeIndicator.value = false;
      volumeInterceptEventStream = false;
      if (PlatformUtils.isDesktop) {
        setting.put(SettingBoxKey.desktopVolume, volume.toPrecision(3));
      }
    });
  }

  /// Toggle Change the videofit accordingly
  void toggleVideoFit(VideoFitType value) {
    _prefFit = videoFit.value = value;
    video.put(VideoBoxKey.cacheVideoFit, value.index);
    if (_hdrMedia3Controller case final hdr?) {
      unawaited(hdr.setResizeMode(value.hdrResizeMode));
    }
  }

  /// 读取fit
  var _prefFit = VideoFitType.values[Pref.cacheVideoFit];
  void _initVideoFit() {
    if (_prefFit == .fill && _isVertical) {
      videoFit.value = .contain;
    } else {
      videoFit.value = _prefFit;
    }
  }

  /// 设置后台播放
  void setBackgroundPlay(bool val) {
    videoPlayerServiceHandler?.enableBackgroundPlay = val;
    if (!tempPlayerConf) {
      setting.put(SettingBoxKey.enableBackgroundPlay, val);
    }
  }

  set controls(bool visible) {
    showControls.value = visible;
    _timer?.cancel();
    if (visible) {
      hideTaskControls();
    }
  }

  Timer? longPressTimer;
  void cancelLongPressTimer() {
    endKeyboardBackward(cancel: true);
    longPressTimer?.cancel();
    longPressTimer = null;
  }

  void _stopLongPressPacing() {
    _paceTimer?.cancel();
    _paceTimer = null;
    _pacing = null;
  }

  void _startLongPressPacing(double target) {
    final player = _videoPlayerController;
    final base = _rateCoordinator.baseRate;
    if (!Platform.isAndroid ||
        player == null ||
        isMedia3Hdr ||
        onlyPlayAudio.value ||
        target <= base ||
        target <= 1.01) {
      return;
    }
    final pacing = _pacing = MpvLongPressPacing(base: base, target: target);
    final clock = Stopwatch()..start();
    _paceTimer = Timer.periodic(const Duration(milliseconds: 200), (_) {
      final rate = _rateCoordinator.temporaryRate;
      if (rate == null ||
          !longPressStatus.value ||
          !identical(player, _videoPlayerController) ||
          player.disposed) {
        _stopLongPressPacing();
        return;
      }
      if (rate <= pacing.base) {
        _paceTimer?.cancel();
        _paceTimer = null;
        return;
      }
      if (!player.state.playing ||
          isBuffering.value ||
          isSeeking.value ||
          _bufferingSeekTarget.value != null ||
          onlyPlayAudio.value) {
        pacing.resetWindow(clock.elapsedMilliseconds);
        return;
      }
      final next = pacing.sample(
        nowMs: clock.elapsedMilliseconds,
        positionMs: player.state.position.inMilliseconds,
        lag: double.tryParse(player.getProperty('avsync')),
        rate: rate,
      );
      if (next != null) unawaited(_rateCoordinator.beginTemporary(next));
    });
  }

  /// 设置长按倍速状态 live模式下禁用
  Future<void> setLongPressStatus(bool val) async {
    // 释放与取消不受锁定、直播和暂停守卫影响，避免临时速度残留。
    if (!val) {
      _stopLongPressPacing();
      longPressSpeedLocked.value = false;
      if (!_rateCoordinator.isTemporary && !longPressStatus.value) return;
      _insights.beginLongPressDropRecovery();
      longPressStatus.value = false;
      await _rateCoordinator.endTemporary();
      return;
    }
    if (isLive || _processing || controlsLock.value || longPressStatus.value) {
      return;
    }
    if (val) {
      if (playerStatus.isPlaying) {
        _insights.finishLongPressDropRecovery();
        final target = longPressTargetSpeed;
        _startLongPressPacing(target);
        final applied = _rateCoordinator.beginTemporary(
          isMedia3Hdr
              ? target.clamp(0.1, 4.0).toDouble()
              : _pacing?.initialRate ?? target,
        );
        longPressStatus.value = true;
        HapticFeedback.lightImpact();
        await applied;
      }
    }
  }

  void lockLongPressSpeed() {
    if (!longPressStatus.value || longPressSpeedLocked.value) return;
    longPressSpeedLocked.value = true;
    HapticFeedback.lightImpact();
  }

  bool get isCompleted =>
      hasPlaybackBackend &&
      ((_hdrMedia3Controller?.isCompleted ??
              videoPlayerController?.state.completed ??
              false) ||
          (durationInMilliseconds > 0 &&
              durationInMilliseconds - positionInMilliseconds <= 50));

  void toggleDanmaku({bool showToast = false}) {
    final newVal = !enableShowDanmakuAdaptive.value;
    enableShowDanmakuAdaptive.value = newVal;
    if (!tempPlayerConf) {
      setting.put(
        isLive
            ? SettingBoxKey.enableShowLiveDanmaku
            : SettingBoxKey.enableShowDanmaku,
        newVal,
      );
    }
    if (showToast) {
      SmartDialog.showToast(newVal ? '已开启弹幕' : '已关闭弹幕');
    }
  }

  // 双击播放、暂停
  Future<void> onDoubleTapCenter() async {
    if (_processing || _routeExitPending || !hasPlaybackBackend) return;
    if (!isLive && isCompleted) {
      final generation = _sourceGeneration;
      final backend = _hdrMedia3Controller ?? _videoPlayerController;
      final wasReady = _playWhenReady;
      await seekTo(Duration.zero);
      // 切集可能复用原播放器。片尾拖动策略已发起恢复时也无须再播放一次。
      if (!_canResumeAfterSeek(generation, backend) ||
          (!wasReady && _playWhenReady)) {
        return;
      }
      await play(hideControls: false);
    } else if (isPlaying) {
      await pause();
    } else {
      await play(hideControls: false);
    }
  }

  final RxBool mountSeekBackwardButton = false.obs;
  final RxBool mountSeekForwardButton = false.obs;

  void onDoubleTapSeekBackward() {
    mountSeekBackwardButton.value = true;
  }

  void onDoubleTapSeekForward() {
    mountSeekForwardButton.value = true;
  }

  void onForward(Duration duration) {
    onForwardBackward(currentPosition + duration);
  }

  void onBackward(Duration duration) {
    onForwardBackward(currentPosition - duration);
  }

  Timer? _keyboardBackwardTimer;
  bool _keyboardBackwardActive = false;

  /// 后退预览从当前播放位置开始，使用独立计时器。
  void beginKeyboardBackward() {
    if (_keyboardBackwardActive || isLive || controlsLock.value) return;
    _keyboardBackwardActive = true;
    seekPosition.value = position.value;
    _keyboardBackwardTimer = Timer.periodic(const Duration(milliseconds: 200), (
      _,
    ) {
      isSeeking.value = true;
      seekPosition.value = max(
        0,
        seekPosition.value - fastForBackwardInSeconds,
      );
    });
  }

  void endKeyboardBackward({bool cancel = false}) {
    if (!_keyboardBackwardActive) return;
    _keyboardBackwardTimer?.cancel();
    _keyboardBackwardTimer = null;
    _keyboardBackwardActive = false;
    final previewing = isSeeking.value;
    isSeeking.value = false;
    if (cancel || (videoPlayerController == null && !isMedia3Hdr)) return;
    if (previewing) {
      onForwardBackward(Duration(seconds: seekPosition.value));
    } else {
      onBackward(fastForBackwardDuration);
    }
  }

  void onForwardBackward(Duration duration) {
    seekTo(duration.clamp(Duration.zero, currentDuration)).whenComplete(play);
  }

  void doubleTapFuc(DoubleTapType type) {
    if (!enableQuickDouble) {
      onDoubleTapCenter();
      return;
    }
    switch (type) {
      case DoubleTapType.left:
        // 双击左边区域 👈
        onDoubleTapSeekBackward();
        break;
      case DoubleTapType.center:
        onDoubleTapCenter();
        break;
      case DoubleTapType.right:
        // 双击右边区域 👈
        onDoubleTapSeekForward();
        break;
    }
  }

  /// 关闭控制栏
  void onLockControl(bool val) {
    if (val) unawaited(setLongPressStatus(false));
    feedBack();
    controlsLock.value = val;
    if (!val && showControls.value) {
      showControls.refresh();
    }
    controls = !val;
  }

  void _setFullScreen(bool val) {
    isFullScreen.value = val;
    updateSubtitleStyle();
  }

  double screenRatio = 0.0;
  bool isManualFS = true;
  late final FullScreenMode mode = Pref.fullScreenMode;
  late final horizontalScreen = Pref.horizontalScreen;
  late final removeSafeArea = Pref.removeSafeArea;

  DeviceOrientation? _targetFullscreenOrientation({
    required bool isVertical,
    DeviceOrientation? orientation,
  }) {
    if (orientation == null && (mode == .none || mode == .gravity)) {
      return null;
    }
    if (orientation == null &&
        (mode == .vertical ||
            (mode == .auto && isVertical) ||
            (mode == .ratio && (isVertical || screenRatio < kScreenRatio)))) {
      return .portraitUp;
    } else {
      // https://github.com/flutter/flutter/issues/73651
      // https://github.com/flutter/flutter/issues/183708
      if (Platform.isAndroid) {
        if ((orientation ?? _orientation) == .landscapeRight) {
          return .landscapeRight;
        } else {
          return .landscapeLeft;
        }
      } else {
        if (orientation == .landscapeLeft) {
          return .landscapeLeft;
        } else {
          return .landscapeRight;
        }
      }
    }
  }

  Future<void>? _requestFullscreenOrientation(DeviceOrientation? orientation) =>
      switch (orientation) {
        .portraitUp => portraitUpMode(),
        .portraitDown => portraitDownMode(),
        .landscapeLeft => landscapeLeftMode(),
        .landscapeRight => landscapeRightMode(),
        null => null,
      };

  Future<void>? changeOrientation({
    required bool isVertical,
    DeviceOrientation? orientation,
  }) => _requestFullscreenOrientation(
    _targetFullscreenOrientation(
      isVertical: isVertical,
      orientation: orientation,
    ),
  );

  // 全屏
  bool _fsProcessing = false;
  Future<void> triggerFullScreen({
    bool status = true,
    bool inAppFullScreen = false,
    DeviceOrientation? orientation,
    bool isManualFS = true,
  }) async {
    if (isDesktopPip) return;
    if (isFullScreen.value == status) return;

    if (_fsProcessing) return;
    _fsProcessing = true;
    this.isManualFS = isManualFS;
    try {
      if (status) {
        if (PlatformUtils.isMobile) {
          final target = _targetFullscreenOrientation(
            isVertical: isVertical,
            orientation: orientation,
          );
          final landscape =
              target == .landscapeLeft || target == .landscapeRight;
          final rotatesViewport =
              Platform.isAndroid &&
              target != null &&
              fullscreenViewportIsLandscape() != landscape;
          if (rotatesViewport) {
            // 视口旋转之前维持原界面，尺寸到位后再切换全屏布局。
            _fullscreenTransitionLandscape.value = landscape;
          }
          hideSystemBar();
          final request = _requestFullscreenOrientation(target);
          await request;
          if (rotatesViewport && request != null) {
            await waitForFullscreenViewport(landscape);
          }
        } else {
          await enterDesktopFullScreen(inAppFullScreen: inAppFullScreen);
        }
      } else {
        if (PlatformUtils.isMobile) {
          if (!removeSafeArea) {
            showSystemBar();
          }
          if (orientation == null && mode == .none) {
            return;
          }
          await resetScreenRotation();
        } else {
          await exitDesktopFullScreen();
        }
      }
    } finally {
      if (isFullScreen.value != status) _setFullScreen(status);
      _fullscreenTransitionLandscape.value = null;
      _fsProcessing = false;
    }
  }

  void addPositionListener(ValueChanged<Duration> listener) {
    if (_playerCount == 0) return;
    _positionListeners.add(listener);
  }

  void removePositionListener(ValueChanged<Duration> listener) =>
      _positionListeners.remove(listener);

  void addStatusLister(ValueChanged<PlayerStatus> listener) {
    if (_playerCount == 0) return;
    _statusListeners.add(listener);
  }

  void removeStatusLister(ValueChanged<PlayerStatus> listener) =>
      _statusListeners.remove(listener);

  // 记录播放记录
  Future<void>? makeHeartBeat(
    int progress, {
    HeartBeatType type = .playing,
    bool isManual = false,
    PlaybackResume? playbackResume,
    dynamic aid,
    dynamic bvid,
    dynamic cid,
    dynamic epid,
    dynamic seasonId,
    dynamic pgcType,
    VideoType? videoType,
  }) {
    final resume = bvid != null || cid != null
        ? playbackResume
        : _playbackResume;
    if (resume?.pendingTarget != null) return null;
    if (isLive ||
        !enableHeart ||
        progress == 0 ||
        (playerStatus.isPaused && !isManual)) {
      return null;
    }

    Future<void> send() {
      return VideoHttp.heartBeat(
        aid: aid ?? _aid,
        bvid: bvid ?? _bvid,
        cid: cid ?? this.cid,
        progress: progress,
        epid: epid ?? _epid,
        seasonId: seasonId ?? _seasonId,
        subType: pgcType ?? _pgcType,
        videoType: videoType ?? _videoType,
      );
    }

    switch (type) {
      case .playing:
        if (progress - _heartDuration >= 5) {
          _heartDuration = progress;
          return send();
        }
      case .status:
        if (progress - _heartDuration >= 2) {
          _heartDuration = progress;
          return send();
        }
      case .completed:
        if (playerStatus.isCompleted &&
            (durationInMilliseconds - positionInMilliseconds) <= 1000) {
          progress = -1;
        }
        return send();
    }
    return null;
  }

  void setPlayRepeat(PlayRepeat type) {
    playRepeat = type;
    if (!tempPlayerConf) video.put(VideoBoxKey.playRepeat, type.index);
  }

  void putSubtitleSettings() {
    setting.putAllNE({
      SettingBoxKey.subtitleFontScale: subtitleFontScale,
      SettingBoxKey.subtitleFontScaleFS: subtitleFontScaleFS,
      SettingBoxKey.subtitlePaddingH: subtitlePaddingH,
      SettingBoxKey.subtitlePaddingB: subtitlePaddingB,
      SettingBoxKey.subtitleBgOpacity: subtitleBgOpacity,
      SettingBoxKey.subtitleStrokeWidth: subtitleStrokeWidth,
      SettingBoxKey.subtitleFontWeight: subtitleFontWeight,
    });
  }

  bool _isCloseAll = false;
  bool get isCloseAll => _isCloseAll;

  Future<void>? resetScreenRotation() {
    if (horizontalScreen) {
      return fullMode();
    } else {
      return portraitUpMode();
    }
  }

  Future<void> onCloseAll() async {
    if (_routeExitPending) return;
    _routeExitPending = true;
    // 一次退回首页会依次露出下层播放页，不能让它们重新挂载或释放同一播放器。
    _isCloseAll = true;
    await hideHdrSurface();
    if (PlatformUtils.isDesktop) exitDesktopFullScreen();
    isFullScreen.value = false;
    Get.until((route) => route.isFirst);
    dispose();
  }

  void dispose() {
    // 每次减1，最后销毁
    resetScreenRotation();
    cancelLongPressTimer();
    if (!_isCloseAll && _playerCount > 1) {
      _playerCount -= 1;
      _heartDuration = 0;
      return;
    }

    _playerCount = 0;
    _cancelLiveVideoStartup(restoreAudio: false);
    _unbindBluetoothLatency();
    longPressSpeedLocked.value = false;
    longPressStatus.value = false;
    _stopLongPressPacing();
    _rateCoordinator.dispose();
    _insights.cancelTimers();
    _stopBandwidthRefresh();
    if (removeSafeArea) {
      showSystemBar();
    }
    clearStatusBarAmbientFrame();
    danmakuController = null;
    _stopOrientationListener();
    _disableAutoEnterPip();
    setPlayCallBack(null);
    dmState.clear();
    if (showSeekPreview) {
      _clearPreview();
    }
    if (Platform.isAndroid) {
      AndroidHelper$ToDart.onUserLeaveHint = null;
    } else if (Platform.isIOS) {
      IOSPipHelper.dispose();
    }
    _timer?.cancel();
    // _position.close();
    // _playerEventSubs?.cancel();
    // _sliderPosition.close();
    // _sliderTempPosition.close();
    // _isSliderMoving.close();
    // _duration.close();
    // _buffered.close();
    // _showControls.close();
    // _controlsLock.close();

    // playerStatus.close();
    // dataStatus.close();

    if (PlatformUtils.isDesktop && isAlwaysOnTop.value) {
      windowManager.setAlwaysOnTop(false);
    }

    _removeListeners();
    _positionListeners.clear();
    _statusListeners.clear();
    unawaited(_positionEventController.close());
    final shouldDisableWakeLock =
        playerStatus.isPlaying || _wakeLockTimer != null;
    _stopWakeLockTimer();
    if (shouldDisableWakeLock) {
      WakelockPlus.disable();
    }
    if (kDebugMode) {
      debugPrint('dispose player');
    }
    videoOutputReady.value = false;
    unawaited(_disposeHdrController());
    final player = _videoPlayerController;
    unawaited(
      _disposeMpvHdrController().whenComplete(() async {
        await player?.dispose();
      }),
    );
    _videoPlayerController = null;
    _videoController.value = null;
    _instance = null;
    videoPlayerServiceHandler?.clear();
  }

  void _bindBluetoothLatency() {
    if (_bluetoothLatencyBound) return;
    _bluetoothLatencyBound = true;
    BluetoothLatencyService.instance.addListener(_applyBluetoothLatency);
  }

  void _unbindBluetoothLatency() {
    if (!_bluetoothLatencyBound) return;
    _bluetoothLatencyBound = false;
    BluetoothLatencyService.instance.removeListener(_applyBluetoothLatency);
  }

  void _applyBluetoothLatency() {
    BluetoothLatencyService.instance.applyToMpv(_videoPlayerController);
  }

  static void updatePlayCount() {
    if (_instance?._playerCount == 1) {
      _instance?.dispose();
    } else {
      _instance?._playerCount -= 1;
    }
  }

  void setContinuePlayInBackground() {
    continuePlayInBackground.toggle();
    if (!tempPlayerConf) {
      setting.put(
        SettingBoxKey.continuePlayInBackground,
        continuePlayInBackground.value,
      );
    }
  }

  late final Map<String, ui.Image?> previewCache = {};
  LoadingState<VideoShotData>? videoShot;
  late final RxBool showPreview = false.obs;
  late final showSeekPreview = Pref.showSeekPreview;
  late final previewIndex = RxnInt();

  void updatePreviewIndex(int seconds) {
    if (videoShot == null) {
      videoShot = LoadingState.loading();
      getVideoShot();
      return;
    }
    if (videoShot case Success(:final response)) {
      showPreview.value = true;
      previewIndex.value = max(
        0,
        (response.index.where((item) => item <= seconds).length - 2),
      );
    }
  }

  void _clearPreview() {
    showPreview.value = false;
    previewIndex.value = null;
    videoShot = null;
    for (final i in previewCache.values) {
      i?.dispose();
    }
    previewCache.clear();
  }

  Future<void> getVideoShot() async {
    videoShot = await VideoHttp.videoshot(bvid: bvid, cid: cid!);
  }

  bool _takingScreenshot = false;
  Future<void> takeScreenshot() async {
    // Media3 和 mpv 的原生 Surface 都无法由 Flutter 纹理截图接口读取。
    if (isMedia3Hdr || mpvHdrActive.value) {
      SmartDialog.showToast('HDR 原生播放暂不支持截图');
      return;
    }
    if (_takingScreenshot) return;
    _takingScreenshot = true;
    ui.Image? image;
    try {
      SmartDialog.showToast('截图中');
      image = await videoPlayerController?.screenshot();
      if (image == null) {
        SmartDialog.showToast('截图失败');
        return;
      }
      final screenshot = image;
      var saved = false;
      SmartDialog.showToast('点击弹窗或按 Enter 保存截图');
      await showDialog<void>(
        context: Get.context!,
        requestFocus: true,
        builder: (context) {
          Future<void> save() async {
            if (saved) return;
            saved = true;
            final bytes = await screenshot.toByteData(format: .png);
            if (bytes != null) {
              final time = DurationUtils.formatDuration(
                positionInMilliseconds / 1000,
              ).replaceAll(':', '-');
              await ImageUtils.saveByteImg(
                bytes: bytes.buffer.asUint8List(),
                fileName: 'screenshot_${cid}_$time',
              );
            } else {
              SmartDialog.showToast('保存失败');
            }
            if (context.mounted) Navigator.of(context).pop();
          }

          return Focus(
            autofocus: true,
            onKeyEvent: (node, event) {
              if (event is KeyDownEvent &&
                  (event.logicalKey == LogicalKeyboardKey.keyS ||
                      event.logicalKey == LogicalKeyboardKey.enter ||
                      event.logicalKey == LogicalKeyboardKey.numpadEnter)) {
                save();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: GestureDetector(
              onTap: save,
              child: ScreenshotLayout(
                color: ColorScheme.of(context).surface,
                child: RawImage(image: screenshot),
              ),
            ),
          );
        },
      );
    } finally {
      image?.dispose();
      _takingScreenshot = false;
    }
  }

  Future<void> onPopInvokedWithResult(bool didPop, Object? result) async {
    if (_isCloseAll) return;
    if (didPop) {
      if (playerStatus.isPlaying) {
        pause();
      }

      setPlayCallBack(null);

      if (Platform.isAndroid && _playerCount <= 1) {
        _disableAutoEnterPip();
        if (!setSystemBrightness) {
          ScreenBrightnessPlatform.instance.resetApplicationScreenBrightness();
        }
      }

      return;
    }

    if (controlsLock.value) {
      onLockControl(false);
      return;
    }
    if (isDesktopPip) {
      exitDesktopPip();
      return;
    }
    if (isFullScreen.value) {
      triggerFullScreen(status: false);
      return;
    }
    if (_routeExitPending) return;
    _routeExitPending = true;
    await hideHdrSurface();
    Get.back();
  }
}
