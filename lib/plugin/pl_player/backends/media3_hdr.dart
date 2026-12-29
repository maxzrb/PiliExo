import 'dart:async';

import 'package:PiliPlus/plugin/pl_player/models/ambient_frame.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:flutter/foundation.dart' show Factory;
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart' show PlatformViewHitTestBehavior;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Media3 原生桥接事件。
class HdrMedia3Event {
  final String sessionId;
  final String type;
  final Map<String, dynamic> data;

  const HdrMedia3Event({
    required this.sessionId,
    required this.type,
    this.data = const {},
  });

  factory HdrMedia3Event.fromDynamic(dynamic value) {
    final map = Map<String, dynamic>.from(value as Map);
    final sessionId = map.remove('sessionId') as String? ?? '';
    final type = map.remove('type') as String? ?? 'unknown';
    return HdrMedia3Event(sessionId: sessionId, type: type, data: map);
  }

  T? value<T>(String key) => data[key] is T ? data[key] as T : null;
}

/// Media3 HDR 后端的 Flutter 适配器。
///
/// Android 视图通过 Hybrid Composition 创建，原生端固定使用 SurfaceView。
/// 这里不暴露 media_kit 的 Player 状态，播放器控制器只消费统一的事件和快照。
class HdrMedia3Controller {
  static const _methodChannel = MethodChannel(
    'com.maxzrb.piliexo/media3_hdr',
  );
  static const _eventChannel = EventChannel(
    'com.maxzrb.piliexo/media3_hdr/events',
  );
  static final Stream<HdrMedia3Event> _nativeEvents = _eventChannel
      .receiveBroadcastStream()
      .map(HdrMedia3Event.fromDynamic);
  static int _nextSession = 0;

  final String sessionId =
      'hdr-${DateTime.now().microsecondsSinceEpoch}-${_nextSession++}';
  final StreamController<HdrMedia3Event> _eventController =
      StreamController<HdrMedia3Event>.broadcast();

  StreamSubscription<HdrMedia3Event>? _nativeSubscription;
  bool _created = false;
  bool _released = false;
  bool _enableVideoDelay = false;
  HdrNetworkSource? _source;
  String? _subtitleVtt;
  String? _subtitleLanguage;
  String? _subtitleLabel;
  bool _isPlaying = false;
  bool _playWhenReady = false;
  bool _isBuffering = true;
  bool _completed = false;
  bool _firstFrame = false;
  int _positionMs = 0;
  int _bufferedMs = 0;
  int _durationMs = 0;
  int _width = 0;
  int _height = 0;
  double _speed = 1.0;
  double _volume = 1.0;
  bool _blockMuted = false;
  String _resizeMode = 'fit';
  bool _keepLastFrame = true;

  bool get isReady => _created && !_released;
  bool get isPlaying => _isPlaying;
  bool get playWhenReady => _playWhenReady;
  bool get isBuffering => _isBuffering;
  bool get isCompleted => _completed;
  bool get firstFrameRendered => _firstFrame;
  Duration get position => Duration(milliseconds: _positionMs);
  Duration get bufferedPosition => Duration(milliseconds: _bufferedMs);
  Duration get duration => Duration(milliseconds: _durationMs);
  int get width => _width;
  int get height => _height;
  double get speed => _speed;
  String get resizeMode => _resizeMode;
  Stream<HdrMedia3Event> get events => _eventController.stream;

  Future<void> initialize({
    bool enableVideoDelay = false,
  }) async {
    if (_created && _enableVideoDelay == enableVideoDelay) {
      return;
    }
    _nativeSubscription ??= _nativeEvents
        .where((event) => event.sessionId == sessionId)
        .listen(_handleEvent);
    if (_created) {
      try {
        await _invoke('releaseSession');
      } catch (_) {
        // 配置切换失败时仍继续创建新会话；旧会话会在 dispose 时再次释放。
      }
      _created = false;
    }
    try {
      await _invoke('createSession', {
        'enableVideoDelay': enableVideoDelay,
      });
      _created = true;
      _enableVideoDelay = enableVideoDelay;
    } catch (_) {
      await _nativeSubscription?.cancel();
      _nativeSubscription = null;
      rethrow;
    }
  }

  Future<void> load(
    HdrNetworkSource source, {
    Duration startPosition = Duration.zero,
    required bool playWhenReady,
    Duration? duration,
    String? subtitleVtt,
    String? subtitleLanguage,
    String? subtitleLabel,
    bool keepLastFrame = true,
  }) async {
    // 已初始化时沿用当前渲染器配置，不能因重复 load 退回默认配置。
    await initialize(enableVideoDelay: _enableVideoDelay);
    _source = source;
    _subtitleVtt = subtitleVtt;
    _subtitleLanguage = subtitleLanguage;
    _subtitleLabel = subtitleLabel;
    _keepLastFrame = keepLastFrame;
    _completed = false;
    _firstFrame = false;
    _playWhenReady = playWhenReady;
    _isPlaying = playWhenReady;
    _speed = 1.0;
    _width = source.video.width ?? 0;
    _height = source.video.height ?? 0;
    await _invoke('load', {
      'qualityCode': source.qualityCode,
      'video': source.video.toJson(),
      'videoRepresentations': [
        for (final representation in source.videoRepresentations)
          representation.toJson(),
      ],
      if (source.audio != null) 'audio': source.audio!.toJson(),
      'headers': source.headers,
      if (duration != null) 'durationMs': duration.inMilliseconds,
      'startPositionMs': startPosition.inMilliseconds,
      'playWhenReady': playWhenReady,
      'resizeMode': _resizeMode,
      'keepLastFrame': keepLastFrame,
      if (subtitleVtt != null) 'subtitleVtt': subtitleVtt,
      if (subtitleLanguage != null) 'subtitleLanguage': subtitleLanguage,
      if (subtitleLabel != null) 'subtitleLabel': subtitleLabel,
    });
  }

