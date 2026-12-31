import 'dart:io' show File, Platform;
import 'dart:ui' show PlatformDispatcher;

import 'package:PiliPlus/common/constants.dart';
import 'package:PiliPlus/grpc/bilibili/app/listener/v1.pb.dart' show DetailItem;
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models_new/live/live_room_info_h5/data.dart';
import 'package:PiliPlus/models_new/pgc/pgc_info_model/episode.dart';
import 'package:PiliPlus/models_new/video/video_detail/data.dart';
import 'package:PiliPlus/models_new/video/video_detail/page.dart';
import 'package:PiliPlus/pages/common/common_intro_controller.dart';
import 'package:PiliPlus/pages/live_room/controller.dart';
import 'package:PiliPlus/pages/video/introduction/local/controller.dart';
import 'package:PiliPlus/pages/video/introduction/pgc/controller.dart';
import 'package:PiliPlus/pages/video/introduction/ugc/controller.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_status.dart';
import 'package:PiliPlus/utils/android/bindings.g.dart';
import 'package:PiliPlus/utils/device_utils.dart';
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:audio_service/audio_service.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:jni/jni.dart' show JStringExtension;
import 'package:path/path.dart' as path;

Future<VideoPlayerServiceHandler> initAudioService() {
  return AudioService.init(
    builder: VideoPlayerServiceHandler.new,
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.maxzrb.piliexo.audio',
      androidNotificationChannelName: 'Audio Service ${Constants.appName}',
      androidNotificationOngoing: true,
      androidStopForegroundOnPause: true,
      fastForwardInterval: Duration(seconds: 10),
      rewindInterval: Duration(seconds: 10),
      androidNotificationChannelDescription: 'Media notification channel',
      androidNotificationIcon: 'drawable/ic_notification_icon',
    ),
  );
}

typedef _StatusConfig = (PlayerStatus, bool, bool, double, bool);

const _skipToPrevious = MediaControl(
  androidIcon: 'drawable/ic_player_skip_previous',
  label: 'Previous',
  action: .skipToPrevious,
);

const _skipToNext = MediaControl(
  androidIcon: 'drawable/ic_player_skip_next',
  label: 'Next',
  action: .skipToNext,
);

class VideoPlayerServiceHandler extends BaseAudioHandler with SeekHandler {
  VideoPlayerServiceHandler() {
    // Android 14 的固定远程会话会吞掉音量键，仅在已验证的 vivo Android 16 及以上启用。
    if (Platform.isAndroid && DeviceUtils.sdkInt >= 36) {
      final jStr = AndroidHelper.manufacturer();
      if (jStr != null &&
          jStr.toDartString(releaseOriginal: true).toLowerCase() == 'vivo') {
        androidPlaybackInfo.add(
          RemoteAndroidPlaybackInfo(
            volumeControlType: .fixed,
            maxVolume: 100,
            volume: 50,
          ),
        );
      }
    }
  }

  // 按页面保存最新一集。数字标签可能互为后缀，不能从拼接后的媒体 ID 反推归属。
  final _items = <String, MediaItem>{};
  bool enableBackgroundPlay = Pref.enableBackgroundPlay;

  bool Function()? isPlaying;
  Future<void>? Function()? onPlay;
  Future<void>? Function()? onPause;
  Future<void>? Function(Duration position)? onSeek;
  void Function()? onSkipToNext;
  void Function()? onSkipToPrevious;
  bool Function()? hasEpisodes;

  @override
  Future<void> play() {
    return onPlay?.call() ??
        PlPlayerController.playIfExists() ??
        Future.syncValue(null);
    // player.play();
  }

  @override
  Future<void> pause() {
    return onPause?.call() ?? PlPlayerController.pauseIfExists();
    // player.pause();
  }

  CommonIntroController? _findIntroController() {
    final playOwner = PlPlayerController.playOwner;
    if (playOwner != null && playOwner.type != null) {
      final tag = playOwner.tag;
      try {
        return switch (playOwner.type) {
          const (UgcIntroController) => Get.find<UgcIntroController>(tag: tag),
          const (PgcIntroController) => Get.find<PgcIntroController>(tag: tag),
          const (LocalIntroController) => Get.find<LocalIntroController>(
            tag: tag,
          ),
          _ => throw UnimplementedError(playOwner.type.toString()),
        };
      } catch (_) {
        if (kDebugMode) rethrow;
      }
    }
    return null;
  }

  @override
  Future<void> skipToNext() {
    final func = onSkipToNext ?? _findIntroController()?.nextPlay;
    return func == null ? Future.syncValue(null) : Future.sync(func);
  }