  Future<void> play() {
    _playWhenReady = true;
    _isPlaying = true;
    _completed = false;
    return _invoke('play');
  }

  Future<AudioTrackSwitchResult> switchAudioTrack(HdrTrackSource track) async {
    final source = _source;
    if (!_created || source == null) return AudioTrackSwitchResult.unavailable;
    final result = await _methodChannel.invokeMethod<String>(
      'switchAudioTrack',
      {
        'sessionId': sessionId,
        'audio': track.toJson(),
      },
    );
    if (!identical(_source, source)) return AudioTrackSwitchResult.failed;
    switch (result) {
      case 'switched':
        _source = source.withAudioTrack(track);
        return AudioTrackSwitchResult.switched;
      case 'failed':
        return AudioTrackSwitchResult.failed;
      default:
        return AudioTrackSwitchResult.unavailable;
    }
  }

  Future<void> pause() {
    _playWhenReady = false;
    _isPlaying = false;
    return _invoke('pause');
  }

  Future<void> seekTo(Duration position) async {
    _positionMs = position.inMilliseconds.clamp(0, 1 << 62).toInt();
    _completed = false;
    await _invoke('seekTo', {'positionMs': _positionMs});
  }

  Future<void> setSpeed(double speed) async {
    final value = speed.clamp(0.1, 4.0).toDouble();
    _speed = value;
    await _invoke('setSpeed', {'speed': value});
  }

  Future<void> setVolume(double volume) {
    _volume = volume.clamp(0.0, 2.0);
    return _applyVolume();
  }

  Future<void> setBlockMuted(bool muted) {
    _blockMuted = muted;
    return _applyVolume();
  }

  Future<void> _applyVolume() => _invoke('setVolume', {
    'volume': _blockMuted ? 0.0 : _volume,
  });

  Future<void> setResizeMode(String mode) {
    _resizeMode = switch (mode) {
      'fill' || 'cover' || 'fitWidth' || 'fitHeight' => mode,
      _ => 'fit',
    };
    return _invoke('setResizeMode', {'mode': _resizeMode});
  }

  Future<void> hideSurface() async {
    if (!_created) return;
    try {
      await _invoke('hideSurface');
    } catch (_) {
      // 页面销毁时原生通道可能已经关闭，清屏失败不应产生未处理异常。
    }
  }

  Future<void> setBackPreviewHidden(bool hidden) async {
    if (_created) await _invoke('setBackPreviewHidden', {'hidden': hidden});
  }

  /// 读取原生 HDR SurfaceView 的低分辨率当前帧，供系统状态栏环境背景使用。
  ///
  /// 该调用只复制画面用于 UI 氛围渲染，不会改变 HDR 视频的 SurfaceView 输出链路。
  Future<Uint8List?> captureAmbientFrame({
    int width = 96,
    int height = 54,
  }) async {
    if (_released || !_created) return null;
    final value = await _methodChannel.invokeMethod<dynamic>(
      'captureAmbientFrame',
      {
        'sessionId': sessionId,
        'width': width,
        'height': height,
      },
    );
    if (value is Uint8List) return value;
    if (value is List<int>) return Uint8List.fromList(value);
    return null;
  }

  Future<AmbientRgbaFrame?> captureAmbientPixels({
    int width = 96,
    int height = 54,
    bool snapshot = false,
  }) async {
    if (_released || !_created) return null;
    final value = await _methodChannel.invokeMethod<Object?>(
      'captureAmbientFrame',
      {
        'sessionId': sessionId,
        'width': width,
        'height': height,
        'format': 'rgba8888',
        if (snapshot) 'snapshot': true,
      },
    );
    return AmbientRgbaFrame.fromMessage(
      value,
      maxDimension: snapshot ? 512 : 256,
    );
  }

  Future<void> setSubtitle({
    required String vtt,
    String? language,
    String? label,
  }) {
    _subtitleVtt = vtt;
    _subtitleLanguage = language;
    _subtitleLabel = label;
    return _invoke('setSubtitle', {
      'vtt': vtt,
      'language': language,
      'label': label,
    });
  }

  Future<void> clearSubtitle() {
    _subtitleVtt = null;
    _subtitleLanguage = null;
    _subtitleLabel = null;
    return _invoke('clearSubtitle');
  }