  @override
  Future<void> skipToPrevious() {
    final func = onSkipToPrevious ?? _findIntroController()?.prevPlay;
    return func == null ? Future.syncValue(null) : Future.sync(func);
  }

  @override
  Future<void> seek(Duration position) {
    _lastPositionSeconds = position.inSeconds;
    playbackState.add(playbackState.value.copyWith(updatePosition: position));
    return (onSeek?.call(position) ??
        PlPlayerController.seekToIfExists(position) ??
        Future.syncValue(null));
  }

  @override
  Future<dynamic> customAction(String name, [Map<String, dynamic>? extras]) {
    try {
      switch (name) {
        case 'ACTION_DM':
          final tag = PlPlayerController.playOwner!.tag;
          Get.find<LiveRoomController>(tag: tag).toggleDanmaku();
        case 'ACTION_REFRESH':
          final tag = PlPlayerController.playOwner!.tag;
          Get.find<LiveRoomController>(tag: tag).queryLiveUrl();
        default:
      }
    } catch (_) {}
    return Future.syncValue(null);
  }

  void setMediaItem(MediaItem newMediaItem) {
    if (!enableBackgroundPlay) return;
    // if (kDebugMode) {
    //   debugPrint("此时调用栈为：");
    //   debugPrint(newMediaItem);
    //   debugPrint(newMediaItem.title);
    //   debugPrint(StackTrace.current.toString());
    // }
    if (!mediaItem.isClosed) mediaItem.add(newMediaItem);
  }

  _StatusConfig? _lastConfig;
  int? _lastPositionSeconds;
  (bool, bool)? _lastPipConfig;

  void onUpdateState(
    PlayerStatus status,
    bool isBuffering,
    bool isLive, {
    required Duration position,
    required double speed,
    bool force = false,
    bool fromVideoPause = false,
  }) {
    if (!enableBackgroundPlay || _items.isEmpty) return;
    if (fromVideoPause && onPlay != null) return;

    final canSkip =
        !isLive &&
        (hasEpisodes?.call() ?? _findIntroController()?.hasEpisodes ?? false);
    final config = (status, isBuffering, isLive, speed, canSkip);
    final seconds = position.inSeconds;
    if (!force && _lastConfig == config && _lastPositionSeconds == seconds) {
      return;
    }
    _lastConfig = config;
    _lastPositionSeconds = seconds;

    final AudioProcessingState processingState;
    if (status.isCompleted) {
      processingState = AudioProcessingState.completed;
    } else if (isBuffering) {
      processingState = AudioProcessingState.buffering;
    } else {
      processingState = AudioProcessingState.ready;
    }

    final playing = !status.isCompleted && (status.isPlaying || isBuffering);
    playbackState.add(
      playbackState.value.copyWith(
        processingState: processingState,
        updatePosition: position,
        speed: speed,
        controls: [
          if (canSkip) _skipToPrevious,
          if (isLive) _refresh else _rewind,
          if (playing) _pause else _play,
          if (isLive) _dm else _fastForward,
          if (canSkip) _skipToNext,
        ],
        playing: playing,
        systemActions: const {
          MediaAction.seek,
        },
      ),
    );
    final pipConfig = (isLive, playing);
    if (_lastPipConfig != pipConfig &&
        Platform.isAndroid &&
        (AndroidHelper.isPipMode ||
            PlPlayerController.instance?.isAutoEnterPip == true)) {
      AndroidHelper.updatePipActions(
        PlatformDispatcher.instance.engineId!,
        isLive,
        playing,
      );
    }
    _lastPipConfig = pipConfig;
  }

  // 进程暂停期间系统按倍速推算进度。只校准媒体会话，不让播放器跳过未播内容。
  Duration? syncResumedPosition(Duration actual) {
    final state = playbackState.value;
    if (!enableBackgroundPlay ||
        _items.isEmpty ||
        onPlay != null ||
        !state.playing ||
        state.processingState != AudioProcessingState.ready ||
        state.speed <= 0 ||
        actual < state.updatePosition) {
      return null;
    }
    final lag = (state.position - actual) * (1 / state.speed);
    if (lag < const Duration(seconds: 1)) return null;
    _lastPositionSeconds = actual.inSeconds;
    playbackState.add(state.copyWith(updatePosition: actual));
    return lag;
  }

  void onVideoDetailChange(
    dynamic data,
    int cid,
    String herotag, {
    String? artist,
    String? cover,
  }) {
    if (!enableBackgroundPlay) return;
    // if (kDebugMode) {
    //   debugPrint('当前调用栈为：');
    //   debugPrint(StackTrace.current);
    // }
    if (data == null) return;

    Uri getUri(String? cover) => Uri.parse(ImageUtils.safeThumbnailUrl(cover));

    late final id = '$cid$herotag';
    final MediaItem mediaItem;
    switch (data) {
      case VideoDetailData(:final pages):
        if (pages != null && pages.length > 1) {
          final current = pages.firstWhereOrNull((e) => e.cid == cid);
          mediaItem = MediaItem(
            id: id,
            title: current?.part ?? '',
            artist: data.owner?.name,
            duration: Duration(seconds: current?.duration ?? 0),
            artUri: getUri(data.pic),
          );
        } else {
          mediaItem = MediaItem(
            id: id,
            title: data.title ?? '',
            artist: data.owner?.name,
            duration: Duration(seconds: data.duration ?? 0),
            artUri: getUri(data.pic),
          );
        }
      case EpisodeItem():
        mediaItem = MediaItem(
          id: id,
          title: data.showTitle ?? data.longTitle ?? data.title ?? '',
          artist: artist,
          duration: data.from == 'pugv'
              ? Duration(seconds: data.duration ?? 0)
              : Duration(milliseconds: data.duration ?? 0),
          artUri: getUri(data.cover),
        );
      case RoomInfoH5Data():
        mediaItem = MediaItem(
          id: id,
          title: data.roomInfo?.title ?? '',
          artist: data.anchorInfo?.baseInfo?.uname,
          artUri: getUri(data.roomInfo?.cover),
          isLive: true,
        );
      case Part():
        mediaItem = MediaItem(
          id: id,
          title: data.part ?? '',
          artist: artist,
          duration: Duration(seconds: data.duration ?? 0),
          artUri: getUri(cover),
        );
      case DetailItem(:final arc):
        mediaItem = MediaItem(
          id: id,
          title: arc.title,
          artist: data.owner.name,
          duration: Duration(seconds: arc.duration.toInt()),
          artUri: getUri(arc.cover),
        );
      case BiliDownloadEntryInfo():
        final coverFile = File(
          path.join(data.entryDirPath, PathUtils.coverName),
        );
        final uri = coverFile.existsSync()
            ? coverFile.absolute.uri
            : getUri(data.cover);
        mediaItem = MediaItem(
          id: id,
          title: data.showTitle,
          artist: data.ownerName,
          duration: Duration(milliseconds: data.totalTimeMilli),
          artUri: uri,
        );
      default:
        return;
    }
    _items
      ..remove(herotag)
      ..[herotag] = mediaItem;
    _lastConfig = null;
    setMediaItem(mediaItem);
  }

  void onVideoDetailDispose(String herotag) {
    // 退出时服务开关可能已关闭，仍需撤销此前发布的系统媒体信息。
    final wasActive = _items.keys.lastOrNull == herotag;
    _items.remove(herotag);
    if (_items.isEmpty || !enableBackgroundPlay) {
      clear();
    } else if (wasActive) {
      _lastConfig = null;
      setMediaItem(_items.values.last);
      playbackState.add(
        playbackState.value.copyWith(
          processingState: AudioProcessingState.ready,
          playing: false,
        ),
      );
    }
  }

  void clear() {
    if (_items.isEmpty &&
        mediaItem.value == null &&
        playbackState.value.processingState == AudioProcessingState.idle) {
      return;
    }
    mediaItem.add(null);
    _items.clear();
    _lastConfig = null;
    _lastPositionSeconds = null;
    _lastPipConfig = null;
    playbackState.add(
      PlaybackState(processingState: AudioProcessingState.idle, playing: false),
    );
  }
}

const _refresh = MediaControl(
  androidIcon: 'drawable/ic_player_refresh',
  label: 'Refresh',
  action: .custom,
  customAction: CustomMediaAction(name: 'ACTION_REFRESH'),
);

const _dm = MediaControl(
  androidIcon: 'drawable/ic_state_danmaku',
  label: 'Danmaku',
  action: .custom,
  customAction: CustomMediaAction(name: 'ACTION_DM'),
);

const _play = MediaControl(
  androidIcon: 'drawable/ic_player_play',
  label: 'Play',
  action: .play,
);

const _pause = MediaControl(
  androidIcon: 'drawable/ic_player_pause',
  label: 'Pause',
  action: .pause,
);

const _rewind = MediaControl(
  androidIcon: 'drawable/ic_player_rewind_10s',
  label: 'Rewind',
  action: .rewind,
);

const _fastForward = MediaControl(
  androidIcon: 'drawable/ic_player_fast_forward_10s',
  label: 'Fast Forward',
  action: .fastForward,
);