  Future<void> setSubtitleStyle({
    required double fontScale,
    required double bottomPadding,
    required double horizontalPadding,
    required double backgroundOpacity,
  }) => _invoke('setSubtitleStyle', {
    'fontScale': fontScale,
    'bottomPadding': bottomPadding,
    'horizontalPadding': horizontalPadding,
    'backgroundOpacity': backgroundOpacity,
  });

  /// 使用当前媒体源从当前位置重载，供 CDN 断流时恢复播放。
  Future<void> reload({bool? playWhenReady}) async {
    final source = _source;
    if (source == null) return;
    final oldSpeed = _speed;
    await load(
      source,
      startPosition: position,
      playWhenReady: playWhenReady ?? _playWhenReady,
      subtitleVtt: _subtitleVtt,
      subtitleLanguage: _subtitleLanguage,
      subtitleLabel: _subtitleLabel,
      keepLastFrame: _keepLastFrame,
    );
    if (oldSpeed != 1.0) await setSpeed(oldSpeed);
  }

  Future<void> _invoke(String method, [Map<String, Object?>? arguments]) async {
    if (_released) return;
    await _methodChannel.invokeMethod<void>(method, {
      'sessionId': sessionId,
      ...?arguments,
    });
  }

  void _handleEvent(HdrMedia3Event event) {
    switch (event.type) {
      case 'position':
        _positionMs = event.value<num>('positionMs')?.toInt() ?? _positionMs;
        _bufferedMs =
            event.value<num>('bufferedPositionMs')?.toInt() ?? _bufferedMs;
        _durationMs = event.value<num>('durationMs')?.toInt() ?? _durationMs;
        break;
      case 'buffered':
        // 兼容旧原生端单独上报的缓冲位置，跳过紧随进度的相同值。
        final buffered = event.value<num>('positionMs')?.toInt();
        if (buffered == null || buffered == _bufferedMs) return;
        _bufferedMs = buffered;
        break;
      case 'ready':
        _isBuffering = false;
        _durationMs = event.value<num>('durationMs')?.toInt() ?? _durationMs;
        _width = event.value<num>('width')?.toInt() ?? _width;
        _height = event.value<num>('height')?.toInt() ?? _height;
        break;
      case 'loading':
        _isBuffering = true;
        _durationMs = event.value<num>('durationMs')?.toInt() ?? _durationMs;
        _width = event.value<num>('representationWidth')?.toInt() ?? _width;
        _height = event.value<num>('representationHeight')?.toInt() ?? _height;
        break;
      case 'state':
        final state = event.value<String>('value');
        _isBuffering = state == '缓冲中';
        break;
      case 'buffering':
        _isBuffering = event.value<bool>('value') ?? _isBuffering;
        break;
      case 'playing':
        _isPlaying = event.value<bool>('value') ?? _isPlaying;
        break;
      case 'completed':
        _completed = true;
        _isPlaying = false;
        _playWhenReady = false;
        break;
      case 'videoSize':
        _width = event.value<num>('width')?.toInt() ?? _width;
        _height = event.value<num>('height')?.toInt() ?? _height;
        break;
      case 'representationFallback':
        _isBuffering = true;
        _positionMs = event.value<num>('positionMs')?.toInt() ?? _positionMs;
        _width = event.value<num>('representationWidth')?.toInt() ?? _width;
        _height = event.value<num>('representationHeight')?.toInt() ?? _height;
        break;
      case 'representationFallbackExhausted':
        _isBuffering = false;
        break;
      case 'firstFrame':
        _firstFrame = true;
        break;
      case 'error':
        _isBuffering = false;
        break;
    }
    if (!_eventController.isClosed) _eventController.add(event);
  }

  /// 创建原生 SurfaceView。该视图不使用 TextureView、Virtual Display 或 Flutter Texture。
  Widget buildView({Key? key}) {
    return PlatformViewLink(
      key: key,
      viewType: 'piliexo/media3_hdr_surface',
      surfaceFactory: (context, controller) {
        return AndroidViewSurface(
          controller: controller as AndroidViewController,
          gestureRecognizers: const <Factory<OneSequenceGestureRecognizer>>{},
          hitTestBehavior: PlatformViewHitTestBehavior.transparent,
        );
      },
      onCreatePlatformView: (params) {
        final controller = PlatformViewsService.initExpensiveAndroidView(
          id: params.id,
          viewType: 'piliexo/media3_hdr_surface',
          layoutDirection: TextDirection.ltr,
          creationParams: <String, Object?>{'sessionId': sessionId},
          creationParamsCodec: const StandardMessageCodec(),
        );
        controller.addOnPlatformViewCreatedListener(
          params.onPlatformViewCreated,
        );
        controller.create();
        return controller;
      },
    );
  }

  Future<void> dispose() async {
    if (_released) return;
    _released = true;
    await _nativeSubscription?.cancel();
    _nativeSubscription = null;
    if (_created) {
      try {
        await _methodChannel.invokeMethod<void>('releaseSession', {
          'sessionId': sessionId,
        });
      } catch (_) {
        // 页面退出时原生引擎可能已经被 Flutter 销毁，释放失败无需阻塞页面退出。
      }
    }
    _created = false;
    await _eventController.close();
  }
}
