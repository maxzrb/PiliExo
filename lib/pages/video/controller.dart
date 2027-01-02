import 'dart:async';
import 'dart:convert' show jsonDecode;
import 'dart:io'
    show Platform, File, FileStat, FileSystemEntityType, FileSystemException;
import 'dart:math' show min;
import 'dart:ui';
import 'dart:ui' as ui show Image;

import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/pair.dart';
import 'package:PiliPlus/common/widgets/progress_bar/segment_progress_bar.dart';
import 'package:PiliPlus/common/widgets/scaffold/mini_scaffold.dart';
import 'package:PiliPlus/grpc/bilibili/app/listener/v1.pbenum.dart'
    show PlaylistSource;
import 'package:PiliPlus/grpc/dm.dart';
import 'package:PiliPlus/http/browser_ua.dart';
import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/http/fav.dart';
import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/user.dart';
import 'package:PiliPlus/http/video.dart';
import 'package:PiliPlus/models/common/account_type.dart';
import 'package:PiliPlus/models/common/sponsor_block/action_type.dart';
import 'package:PiliPlus/models/common/sponsor_block/post_segment_model.dart';
import 'package:PiliPlus/models/common/sponsor_block/segment_model.dart';
import 'package:PiliPlus/models/common/sponsor_block/segment_type.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/common/video/source_type.dart';
import 'package:PiliPlus/models/common/video/video_decode_type.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
import 'package:PiliPlus/models/video/play/url.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models_new/media_list/media_list.dart';
import 'package:PiliPlus/models_new/pgc/pgc_info_model/result.dart';
import 'package:PiliPlus/models_new/video/video_detail/data.dart';
import 'package:PiliPlus/models_new/video/video_detail/episode.dart' as ugc;
import 'package:PiliPlus/models_new/video/video_pbp/data.dart';
import 'package:PiliPlus/models_new/video/video_play_info/data.dart';
import 'package:PiliPlus/models_new/video/video_play_info/subtitle.dart';
import 'package:PiliPlus/models_new/video/video_stein_edgeinfo/data.dart';
import 'package:PiliPlus/pages/audio/view.dart';
import 'package:PiliPlus/pages/common/publish/publish_route.dart';
import 'package:PiliPlus/pages/search/widgets/search_text.dart';
import 'package:PiliPlus/pages/sponsor_block/block_mixin.dart';
import 'package:PiliPlus/pages/video/download_panel/view.dart';
import 'package:PiliPlus/pages/video/introduction/pgc/controller.dart';
import 'package:PiliPlus/pages/video/introduction/ugc/controller.dart';
import 'package:PiliPlus/pages/video/medialist/view.dart';
import 'package:PiliPlus/pages/video/note/view.dart';
import 'package:PiliPlus/pages/video/post_panel/view.dart';
import 'package:PiliPlus/pages/video/send_danmaku/view.dart';
import 'package:PiliPlus/pages/video/widgets/header_control.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_status.dart';
import 'package:PiliPlus/plugin/pl_player/models/heart_beat_type.dart';
import 'package:PiliPlus/plugin/pl_player/models/mpv_hdr_policy.dart';
import 'package:PiliPlus/plugin/pl_player/models/hdr_playback_route.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_status.dart';
import 'package:PiliPlus/plugin/pl_player/models/playback_resume.dart';
import 'package:PiliPlus/plugin/pl_player/utils/hdr_switch_trace.dart';
import 'package:PiliPlus/services/download/download_service.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/audio_track_selector.dart';
import 'package:PiliPlus/utils/connectivity_utils.dart';
import 'package:PiliPlus/utils/danmaku_density_trend.dart';
import 'package:PiliPlus/utils/extension/nested_scroll_ext.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/reply_scheme_helper.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/subtitle_utils.dart';
import 'package:PiliPlus/utils/theme_utils.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:collection/collection.dart';
import 'package:dio/dio.dart' show Options;
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart'
    show ExtendedNestedScrollViewState;
import 'package:flutter/foundation.dart' show kDebugMode, compute;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_volume_controller/flutter_volume_controller.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_kit/media_kit.dart' hide Subtitle;
import 'package:path/path.dart' as path;

typedef SubtitleData = ({bool isData, String id});

class VideoDetailController extends GetxController
    with GetTickerProviderStateMixin, BlockMixin {
  VideoDetailController({PlPlayerController? playerController})
    : plPlayerController =
          playerController ?? PlPlayerController.getInstance() {
    plPlayerController.brightness.value = -1;
  }

  /// 路由传参
  late final Map args;
  late String bvid;
  late int aid;
  late final RxInt cid;
  int? epId;
  int? seasonId;
  int? pgcType;
  late final String heroTag;
  late final RxString cover;

  // 视频类型 默认投稿视频
  late final VideoType videoType;
  @override
  late final isUgc = videoType == VideoType.ugc;
  VideoType? _actualVideoType;
  late final ugcIntroCtr = Get.find<UgcIntroController>(tag: heroTag);
  late final pgcIntroCtr = Get.find<PgcIntroController>(tag: heroTag);

  // 页面来源 稍后再看 收藏夹
  late bool isPlayAll;
  late SourceType sourceType;
  late BiliDownloadEntryInfo entry;
  @override
  late bool isFileSource;
  late bool _mediaDesc = false;
  late final RxList<MediaListItemModel> mediaList = <MediaListItemModel>[].obs;
  late String watchLaterTitle;

  /// tabs相关配置
  late TabController tabCtr;

  // 请求返回的视频信息
  late PlayUrlModel data;
  final RxBool videoState = false.obs;

  /// 播放器配置 画质 音质 解码格式
  final Rxn<VideoQuality> currentVideoQa = Rxn<VideoQuality>();
  StreamSubscription<bool>? _fullscreenQualityListener;
  bool _updatingFullscreenQuality = false;
  bool _videoNetworkIsWifi = true;

  int _defaultQualityForScreen(bool fullScreen) =>
      (!fullScreen ? Pref.defaultVideoQaHalfScreen : null) ??
      (_videoNetworkIsWifi ? Pref.defaultVideoQa : Pref.defaultVideoQaCellular);

  Future<void> _applyFullscreenQuality() async {
    if (_updatingFullscreenQuality || Pref.defaultVideoQaHalfScreen == null) {
      return;
    }
    _updatingFullscreenQuality = true;
    try {
      await _pendingPlayerInit;
      bool fullScreen;
      do {
        if (isClosed ||
            plPlayerController.isCloseAll ||
            isFileSource ||
            isQuerying ||
            videoUrl == null ||
            switchingPlayer.value ||
            switchingAudioLanguage.value ||
            !plPlayerController.ownsVideo(bvid, cid.value)) {
          return;
        }
        final videos = data.dash?.video;
        if (videos == null || videos.isEmpty) return;
        fullScreen = plPlayerController.isFullScreen.value;
        final requestedQuality = _defaultQualityForScreen(fullScreen);
        final (quality, _, _, _) = VideoUtils.findTargetVideo(
          videos,
          requestedQuality,
          data.acceptQuality,
          data.supportFormats,
          preferCodecs,
        );
        plPlayerController.cacheVideoQa = requestedQuality;
        if (currentVideoQa.value?.code != quality) {
          currentVideoQa.value = VideoQuality.fromCode(quality);
          await updatePlayer();
        }
      } while (fullScreen != plPlayerController.isFullScreen.value);
    } finally {
      _updatingFullscreenQuality = false;
    }
  }

  final RxBool switchingPlayer = false.obs;
  final hdrSwitchPreview = Rxn<({Object token, ui.Image? image})>();
  HdrPlaybackRoute? _hdrRouteOverride;
  HdrPlaybackRoute get hdrPlaybackRoute =>
      _hdrRouteOverride ?? Pref.hdrPlaybackRoute;
  HdrPlaybackRoute get actualHdrRoute => plPlayerController.isMedia3Hdr
      ? HdrPlaybackRoute.media3Native
      : plPlayerController.mpvHdrActive.value
      ? HdrPlaybackRoute.mpvNative
      : HdrPlaybackRoute.mpvCompatible;

  bool get canSwitchHdrPlayer =>
      !isClosed &&
      videoState.value &&
      HdrPlaybackPolicy.shouldUseMedia3(
        isAndroid: Platform.isAndroid,
        isLive: false,
        isFile: isFileSource,
        enabled: true,
        qualityCode: currentVideoQa.value?.code ?? 0,
      ) &&
      data.dash?.video?.isNotEmpty == true;

  /// 只改变当前播放页的后端选择，切换时保留进度和播放意图。
  Future<void> switchHdrPlayer(HdrPlaybackRoute route) async {
    if (!canSwitchHdrPlayer || switchingPlayer.value) return;
    if (isQuerying || plPlayerController.processing) {
      SmartDialog.showToast('视频加载中，请稍后切换');
      return;
    }
    if (actualHdrRoute == route) return;
    final showPreview =
        route == .mpvCompatible &&
        actualHdrRoute.isNative &&
        !plPlayerController.onlyPlayAudio.value;
    final previousOverride = _hdrRouteOverride;
    final position = plPlayerController.currentPosition;
    // 片尾拖回后后端可能已续播，实际播放中不能沿用片尾清除的旧意图。
    final autoplay =
        plPlayerController.playWhenReady || plPlayerController.isPlaying;
    if (HdrSwitchTrace.enabled) {
      HdrSwitchTrace.record('route.request', {
        'from': actualHdrRoute.name,
        'to': route.name,
        'quality': currentVideoQa.value?.code,
        'positionMs': position.inMilliseconds,
        'autoplay': autoplay,
      });
    }
    switchingPlayer.value = true;
    _clearHdrSwitchPreview();
    Object? previewToken;
    try {
      if (showPreview) {
        final source = plPlayerController.dataSource;
        final image = await _captureHdrSwitchFrame();
        if (isClosed || !identical(source, plPlayerController.dataSource)) {
          image?.dispose();
          return;
        }
        previewToken = Object();
        hdrSwitchPreview.value = (token: previewToken, image: image);
        if (HdrSwitchTrace.enabled) {
          HdrSwitchTrace.record('preview.show', {'snapshot': image != null});
        }
      }
      _hdrRouteOverride = route;
      await playerInit(autoplay: autoplay, resumePosition: position);
      if (isClosed) return;
      if (plPlayerController.dataStatus.value == DataStatus.error) {
        _hdrRouteOverride = previousOverride;
        SmartDialog.showToast('播放器切换失败，请重载视频后重试');
      } else {
        // 原生 HDR 初始化失败可能自动回退，后续切画质仍沿用实际后端。
        _hdrRouteOverride = actualHdrRoute;
        if (previewToken case final token?) {
          final output = plPlayerController.videoController;
          if (actualHdrRoute == .mpvCompatible && output != null) {
            unawaited(
              output.waitUntilFirstFrameRendered.then<void>(
                (_) => _clearHdrSwitchPreview(token),
                onError: (Object _) => _clearHdrSwitchPreview(token),
              ),
            );
            previewToken = null;
          }
        }
        if (actualHdrRoute == route) {
          SmartDialog.showToast('已切换为 ${route.title}');
        }
      }
    } catch (error) {
      _hdrRouteOverride = previousOverride;
      if (!isClosed) SmartDialog.showToast('播放器切换失败，请重试');
      if (kDebugMode) debugPrint('切换播放器失败：$error');
    } finally {
      if (previewToken != null) _clearHdrSwitchPreview(previewToken);
      switchingPlayer.value = false;
    }
  }

  Future<ui.Image?> _captureHdrSwitchFrame() async {
    try {
      final player = plPlayerController;
      final capture =
          player.hdrMedia3Controller?.captureAmbientPixels(snapshot: true) ??
          player.mpvHdrController?.captureAmbientPixels(snapshot: true);
      final pixels = await capture?.timeout(
        const Duration(milliseconds: 60),
        onTimeout: () => null,
      );
      return await pixels?.toImage();
    } on Exception {
      return null;
    }
  }

  void _clearHdrSwitchPreview([Object? token]) {
    final preview = hdrSwitchPreview.value;
    if (preview == null || (token != null && preview.token != token)) return;
    if (HdrSwitchTrace.enabled) HdrSwitchTrace.record('preview.clear');
    hdrSwitchPreview.value = null;
    preview.image?.dispose();
  }

  AudioQuality? currentAudioQa;
  late VideoDecodeFormatType currentDecodeFormats;

  // 是否开始自动播放 存在多p的情况下，第二p需要为true
  final RxBool _autoPlay = Pref.autoPlayEnable.obs;

  final videoPlayerKey = GlobalKey();
  final childKey = GlobalKey<MiniScaffoldState>();

  final PlPlayerController plPlayerController;
  bool get setSystemBrightness => plPlayerController.setSystemBrightness;
  bool get removeSafeArea => plPlayerController.removeSafeArea;
  double get uiScale => plPlayerController.uiScale;

  late VideoItem firstVideo;
  AudioItem? firstAudio;
  String? videoUrl;
  String? audioUrl;
  Duration? defaultST;
  PlaybackResume _playbackResume = PlaybackResume();
  Future<LoadingState<PlayInfoData>>? _playInfoFuture;
  int? _playInfoMid;
  bool _initialProgressSelected = false;
  int _sourceRevision = 0;
  Duration? playedTime;
  bool _acceptingAudioSync = false;
  Duration? _pendingAudioSyncPosition;
  bool _playbackOwnerInitialized = false;

  void onPlayerPosition(Duration position) {
    // 切 P 时页面已指向下一集，旧媒体仍可能上报片尾位置。换源期间播放器
    // 会先更新 cid 再打开新媒体，这时的回调也不能作为下一集的续播点。
    if (!_ownsPlayback ||
        plPlayerController.processing ||
        !plPlayerController.ownsVideo(bvid, cid.value)) {
      return;
    }
    playedTime = position;
  }

  void syncPositionFromAudio(Duration position) {
    if (!_acceptingAudioSync) return;
    playedTime = position;
    _pendingAudioSyncPosition = position;
    _playbackResume.cancel();
  }

  Duration? consumePendingAudioSyncPosition() {
    _acceptingAudioSync = false;
    final position = _pendingAudioSyncPosition;
    _pendingAudioSyncPosition = null;
    return position;
  }

  void restoreAudioProgress(Duration position) {
    playedTime = position;
    defaultST = position;
    _playbackResume = PlaybackResume(position);
  }

  String playedTimePos(bool hasParams) {
    final pos = playedTime?.inMilliseconds;
    if (pos != null && pos > 0) {
      return '${hasParams ? '&' : '?'}t=${pos / 1000}';
    }
    return '';
  }

  // 亮度
  double? brightness;

  late final headerCtrKey = GlobalKey<TimeBatteryMixin>();

  Box setting = GStorage.setting;

  // 预设的解码格式
  late List<VideoDecodeFormatType> preferCodecs = Pref.preferCodecs;

  bool get showReply => isFileSource
      ? false
      : isUgc
      ? plPlayerController.showVideoReply
      : plPlayerController.showBangumiReply;

  bool get showRelatedVideo =>
      isFileSource ? false : plPlayerController.showRelatedVideo;

  ScrollController? introScrollCtr;
  ScrollController get effectiveIntroScrollCtr =>
      introScrollCtr ??= ScrollController();

  PlayerStatus? playerStatus;

  late final scrollKey = GlobalKey<ExtendedNestedScrollViewState>();
  late final RxBool isVertical;
  late final RxDouble scrollRatio = 0.0.obs;

  ScrollController? _scrollCtr;
  ScrollController get scrollCtr => _scrollCtr ??= ScrollController();

  late bool isExpanding = false;
  late bool isCollapsing = false;

  late double minVideoHeight;
  late double maxVideoHeight;
  late double videoHeight;
  late double animHeight;

  AnimationController? animController;
  AnimationController get animationController =>
      animController ??= (AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 200),
      )..addListener(_animListener));

  void refreshPage() {
    scrollKey.currentState?.refresh();
  }

  void _animListener() {
    if (animationController.isForwardOrCompleted) {
      _calcAnimHeight();
      refreshPage();
    }
  }

  void _calcAnimHeight() {
    if (isExpanding) {
      animHeight = clampDouble(
        videoHeight * animationController.value,
        kToolbarHeight,
        videoHeight,
      );
    } else if (isCollapsing) {
      animHeight = clampDouble(
        maxVideoHeight -
            (maxVideoHeight - minVideoHeight) * animationController.value,
        minVideoHeight,
        maxVideoHeight,
      );
    }
  }

  void animToTop() {
    scrollKey.currentState?.animToTop();
  }

  bool _needAnimOnDimensionChanged(bool isVertical) {
    if (isFullScreen) {
      if (PlatformUtils.isMobile) {
        plPlayerController.changeOrientation(isVertical: isVertical);
      }
      return false;
    }
    return true;
  }

  @pragma('vm:notify-debugger-on-exception')
  void _setVideoHeight() {
    try {
      var width = firstVideo.width;
      var height = firstVideo.height;
      if (width == null || height == null) {
        if (isUgc && !isFileSource) {
          final cid = this.cid.value;
          final part = ugcIntroCtr.videoDetail.value.pages?.firstWhereOrNull(
            (e) => e.cid == cid,
          );
          if (part != null) {
            final dimension = part.dimension!;
            width = dimension.width!;
            height = dimension.height!;
          } else {
            return;
          }
        } else {
          return;
        }
      }
      final isVertical = height > width;
      if (_scrollCtr?.hasClients != true) {
        videoHeight = isVertical ? maxVideoHeight : minVideoHeight;
        if (this.isVertical.value != isVertical) {
          this.isVertical.value = isVertical;
          _needAnimOnDimensionChanged(isVertical);
        }
        return;
      }
      if (this.isVertical.value != isVertical) {
        this.isVertical.value = isVertical;
        double videoHeight = isVertical ? maxVideoHeight : minVideoHeight;
        if (this.videoHeight != videoHeight) {
          if (videoHeight > this.videoHeight) {
            // current minVideoHeight
            if (_needAnimOnDimensionChanged(isVertical)) {
              isExpanding = true;
              animationController.forward(
                from: (minVideoHeight - scrollCtr.offset) / maxVideoHeight,
              );
            }
            this.videoHeight = maxVideoHeight;
          } else {
            // current maxVideoHeight
            final currentHeight = (maxVideoHeight - scrollCtr.offset)
                .toPrecision(2);
            double minVideoHeightPrecise = minVideoHeight.toPrecision(2);
            if (currentHeight == minVideoHeightPrecise) {
              this.videoHeight = minVideoHeight;
              if (_needAnimOnDimensionChanged(isVertical)) {
                isExpanding = true;
                animationController.forward(from: 1);
              }
            } else if (currentHeight < minVideoHeightPrecise) {
              // expand
              if (_needAnimOnDimensionChanged(isVertical)) {
                isExpanding = true;
                animationController.forward(
                  from: currentHeight / minVideoHeight,
                );
              }
              this.videoHeight = minVideoHeight;
            } else {
              // collapse
              if (_needAnimOnDimensionChanged(isVertical)) {
                isCollapsing = true;
                animationController.forward(
                  from: scrollCtr.offset / (maxVideoHeight - minVideoHeight),
                );
              }
              this.videoHeight = minVideoHeight;
            }
          }
        }
      } else {
        if (scrollCtr.offset != 0) {
          isExpanding = true;
          animationController.forward(from: 1 - scrollCtr.offset / videoHeight);
        }
      }
    } catch (_) {}
  }

  final isLoginVideo = Accounts.get(AccountType.video).isLogin;

  late final watchProgress = GStorage.watchProgress;
  void cacheLocalProgress() {
    // 起播尚未到达续播点时，初始位置不能覆盖离线记录。
    if (_playbackResume.pendingTarget != null) return;
    if (plPlayerController.playerStatus.isCompleted) {
      watchProgress.put(cid.value.toString(), entry.totalTimeMilli);
    } else if (playedTime case final playedTime?) {
      watchProgress.put(cid.value.toString(), playedTime.inMilliseconds);
    }
  }

  void _initLocalSkipIfNeeded() {
    if (plPlayerController.enableBlock) {
      resetBlock();
      if (entry.segments case final list? when list.isNotEmpty) {
        handleSBData(list);
      }
    }
  }

  void initFileSource(BiliDownloadEntryInfo entry) {
    this.entry = entry;
    // block
    _initLocalSkipIfNeeded();
    // viewPoint
    if (plPlayerController.showViewPoints) {
      final viewPoints = entry.viewPoints;
      if (viewPoints != null && viewPoints.isNotEmpty) {
        try {
          final duration = (entry.totalTimeMilli / 1000);
          viewPointList.value = viewPoints
              .map((e) => e.toSegment(duration))
              .toList();
        } catch (_) {
          if (kDebugMode) rethrow;
        }
      }
    }
    // 离线字幕可能还没下载完，待后端就绪再筛选文件、应用偏好。
    subtitles.assignAll(entry.subtitles ?? const <Subtitle>[]);
    vttSubtitlesIndex.value = -1;
    // volume
    volume = entry.volume;
    firstVideo = VideoItem(
      quality: VideoQuality.fromCode(entry.preferedVideoQuality),
      width: entry.ep?.width ?? entry.pageData?.width ?? 1,
      height: entry.ep?.height ?? entry.pageData?.height ?? 1,
    );
    if (watchProgress.get(cid.value.toString()) case final int progress?) {
      if (progress <= 0 || progress >= entry.totalTimeMilli - 400) {
        defaultST = null;
      } else {
        defaultST = Duration(milliseconds: progress);
      }
    } else {
      defaultST = null;
    }
    _playbackResume = PlaybackResume(defaultST);
    data = PlayUrlModel(timeLength: entry.totalTimeMilli);
    _setVideoHeight();
  }

  @override
  void onInit() {
    super.onInit();
    if (PlatformUtils.isMobile) {
      _fullscreenQualityListener = plPlayerController.isFullScreen.listen(
        (_) => unawaited(_applyFullscreenQuality()),
      );
    }
    args = Get.arguments;
    videoType = args['videoType'];
    if (videoType == VideoType.pgc) {
      if (!isLoginVideo) {
        _actualVideoType = VideoType.ugc;
      }
    }

    bvid = args['bvid'];
    aid = args['aid'];
    cid = RxInt(args['cid']);
    epId = args['epId'];
    seasonId = args['seasonId'];
    pgcType = args['pgcType'];
    heroTag = args['heroTag'];
    _playbackOwnerInitialized = true;
    cover = RxString(args['cover'] ?? '');
    isVertical = RxBool(args['isVertical'] ?? false);

    sourceType = args['sourceType'] ?? SourceType.normal;
    isFileSource = sourceType == SourceType.file;
    isPlayAll = sourceType != SourceType.normal && !isFileSource;
    if (isFileSource) {
      initFileSource(args['entry']);
    } else if (isPlayAll) {
      watchLaterTitle = args['favTitle'];
      _mediaDesc = args['desc'];
      getMediaList();
    }

    tabCtr = TabController(
      length: 2,
      vsync: this,
      initialIndex: Pref.defaultShowComment || args.containsKey(rootRpIdKey)
          ? 1
          : 0,
    );
  }

  Future<void> getMediaList({
    bool isReverse = false,
    bool isLoadPrevious = false,
  }) async {
    final count = args['count'];
    if (!isReverse && count != null && mediaList.length >= count) {
      return;
    }
    final res = await UserHttp.getMediaList(
      type: args['mediaType'] ?? sourceType.mediaType,
      bizId: args['mediaId'] ?? -1,
      ps: 20,
      direction: isLoadPrevious ? true : false,
      oid: isReverse
          ? null
          : mediaList.isEmpty
          ? args['isContinuePlaying'] == true
                ? args['oid']
                : null
          : isLoadPrevious
          ? mediaList.first.aid
          : mediaList.last.aid,
      otype: isReverse
          ? null
          : mediaList.isEmpty
          ? null
          : isLoadPrevious
          ? mediaList.first.type
          : mediaList.last.type,
      desc: _mediaDesc,
      sortField: args['sortField'] ?? 1,
      withCurrent: mediaList.isEmpty && args['isContinuePlaying'] == true
          ? true
          : false,
    );
    if (res case Success(:final response)) {
      if (response.mediaList.isNotEmpty) {
        if (isReverse) {
          mediaList.value = response.mediaList;
          for (final item in mediaList) {
            if (item.cid != null) {
              try {
                ugcIntroCtr.onChangeEpisode(item);
              } catch (_) {}
              break;
            }
          }
        } else if (isLoadPrevious) {
          mediaList.insertAll(0, response.mediaList);
        } else {
          mediaList.addAll(response.mediaList);
        }
      }
    } else {
      res.toast();
    }
  }

  void showMediaListPanel(BuildContext context) {
    if (mediaList.isNotEmpty) {
      Widget panel() => MediaListPanel(
        mediaList: mediaList,
        onChangeEpisode: (episode) {
          try {
            ugcIntroCtr.onChangeEpisode(episode);
          } catch (_) {}
        },
        panelTitle: watchLaterTitle,
        bvid: bvid,
        count: args['count'],
        loadMoreMedia: getMediaList,
        desc: _mediaDesc,
        onReverse: () {
          _mediaDesc = !_mediaDesc;
          getMediaList(isReverse: true);
        },
        loadPrevious: args['isContinuePlaying'] == true
            ? () => getMediaList(isLoadPrevious: true)
            : null,
        onDelete:
            sourceType == SourceType.watchLater ||
                (sourceType == SourceType.fav && args['isOwner'] == true)
            ? (item, index) async {
                if (sourceType == SourceType.watchLater) {
                  final res = await UserHttp.toViewDel(aids: item.aid!);
                  if (res.isSuccess) {
                    mediaList.removeAt(index);
                  }
                } else {
                  final res = await FavHttp.favVideo(
                    resources: '${item.aid}:${item.type}',
                    delIds: '${args['mediaId']}',
                  );
                  if (res.isSuccess) {
                    mediaList.removeAt(index);
                    SmartDialog.showToast('取消收藏');
                  } else {
                    res.toast();
                  }
                }
              }
            : null,
      );
      if (plPlayerController.isFullScreen.value || showVideoSheet) {
        PageUtils.showVideoBottomSheet(
          context,
          child: plPlayerController.darkVideoPage
              ? Theme(data: ThemeUtils.darkTheme, child: panel())
              : panel(),
        );
      } else {
        childKey.currentState?.showBottomSheet(
          constraints: const BoxConstraints(),
          (context) => panel(),
        );
      }
    } else {
      getMediaList();
    }
  }

  bool isPortrait = true;

  bool get horizontalScreen => plPlayerController.horizontalScreen;

  bool get showVideoSheet =>
      (!horizontalScreen && !isPortrait) || plPlayerController.isDesktopPip;

  @override
  late final RxString videoLabel = ''.obs;
  @override
  int? get timeLength => data.timeLength;
  @override
  BlockConfigMixin get blockConfig => plPlayerController;
  @override
  Player? get player => plPlayerController.videoPlayerController;
  @override
  bool get isFullScreen => plPlayerController.isFullScreen.value;
  @override
  bool get autoPlay => _autoPlay.value;
  set autoPlay(bool value) => _autoPlay.value = value;
  @override
  bool get preInitPlayer => plPlayerController.preInitPlayer;
  @override
  int get currPosInMilliseconds =>
      defaultST?.inMilliseconds ?? plPlayerController.positionInMilliseconds;
  @override
  Stream<Duration>? get positionStream => plPlayerController.isMedia3Hdr
      ? plPlayerController.positionStream
      : plPlayerController.videoPlayerController?.stream.position;
  @override
  Stream<bool>? get playingStream => plPlayerController.isMedia3Hdr
      ? plPlayerController.playerStatus.map(
          (status) => status?.isPlaying ?? false,
        )
      : plPlayerController.videoPlayerController?.stream.playing;
  @override
  bool get isPlaying => plPlayerController.isPlaying;
  @override
  Future<void> seekTo(Duration duration, {bool userInitiated = true}) =>
      plPlayerController.seekTo(duration, userInitiated: userInitiated);

  @override
  bool get offersManualBlockActions => true;
  @override
  bool get blockPlaybackReady =>
      videoState.value && !plPlayerController.processing;

  @override
  VoidCallback? muteBlockOutput() {
    if (plPlayerController.hdrMedia3Controller case final output?) {
      unawaited(output.setBlockMuted(true));
      return () => unawaited(output.setBlockMuted(false));
    }
    return super.muteBlockOutput();
  }

  @override
  Widget buildItem(Object item, Animation<double> animation) {
    final theme = ThemeUtils.theme;
    return Align(
      alignment: Alignment.centerLeft,
      child: SlideTransition(
        position: animation.drive(
          Tween<Offset>(
            begin: const Offset(-1.0, 0.0),
            end: Offset.zero,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: GestureDetector(
            onHorizontalDragUpdate: (DragUpdateDetails details) {
              if (details.delta.dx < 0) {
                onRemoveItem(listData.indexOf(item), item);
              }
            },
            child: SearchText(
              bgColor: theme.colorScheme.secondaryContainer.withValues(
                alpha: 0.8,
              ),
              textColor: theme.colorScheme.onSecondaryContainer,
              padding: const .symmetric(horizontal: 8, vertical: 4),
              fontSize: 14,
              text: item is SegmentModel
                  ? '${item.action.title}: ${item.segmentType.shortTitle}'
                  : '上次看到第${(item as int) + 1}P，点击跳转',
              onTap: (_) {
                if (item is int) {
                  try {
                    final part = ugcIntroCtr.videoDetail.value.pages![item];
                    ugcIntroCtr.onChangeEpisode(part);
                    SmartDialog.showToast('已跳至第${item + 1}P');
                  } catch (e) {
                    if (kDebugMode) debugPrint('$e');
                    SmartDialog.showToast('跳转失败');
                  }
                  onRemoveItem(listData.indexOf(item), item);
                } else if (item is SegmentModel) {
                  onBlockPrompt(item);
                  onRemoveItem(listData.indexOf(item), item);
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  ({int mode, int fontSize, Color color})? dmConfig;
  String? savedDanmaku;

  /// 发送弹幕
  Future<void> showShootDanmakuSheet() async {
    if (plPlayerController.dmState.contains(cid.value)) {
      SmartDialog.showToast('UP主已关闭弹幕');
      return;
    }
    final isPlaying =
        _autoPlay.value && plPlayerController.playerStatus.isPlaying;
    if (isPlaying) {
      await plPlayerController.pause();
    }
    await Get.key.currentState!.push(
      PublishRoute(
        pageBuilder: (buildContext, animation, secondaryAnimation) {
          final child = SendDanmakuPanel(
            cid: cid.value,
            bvid: bvid,
            progress: plPlayerController.positionInMilliseconds,
            initialValue: savedDanmaku,
            onSave: (danmaku) => savedDanmaku = danmaku,
            onSuccess: (danmakuModel) {
              savedDanmaku = null;
              plPlayerController.danmakuController?.addDanmaku(danmakuModel);
            },
            dmConfig: dmConfig,
            onSaveDmConfig: (dmConfig) => this.dmConfig = dmConfig,
          );
          if (plPlayerController.darkVideoPage) {
            return Theme(data: ThemeUtils.darkTheme, child: child);
          }
          return child;
        },
      ),
    );
    if (isPlaying) {
      plPlayerController.play();
    }
  }

  VideoItem findVideoByQa(int qa, {bool setCodecs = false}) {
    /// 根据currentVideoQa和currentDecodeFormats 重新设置videoUrl
    final videoList = data.dash!.video!.where((i) => i.id == qa).toList();

    final currentCodes = currentDecodeFormats.codes;
    VideoItem? bestVideo;
    int bestIndex = preferCodecs.length;
    for (final video in videoList) {
      final codecs = video.codecs!;
      if (currentCodes.any(codecs.startsWith)) {
        return video;
      }
      for (int i = 0; i < bestIndex; i++) {
        if (preferCodecs[i].codes.any(codecs.startsWith)) {
          bestIndex = i;
          bestVideo = video;
          break;
        }
      }
    }

    if (setCodecs) {
      if (bestIndex < preferCodecs.length) {
        currentDecodeFormats = preferCodecs[bestIndex];
      } else {
        currentDecodeFormats = VideoDecodeFormatType.fromString(
          videoList.first.codecs!,
        );
      }
    }

    return bestVideo ?? videoList.first;
  }

  /// 为 Media3 准备应用层 Representation fallback 候选。
  ///
  /// 当前清晰度的同分辨率 codec 始终排在前面，全部失败后才按分辨率从高
  /// 到低尝试候选。这里不查询设备解码能力，避免在真正播放前过滤 DVH1 等轨道。
  List<HdrVideoRepresentation> _buildHdrRepresentations() {
    final videos = data.dash?.video ?? const <VideoItem>[];
    if (videos.isEmpty) return const <HdrVideoRepresentation>[];

    final currentIndex = videos.indexOf(firstVideo);
    if (currentIndex < 0) return const <HdrVideoRepresentation>[];
    final current = videos[currentIndex];
    final currentWidth = current.width ?? 0;
    final currentHeight = current.height ?? 0;
    final currentArea = currentWidth * currentHeight;

    bool isSameResolution(VideoItem item) {
      if (currentWidth > 0 && currentHeight > 0) {
        return item.width == currentWidth && item.height == currentHeight;
      }
      return item.quality.code == current.quality.code;
    }

    bool isLowerResolution(VideoItem item) {
      final area = (item.width ?? 0) * (item.height ?? 0);
      if (currentArea > 0 && area > 0) return area < currentArea;
      // 画质模型兼容未知服务端编码；未知顺序不能当作可降低分辨率的依据。
      final itemOrder = VideoQuality.values.indexOf(item.quality);
      final currentOrder = VideoQuality.values.indexOf(current.quality);
      return itemOrder >= 0 && currentOrder >= 0 && itemOrder > currentOrder;
    }

    final indices = <int>[currentIndex];
    for (var index = 0; index < videos.length; index++) {
      if (index != currentIndex && isSameResolution(videos[index])) {
        indices.add(index);
      }
    }
    final lowerIndices =
        [
          for (var index = 0; index < videos.length; index++)
            if (index != currentIndex &&
                !indices.contains(index) &&
                isLowerResolution(videos[index]))
              index,
        ]..sort((a, b) {
          final aArea = (videos[a].width ?? 0) * (videos[a].height ?? 0);
          final bArea = (videos[b].width ?? 0) * (videos[b].height ?? 0);
          return bArea.compareTo(aArea);
        });
    indices.addAll(lowerIndices);

    return [
      for (final index in indices)
        if (videos[index].playUrls.isNotEmpty)
          HdrVideoRepresentation(
            id: 'video-$index',
            qualityCode: videos[index].quality.code,
            track: HdrTrackSource(
              urls: VideoUtils.getCdnUrls(videos[index].playUrls),
              mimeType: videos[index].mimeType,
              codecs: videos[index].codecs,
              width: videos[index].width,
              height: videos[index].height,
              frameRate: videos[index].frameRate,
              bitrate: videos[index].bandWidth,
            ),
          ),
    ];
  }

  /// 更新画质、音质
  Future<void> updatePlayer() async {
    final currentVideoQa = this.currentVideoQa.value;
    if (currentVideoQa == null) return;
    if (!_ownsPlayback) return;
    // 清晰度切换不改变用户当前的暂停/播放选择。
    _autoPlay.value = plPlayerController.playWhenReady;
    if (plPlayerController.ownsVideo(bvid, cid.value)) {
      playedTime = Duration(
        milliseconds: plPlayerController.positionInMilliseconds,
      );
    }
    if (HdrSwitchTrace.enabled) {
      HdrSwitchTrace.record('quality.request', {
        'quality': currentVideoQa.code,
        'route': actualHdrRoute.name,
        'positionMs': playedTime!.inMilliseconds,
        'autoplay': _autoPlay.value,
      });
    }
    plPlayerController
      ..isBuffering.value = false
      ..buffered.value = 0;

    firstVideo = findVideoByQa(currentVideoQa.code, setCodecs: true);
    videoUrl = VideoUtils.getCdnUrl(firstVideo.playUrls);

    /// 根据currentAudioQa 重新设置audioUrl
    if (currentAudioQa != null) {
      firstAudio = data.dash!.audio!.firstWhere(
        (i) => i.id == currentAudioQa!.code,
        orElse: () => data.dash!.audio!.first,
      );
      audioUrl = VideoUtils.getCdnUrl(firstAudio!.playUrls, isAudio: true);
    } else {
      firstAudio = null;
    }

    await playerInit();
  }

  Future<void>? _pendingPlayerInit;

  // 离线切集没有网络请求间隔。等待当前加载完成，再打开最新选中的条目。
  Future<void> _initFilePlayer(bool autoFullScreenFlag) async {
    var revision = _sourceRevision;
    await playerInit(autoFullScreenFlag: autoFullScreenFlag);
    while (_ownsPlayback && revision != _sourceRevision) {
      revision = _sourceRevision;
      await playerInit();
    }
  }

  Future<void>? initPlayerIfNeeded(bool autoFullScreenFlag) {
    // 起播阶段查询回调可能重复触发；复用同一个初始化任务，
    // 避免并发创建两套 HDR 播放器和原生窗口。
    if (_pendingPlayerInit case final pending?) {
      return pending;
    }
    if (_autoPlay.value ||
        (plPlayerController.preInitPlayer && !plPlayerController.processing) &&
            (isFileSource
                ? true
                : videoPlayerKey.currentState?.mounted == true)) {
      final enterFullScreen = autoFullScreenFlag && _autoPlay.value;
      final future = isFileSource
          ? _initFilePlayer(enterFullScreen)
          : playerInit(autoFullScreenFlag: enterFullScreen);
      _pendingPlayerInit = future;
      unawaited(
        future.then<void>(
          (_) {
            if (identical(_pendingPlayerInit, future)) {
              _pendingPlayerInit = null;
            }
          },
          onError: (Object _, StackTrace _) {
            if (identical(_pendingPlayerInit, future)) {
              _pendingPlayerInit = null;
            }
          },
        ),
      );
      return future;
    }
    return null;
  }

  MpvAudioSource? _mpvAudioSource(
    AudioItem? track,
    String? selected,
    String? language, {
    List<String>? candidates,
  }) {
    if (track == null || selected == null || selected.isEmpty) {
      return null;
    }
    final urls =
        candidates ?? VideoUtils.getCdnUrls(track.playUrls, isAudio: true);
    // 尊重手动填写的播放地址，不用清单中的音轨替换自定义资源。
    if (!urls.contains(selected)) return null;
    final revision = _sourceRevision;
    final requestedBvid = bvid;
    final requestedCid = cid.value;
    final mid = Accounts.get(AccountType.video).mid;
    final quality = currentVideoQa.value?.code ?? VideoQuality.hdrVivid.code;
    final lang = language ?? '';
    bool current() =>
        _ownsPlayback &&
        revision == _sourceRevision &&
        requestedBvid == bvid &&
        requestedCid == cid.value &&
        mid == Accounts.get(AccountType.video).mid;
    return (
      urls: [selected, ...urls.where((url) => url != selected)],
      refresh: () async {
        if (!current()) return const <String>[];
        // 仅刷新正在传输的音轨，不改画质、播放进度或手动切换中的语言。
        final result = await _getVideoUrl(quality, audioLanguage: lang);
        if (!current()) return const <String>[];
        return VideoUtils.refreshedAudioUrls(result.dataOrNull, track, lang);
      },
    );
  }

  Future<void> playerInit({
    bool? autoplay,
    bool autoFullScreenFlag = false,
    Duration? resumePosition,
  }) async {
    if (!_ownsPlayback) return;
    if (!isFileSource && (videoUrl == null || audioUrl == null)) {
      if (autoplay != null) _autoPlay.value = autoplay;
      await queryVideoUrl(autoFullScreenFlag: autoFullScreenFlag);
      return;
    }
    final revision = _sourceRevision;
    if (resumePosition == null) _clearHdrSwitchPreview();
    Duration? seek =
        _playbackResume.pendingTarget ??
        resumePosition ??
        defaultST ??
        playedTime;
    // 热切换时零进度也必须原样恢复，不能重新应用片头跳过或路由起点。
    if (resumePosition == null) {
      if (seek == .zero) seek = null;
      seek ??= getFirstSegment();
    }
    if (!_ownsPlayback || revision != _sourceRevision) return;
    if (seek case final target? when target > Duration.zero) {
      if (_playbackResume.pendingTarget == null) {
        _playbackResume = PlaybackResume(target);
      }
    } else if (_playbackResume.pendingTarget != null) {
      _playbackResume.cancel();
    }
    defaultST = null;

    final isHdrDash =
        data.dash != null &&
        HdrPlaybackPolicy.supportedQualityCodes.contains(
          currentVideoQa.value?.code,
        );
    final mpvAudio = isFileSource || !Platform.isAndroid
        ? null
        : _mpvAudioSource(firstAudio, audioUrl, currLang.value);
    final DataSource source;
    if (isFileSource) {
      source = FileSource(
        dir: entry.entryDirPath,
        typeTag: entry.typeTag!,
        isMp4: entry.mediaType == 1,
        hasDashAudio: entry.hasDashAudio,
      );
    } else if (HdrPlaybackPolicy.shouldUseMedia3(
          isAndroid: Platform.isAndroid,
          isLive: false,
          isFile: isFileSource,
          enabled: hdrPlaybackRoute.isNative,
          qualityCode: currentVideoQa.value?.code ?? 0,
        ) &&
        data.dash != null) {
      final videoUrls = VideoUtils.getCdnUrls(firstVideo.playUrls);
      final audioUrls = firstAudio == null
          ? const <String>[]
          : VideoUtils.getCdnUrls(firstAudio!.playUrls, isAudio: true);
      if (videoUrls.isNotEmpty) {
        source = HdrNetworkSource(
          mpvAudio: mpvAudio,
          useMpvHdr: hdrPlaybackRoute == HdrPlaybackRoute.mpvNative,
          qualityCode: currentVideoQa.value!.code,
          video: HdrTrackSource(
            urls: videoUrls,
            mimeType: firstVideo.mimeType,
            codecs: firstVideo.codecs,
            width: firstVideo.width,
            height: firstVideo.height,
            frameRate: firstVideo.frameRate,
            bitrate: firstVideo.bandWidth,
          ),
          videoRepresentations: _buildHdrRepresentations(),
          audio: audioUrls.isEmpty
              ? null
              : HdrTrackSource(
                  urls: audioUrls,
                  mimeType: firstAudio?.mimeType,
                  codecs: firstAudio?.codecs,
                  frameRate: firstAudio?.frameRate,
                  bitrate: firstAudio?.bandWidth,
                ),
          headers: const {
            'Referer': HttpString.baseUrl,
            'Origin': HttpString.baseUrl,
            'User-Agent': BrowserUa.pc,
          },
        );
      } else {
        source = NetworkSource(
          mpvAudio: mpvAudio,
          hdrCompatibility: isHdrDash,
          videoSource: videoUrl!,
          audioSource: audioUrl,
          videoBitrate: firstVideo.bandWidth,
          audioBitrate: firstAudio?.bandWidth,
          videoFrameRate: firstVideo.frameRate,
          videoCodecString: firstVideo.codecs,
          audioCodecString: firstAudio?.codecs,
          videoMimeType: firstVideo.mimeType,
          audioMimeType: firstAudio?.mimeType,
        );
      }
    } else {
      source = NetworkSource(
        mpvAudio: mpvAudio,
        hdrCompatibility: isHdrDash,
        videoSource: videoUrl!,
        audioSource: audioUrl,
        videoBitrate: firstVideo.bandWidth,
        audioBitrate: firstAudio?.bandWidth,
        videoFrameRate: firstVideo.frameRate,
        videoCodecString: firstVideo.codecs,
        audioCodecString: firstAudio?.codecs,
        videoMimeType: firstVideo.mimeType,
        audioMimeType: firstAudio?.mimeType,
      );
    }

    // FATE 构建只替换媒体输入，仍经过正式播放器、字幕和弹幕覆盖层。
    final playbackSource = MpvHdrPolicy.fateInput.isEmpty
        ? source
        : HdrNetworkSource(
            useMpvHdr: true,
            qualityCode: 126,
            video: HdrTrackSource(
              urls: const [MpvHdrPolicy.fateInput],
              codecs: 'dvh1.05.05',
              width: 1920,
              height: 1080,
              frameRate: '24',
            ),
          );
    if (HdrSwitchTrace.enabled) {
      HdrSwitchTrace.record('page.source', {
        'quality': currentVideoQa.value?.code,
        'routeOverride': hdrPlaybackRoute.name,
        'resumeMs': resumePosition?.inMilliseconds,
        'startMs': seek?.inMilliseconds,
      });
    }
    await plPlayerController.setDataSource(
      playbackSource,
      seekTo: MpvHdrPolicy.fateInput.isEmpty ? seek : Duration.zero,
      playbackResume: _playbackResume,
      duration: data.timeLength == null
          ? null
          : Duration(milliseconds: data.timeLength!),
      isVertical: isVertical.value,
      aid: aid,
      bvid: bvid,
      cid: cid.value,
      autoplay: autoplay ?? _autoPlay.value,
      epid: isUgc ? null : epId,
      seasonId: isUgc ? null : seasonId,
      pgcType: isUgc ? null : pgcType,
      videoType: videoType,
      onInit: () {
        if (!_ownsPlayback || revision != _sourceRevision) return;
        videoState.value = true;
        if (isFileSource && vttSubtitlesIndex.value == -1) {
          unawaited(_selectOfflineSubtitle());
        } else {
          unawaited(setSubtitle(vttSubtitlesIndex.value));
        }
      },
      width: firstVideo.width,
      height: firstVideo.height,
      volume: volume,
      autoFullScreenFlag: autoFullScreenFlag,
    );

    if (!_ownsPlayback || revision != _sourceRevision) return;

    if (plPlayerController.enableBlock) {
      initSkip();
    }

    if (plPlayerController.showDmChart &&
        (dmTrend.value == null || (isFileSource && dmTrend.value is Error))) {
      unawaited(_getDmTrend());
    }

    if (!isFileSource) {
      if (vttSubtitlesIndex.value == -1) {
        _queryPlayInfo();
      }
    }
  }

  bool isQuerying = false;
  bool get _ownsPlayback =>
      !isClosed &&
      (!_playbackOwnerInitialized ||
          PlPlayerController.playOwner?.tag == heroTag);
  @override
  bool get canAutoSkip =>
      !plPlayerController.processing &&
      !_playbackResume.hasUserTarget &&
      !plPlayerController.isSeeking.value;

  @override
  int get blockDurationMs {
    final ms = plPlayerController.currentDuration.inMilliseconds;
    return ms > 0 ? ms : timeLength ?? 0;
  }

  @override
  double get blockPlaybackRate => plPlayerController.currentRate;

  final languages = Rxn<List<LanguageItem>>();
  final currLang = Rxn<String>();
  final switchingAudioLanguage = false.obs;
  Object? _audioLanguageRequest;

  List<({String code, String title})> get audioLanguageOptions {
    final items = languages.value;
    if (items == null || items.isEmpty) return const [];
    return [
      (code: '', title: '原声'),
      for (final item in items)
        (code: item.lang!, title: item.title ?? item.lang!),
    ];
  }

  Future<void> setLanguage(String language) async {
    if (isClosed ||
        isFileSource ||
        !videoState.value ||
        (currLang.value ?? '') == language ||
        !audioLanguageOptions.any((item) => item.code == language)) {
      return;
    }
    if (!Accounts.get(AccountType.video).isLogin) {
      SmartDialog.showToast('账号未登录');
      return;
    }
    final player = plPlayerController;
    if (isQuerying ||
        switchingAudioLanguage.value ||
        switchingPlayer.value ||
        player.processing) {
      SmartDialog.showToast('视频加载中，请稍后切换');
      return;
    }
    final original = data;
    final request = Object();
    _audioLanguageRequest = request;
    switchingAudioLanguage.value = true;
    bool isCurrent() =>
        !isClosed &&
        identical(_audioLanguageRequest, request) &&
        identical(data, original);

    try {
      final result = await _getVideoUrl(
        VideoQuality.hdrVivid.code,
        audioLanguage: language,
      );
      if (!isCurrent()) return;
      final response = result.dataOrNull;
      if (response == null || (response.curLanguage ?? '') != language) {
        SmartDialog.showToast('当前配音无法切换');
        return;
      }
      await _supplementVideoQualities(response);
      if (!isCurrent()) return;
      if (isQuerying || switchingPlayer.value || player.processing) {
        SmartDialog.showToast('视频加载中，请稍后切换');
        return;
      }
      final video = response.dash?.video;
      final audio = response.dash?.audio;
      final quality = currentVideoQa.value;
      if (video == null ||
          video.isEmpty ||
          audio == null ||
          audio.isEmpty ||
          quality == null) {
        SmartDialog.showToast('当前配音无法切换');
        return;
      }
      final (
        targetQuality,
        _,
        targetDecode,
        targetVideo,
      ) = VideoUtils.findTargetVideo(
        video,
        quality.code,
        response.acceptQuality,
        response.supportFormats,
        [currentDecodeFormats, ...preferCodecs],
      );
      final targetAudio = VideoUtils.findTargetAudio(
        audio,
        player.cacheAudioQa,
      );
      if (targetVideo.playUrls.isEmpty || targetAudio.playUrls.isEmpty) {
        SmartDialog.showToast('当前配音无法切换');
        return;
      }
      final targetAudioUrls = VideoUtils.getCdnUrls(
        targetAudio.playUrls,
        isAudio: true,
      );
      final previousLanguage = currLang.value;
      final changesPicture =
          [
            ...?languages.value,
            ...?response.language?.items,
          ].any(
            (item) =>
                (item.lang == previousLanguage || item.lang == language) &&
                item.changesVideo,
          );
      var audioSwitch = AudioTrackSwitchResult.unavailable;
      if (!changesPicture &&
          original.dash?.duration == response.dash?.duration &&
          firstVideo.hasSameVideoResource(targetVideo)) {
        audioSwitch = await player.switchPlaybackAudioTrack(
          HdrTrackSource(
            urls: targetAudioUrls,
            mimeType: targetAudio.mimeType,
            codecs: targetAudio.codecs,
            frameRate: targetAudio.frameRate,
            bitrate: targetAudio.bandWidth,
          ),
          mpvAudio: _mpvAudioSource(
            targetAudio,
            targetAudioUrls.first,
            response.curLanguage,
            candidates: targetAudioUrls,
          ),
          canApply: () => isCurrent() && !isQuerying && !switchingPlayer.value,
        );
        if (!isCurrent()) return;
        if (audioSwitch == AudioTrackSwitchResult.failed) {
          SmartDialog.showToast('当前配音无法切换');
          return;
        }
      }
      final position = player.currentPosition;
      final autoplay = player.playWhenReady || player.isPlaying;
      data = response;
      volume = response.volume;
      if (response.language?.items case final items? when items.isNotEmpty) {
        languages.value = items;
      }
      currLang.value = response.curLanguage;
      firstVideo = targetVideo;
      firstAudio = targetAudio;
      currentDecodeFormats = targetDecode;
      currentVideoQa.value = VideoQuality.fromCode(targetQuality);
      final audioId = targetAudio.id;
      currentAudioQa = audioId == null ? null : AudioQuality.fromCode(audioId);
      _setVideoHeight();
      videoUrl = VideoUtils.getCdnUrl(targetVideo.playUrls);
      audioUrl = targetAudioUrls.first;
      if (audioSwitch != AudioTrackSwitchResult.switched) {
        await playerInit(autoplay: autoplay, resumePosition: position);
      }
    } finally {
      if (identical(_audioLanguageRequest, request)) {
        _audioLanguageRequest = null;
        switchingAudioLanguage.value = false;
      }
    }
  }

  Volume? volume;

  // 视频链接
  /// TODO: merge [DownloadHttp.getVideoUrl].
  Future<LoadingState<PlayUrlModel>> _getVideoUrl(
    int quality, {
    String? audioLanguage,
  }) {
    return VideoHttp.videoUrl(
      cid: cid.value,
      bvid: bvid,
      qn: quality,
      epid: epId,
      seasonId: seasonId,
      tryLook: plPlayerController.tryLook,
      videoType: _actualVideoType ?? videoType,
      language: audioLanguage ?? currLang.value ?? '',
      voiceBalance: plPlayerController.enableAudioNormalization,
    );
  }

  Future<void> _supplementVideoQualities(PlayUrlModel playUrl) async {
    final quality = playUrl.missingVideoQualityBelowHighest;
    if (quality == -1) return;
    final language = playUrl.curLanguage ?? '';
    final result = await _getVideoUrl(quality, audioLanguage: language);
    if (result case Success(:final response)
        when (response.curLanguage ?? '') == language) {
      playUrl.dash?.video?.merge(response.dash?.video);
    }
  }

  Future<LoadingState<PlayInfoData>> _getPlayInfo() {
    final mid = Accounts.get(AccountType.heartbeat).mid;
    if (_playInfoMid != mid) _playInfoFuture = null;
    _playInfoMid = mid;
    return _playInfoFuture ??= VideoHttp.playInfo(
      bvid: bvid,
      cid: cid.value,
      seasonId: seasonId,
      epId: epId,
    ).catchError((Object error) => Error(error.toString()));
  }

  Duration? _resolveInitialProgress({
    required int lastPlayTime,
    required int? lastPlayCid,
  }) {
    if (lastPlayTime <= 0) return null;
    if (lastPlayCid != null && lastPlayCid != 0) {
      return lastPlayCid == cid.value
          ? Duration(milliseconds: lastPlayTime)
          : null;
    }
    // PGC/PUGV 的观看进度可能不带 last_play_cid；UGC 缺该字段时不能猜分P。
    return (_actualVideoType ?? videoType) == VideoType.ugc
        ? null
        : Duration(milliseconds: lastPlayTime);
  }

  Future<void> queryVideoUrl({
    bool fromReset = false,
    bool autoFullScreenFlag = false,
  }) async {
    if (isFileSource) {
      return initPlayerIfNeeded(autoFullScreenFlag);
    }
    if (isQuerying) {
      return;
    }
    isQuerying = true;
    final revision = _sourceRevision;
    final requestedBvid = bvid;
    final requestedCid = cid.value;
    final recordingMid = Accounts.get(AccountType.heartbeat).mid;
    final videoMid = Accounts.get(AccountType.video).mid;
    bool isCurrent() =>
        _ownsPlayback &&
        revision == _sourceRevision &&
        requestedBvid == bvid &&
        requestedCid == cid.value &&
        recordingMid == Accounts.get(AccountType.heartbeat).mid &&
        videoMid == Accounts.get(AccountType.video).mid;
    try {
      if (plPlayerController.enableSponsorBlock && isBlock && !fromReset) {
        querySponsorBlock(bvid: bvid, cid: cid.value);
      }
      if (PlatformUtils.isMobile) {
        final isWiFi = await ConnectivityUtils.isWiFi;
        _videoNetworkIsWifi = isWiFi;
        if (Pref.defaultVideoQaHalfScreen != null && !fromReset) {
          plPlayerController.cacheVideoQa = _defaultQualityForScreen(
            plPlayerController.isFullScreen.value ||
                (autoFullScreenFlag &&
                    _autoPlay.value &&
                    plPlayerController.autoEnterFullScreen),
          );
          plPlayerController.cacheAudioQa = isWiFi
              ? Pref.defaultAudioQa
              : Pref.defaultAudioQaCellular;
        }
        if (plPlayerController.cacheVideoQa == null) {
          plPlayerController
            ..cacheVideoQa = isWiFi
                ? Pref.defaultVideoQa
                : Pref.defaultVideoQaCellular
            ..cacheAudioQa = isWiFi
                ? Pref.defaultAudioQa
                : Pref.defaultAudioQaCellular;
        }
        preferCodecs = isWiFi ? Pref.preferCodecs : Pref.preferCodecsCellular;
      }

      // 用 HDR Vivid 请求完整的高画质集合，再根据用户偏好选择实际轨道。
      final resumeInfoFuture =
          recordingMid != videoMid &&
              recordingMid != 0 &&
              !_initialProgressSelected &&
              defaultST == null &&
              playedTime == null &&
              args['progress'] == null
          ? _getPlayInfo()
          : null;
      final result = await _getVideoUrl(VideoQuality.hdrVivid.code);
      if (!isCurrent()) return;

      if (result case Success(:final response)) {
        data = response;
        await _supplementVideoQualities(response);
        if (!isCurrent()) return;

        languages.value = data.language?.items;
        currLang.value = data.curLanguage;

        volume = data.volume;

        if (!_initialProgressSelected) {
          final progress = args.remove('progress');
          if (progress != null) {
            defaultST = Duration(milliseconds: progress);
          } else if (defaultST == null && playedTime == null) {
            if (recordingMid == videoMid) {
              defaultST = _resolveInitialProgress(
                lastPlayTime: data.lastPlayTime,
                lastPlayCid: data.lastPlayCid,
              );
            } else if (resumeInfoFuture != null) {
              final resumeInfo = (await resumeInfoFuture).dataOrNull;
              if (!isCurrent()) return;
              if (resumeInfo != null) {
                defaultST = _resolveInitialProgress(
                  lastPlayTime: resumeInfo.lastPlayTime ?? 0,
                  lastPlayCid: resumeInfo.lastPlayCid,
                );
              }
            }
          }
          _initialProgressSelected = true;
          if (defaultST case final target? when target > Duration.zero) {
            _playbackResume = PlaybackResume(target);
          }
        }

        if (!isUgc && !fromReset && plPlayerController.enablePgcSkip) {
          if (data.clipInfoList case final clipInfoList?) {
            resetBlock();
            handleSBData(clipInfoList);
          }
        }

        if (data.acceptDesc?.contains('试看') == true) {
          SmartDialog.showToast(
            '该视频为专属视频，仅提供试看',
            displayTime: const Duration(seconds: 3),
          );
        }
        final dash = data.dash;
        if (dash == null) {
          if (data.durl case final durl?) {
            // it will cause all files to be opened simultaneously
            if (durl.length > 1) {
              // TODO: refa
              final sb = StringBuffer('edl://!no_chapters;');
              for (var i in durl) {
                final video = VideoUtils.getCdnUrl(i.playUrls);
                sb.write('%${video.length}%$video,length=${i.length! / 1000};');
              }
              videoUrl = sb.toString();
            } else {
              videoUrl = VideoUtils.getCdnUrl(durl.single.playUrls);
            }

            audioUrl = '';

            // 实际为FLV/MP4格式，但已被淘汰，这里仅做兜底处理
            final videoQuality = VideoQuality.fromFormat(
              data.quality!,
              data.supportFormats,
            );
            firstAudio = null;
            currentAudioQa = null;
            firstVideo = VideoItem(
              id: data.quality!,
              baseUrl: videoUrl,
              codecs: 'avc1',
              quality: videoQuality,
            );
            _setVideoHeight();
            currentDecodeFormats = VideoDecodeFormatType.AVC;
            currentVideoQa.value = videoQuality;
            await initPlayerIfNeeded(autoFullScreenFlag);
            isQuerying = false;
            return;
          } else {
            SmartDialog.showToast('视频资源不存在');
            _autoPlay.value = false;
            videoState.value = false;
            if (plPlayerController.isFullScreen.value) {
              plPlayerController.triggerFullScreen(status: false);
            }
            isQuerying = false;
            return;
          }
        }

        final video = dash.video;
        if (video == null || video.isEmpty) {
          Utils.reportError(
            'null or empty dash video:\n'
            'bvid: $bvid, cid: $cid, seasonId: $seasonId, epId: $epId, '
            'videoType: $_actualVideoType',
          );
          return;
        }
        final cacheVideoQa = plPlayerController.cacheVideoQa!;
        final (
          int targetQuality,
          FormatItem targetFormat,
          VideoDecodeFormatType targetDecode,
          VideoItem targetVideo,
        ) = VideoUtils.findTargetVideo(
          video,
          cacheVideoQa,
          response.acceptQuality,
          response.supportFormats,
          preferCodecs,
        );
        firstVideo = targetVideo;
        currentDecodeFormats = targetDecode;
        currentVideoQa.value = VideoQuality.fromCode(targetQuality);
        _setVideoHeight();
        videoUrl = VideoUtils.getCdnUrl(firstVideo.playUrls);

        /// 优先顺序 设置中指定质量 -> 当前可选的最高质量
        final audioList = data.dash?.audio;
        if (audioList != null && audioList.isNotEmpty) {
          firstAudio = AudioTrackSelector.select<AudioItem>(
            tracks: audioList,
            preferredId: plPlayerController.cacheAudioQa,
            idOf: (track) => track.id,
          );
          audioUrl = VideoUtils.getCdnUrl(firstAudio!.playUrls, isAudio: true);
          if (firstAudio!.id case final int id?) {
            currentAudioQa = AudioQuality.fromCode(id);
          }
        } else {
          firstAudio = null;
          currentAudioQa = null;
          audioUrl = '';
        }
        await initPlayerIfNeeded(autoFullScreenFlag);
      } else {
        _autoPlay.value = false;
        videoState.value = false;
        if (plPlayerController.isFullScreen.value) {
          plPlayerController.triggerFullScreen(status: false);
        }
        result.toast();
      }
    } finally {
      if (revision == _sourceRevision) isQuerying = false;
    }
  }

  late final List<PostSegmentModel> postList = <PostSegmentModel>[];
  void onBlock(BuildContext context) {
    if (postList.isEmpty) {
      postList.add(
        PostSegmentModel(
          segment: Pair(
            first: 0,
            second: plPlayerController.positionInMilliseconds / 1000,
          ),
          category: SegmentType.sponsor,
          actionType: ActionType.skip,
        ),
      );
    }
    if (plPlayerController.isFullScreen.value || showVideoSheet) {
      final child = PostPanel(
        enableSlide: false,
        videoDetailController: this,
        plPlayerController: plPlayerController,
      );
      PageUtils.showVideoBottomSheet(
        context,
        child: plPlayerController.darkVideoPage
            ? Theme(data: ThemeUtils.darkTheme, child: child)
            : child,
      );
    } else {
      childKey.currentState?.showBottomSheet(
        constraints: const BoxConstraints(),
        (context) => PostPanel(
          videoDetailController: this,
          plPlayerController: plPlayerController,
        ),
      );
    }
  }

  late final showVP = true.obs;
  late final viewPointList = <ViewPointSegment>[].obs;

  final RxList<Subtitle> subtitles = RxList<Subtitle>();
  final Map<int, SubtitleData> vttSubtitles = {};
  late final vttSubtitlesIndex = (-1).obs;
  int _subtitleRequest = 0;

  Future<void> _selectOfflineSubtitle() async {
    final request = ++_subtitleRequest;
    final local = subtitles.whereType<LocalSubtitle>().toList();
    final exists = await Future.wait(
      local.map((item) async {
        final stat = await FileStat.stat(item.path);
        return stat.type == FileSystemEntityType.file && stat.size > 0;
      }),
    );
    if (!_ownsPlayback || request != _subtitleRequest) return;
    final valid = [
      for (var i = 0; i < local.length; i++)
        if (exists[i]) local[i],
    ];
    if (valid.isEmpty) {
      subtitles.clear();
      await setSubtitle(0);
      return;
    }
    await _setSubtitle(valid);
  }

  static String _decodeFileSubtitle(String text) {
    final decoded = jsonDecode(text);
    if (decoded is! Map || decoded['body'] is! List) {
      throw const FormatException('字幕缺少正文');
    }
    final body = decoded['body'] as List;
    if (body.any(
      (cue) =>
          cue is! Map ||
          cue['from'] is! num ||
          cue['to'] is! num ||
          cue['content'] is! String,
    )) {
      throw const FormatException('字幕时间或内容错误');
    }
    return SubtitleUtils.json2Vtt(body);
  }

  Future<SubtitleData?> loadFileSubtitle({
    required String path,
    required String fileName,
    int? cacheIndex,
  }) async {
    SubtitleData? data;
    final revision = _sourceRevision;
    final length = cacheIndex ?? subtitles.length;
    if (SubtitleUtils.isJson(fileName)) {
      final text = await File(path).readAsString();
      if (!_ownsPlayback || revision != _sourceRevision) return null;
      final sub = await compute(_decodeFileSubtitle, text);
      if (!_ownsPlayback || revision != _sourceRevision) return null;
      data = (isData: true, id: sub);
      vttSubtitles[length] = data;
    } else {
      data = (isData: false, id: path);
      vttSubtitles[length] = data;
    }
    return data;
  }

  // 设定字幕轨道
  Future<void> setSubtitle(int index) async {
    if (index > subtitles.length) return;
    final request = ++_subtitleRequest;
    if (index <= 0) {
      if (plPlayerController.isMedia3Hdr) {
        await plPlayerController.clearSubtitle();
      } else {
        await plPlayerController.videoPlayerController?.setSubtitleTrack(.no());
      }
      if (request == _subtitleRequest) vttSubtitlesIndex.value = index;
      return;
    }

    var subtitle = vttSubtitles[index - 1];
    if (subtitle == null) {
      final rawSub = subtitles[index - 1];
      if (rawSub is LocalSubtitle) {
        try {
          subtitle = await loadFileSubtitle(
            path: rawSub.path,
            fileName: PathUtils.subtitleExt,
            cacheIndex: index - 1,
          );
        } on FileSystemException {
          if (request == _subtitleRequest) await setSubtitle(0);
          return;
        } on FormatException {
          if (request == _subtitleRequest) await setSubtitle(0);
          return;
        }
      } else {
        final result = await VideoHttp.getSubtitles(
          subtitles[index - 1].subtitleUrl!,
        );
        if (request == _subtitleRequest && _ownsPlayback && result != null) {
          subtitle = (isData: true, id: result);
          vttSubtitles[index - 1] = subtitle;
        } else {
          return;
        }
      }
    }
    if (subtitle == null || request != _subtitleRequest || !_ownsPlayback) {
      return;
    }
    await _setSub(index, subtitle);
  }

  Future<void> _setSub(int index, SubtitleData subtitle) async {
    final sub = subtitles[index - 1];
    final request = _subtitleRequest;

    if (plPlayerController.isMedia3Hdr) {
      String? vtt;
      if (subtitle.isData) {
        vtt = subtitle.id;
      } else {
        try {
          vtt = await File(subtitle.id).readAsString();
        } catch (_) {
          return;
        }
      }
      if (request != _subtitleRequest || !_ownsPlayback) return;
      await plPlayerController.setSubtitleVtt(
        vtt,
        language: sub.lan,
        label: sub.lanDoc,
      );
    } else {
      String subUri = subtitle.id;
      if (subtitle.isData) {
        subUri = 'memory://$subUri';
      }
      await plPlayerController.videoPlayerController?.setSubtitleTrack(
        SubtitleTrack(subUri, sub.lanDoc, sub.lan, uri: true),
      );
    }
    if (request == _subtitleRequest) vttSubtitlesIndex.value = index;
  }

  // interactive video
  int? graphVersion;
  EdgeInfoData? steinEdgeInfo;
  late final RxBool showSteinEdgeInfo = false.obs;

  Future<void> getSteinEdgeInfo([int? edgeId]) async {
    steinEdgeInfo = null;
    try {
      final res = await Request().get(
        '/x/stein/edgeinfo_v2',
        queryParameters: {
          'bvid': bvid,
          'graph_version': graphVersion,
          'edge_id': ?edgeId,
        },
      );
      if (res.data['code'] == 0) {
        steinEdgeInfo = EdgeInfoData.fromJson(res.data['data']);
      } else {
        if (kDebugMode) {
          debugPrint('getSteinEdgeInfo error: ${res.data['message']}');
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('getSteinEdgeInfo: $e');
    }
  }

  late bool continuePlayingPart = Pref.continuePlayingPart;

  Future<void> _queryPlayInfo() async {
    final revision = _sourceRevision;
    final requestedCid = cid.value;
    final requestedBvid = bvid;
    bool isCurrent() =>
        _ownsPlayback &&
        revision == _sourceRevision &&
        requestedCid == cid.value &&
        requestedBvid == bvid;
    vttSubtitles.clear();
    vttSubtitlesIndex.value = 0;
    if (plPlayerController.showViewPoints) {
      viewPointList.clear();
    }
    final res = await _getPlayInfo();
    if (!isCurrent()) return;
    if (res case Success(:final response)) {
      // interactive video
      if (isUgc && graphVersion == null) {
        try {
          if (ugcIntroCtr.videoDetail.value.rights?.isSteinGate == 1) {
            graphVersion = response.interaction?.graphVersion;
            getSteinEdgeInfo();
          }
        } catch (e) {
          if (kDebugMode) debugPrint('handle stein: $e');
        }
      }

      if (isUgc && continuePlayingPart) {
        continuePlayingPart = false;
        final lastCid = response.lastPlayCid;
        if (lastCid != null && lastCid != 0 && lastCid != cid.value) {
          try {
            final pages = ugcIntroCtr.videoDetail.value.pages;
            if (pages != null && pages.length > 1) {
              final index = pages.indexWhere((item) => item.cid == lastCid);
              if (index != -1) {
                onAddItem(index);
              }
            }
          } catch (_) {}
        }
      }

      if (plPlayerController.showViewPoints &&
          response.viewPoints?.firstOrNull?.type == 2) {
        try {
          final duration = (data.timeLength! / 1000);
          viewPointList.value = response.viewPoints!
              .map((e) => e.toSegment(duration))
              .toList();
        } catch (_) {}
      }

      if (response.subtitle?.subtitles case final sub? when (sub.isNotEmpty)) {
        _setSubtitle(sub);
      } else if (!Accounts.main.isLogin) {
        final res = await DmGrpc.dmView(aid, cid.value);
        if (!isCurrent()) return;
        if (res case Success(:final response)) {
          if (DmGrpc.dmViewToSubtitle(response) case final sub?
              when (sub.isNotEmpty)) {
            _setSubtitle(sub);
          }
        } else {
          res.toast();
        }
      }
    }
  }

  Future<void> _setSubtitle(List<Subtitle> sub) async {
    final request = ++_subtitleRequest;
    subtitles.assignAll(sub);
    bool isAi(Subtitle item) => item.isAi || item.lan.startsWith('ai');
    final human = sub.indexWhere((item) => !isAi(item)) + 1;
    final idx = switch (Pref.subtitlePreferenceV2) {
      .off => 0,
      .on => human > 0 ? human : 1,
      .withoutAi => human,
      .auto when human > 0 => human,
      .auto =>
        PlatformUtils.isMobile &&
                (await FlutterVolumeController.getVolume() ?? 0.0) <= 0.0
            ? 1
            : 0,
    };
    if (_ownsPlayback && request == _subtitleRequest) await setSubtitle(idx);
  }

  void updateMediaListHistory(int aid) {
    if (args['sortField'] != null) {
      VideoHttp.medialistHistory(
        desc: _mediaDesc ? 1 : 0,
        oid: aid,
        upperMid: args['mediaId'],
      );
    }
  }

  void makeHeartBeat() {
    if (plPlayerController.enableHeart &&
        !plPlayerController.playerStatus.isCompleted &&
        playedTime != null) {
      try {
        plPlayerController.makeHeartBeat(
          data.timeLength != null
              ? (data.timeLength! - playedTime!.inMilliseconds).abs() <= 1000
                    ? -1
                    : playedTime!.inSeconds
              : playedTime!.inSeconds,
          type: HeartBeatType.completed,
          isManual: true,
          playbackResume: _playbackResume,
          aid: aid,
          bvid: bvid,
          cid: cid.value,
          epid: isUgc ? null : epId,
          seasonId: isUgc ? null : seasonId,
          pgcType: isUgc ? null : pgcType,
          videoType: videoType,
        );
      } catch (_) {}
    }
  }

  @override
  void onClose() {
    _fullscreenQualityListener?.cancel();
    _clearHdrSwitchPreview();
    cid.close();
    if (isFileSource) {
      cacheLocalProgress();
    }
    introScrollCtr?.dispose();
    introScrollCtr = null;
    tabCtr.dispose();
    _scrollCtr?.dispose();
    animController
      ?..removeListener(_animListener)
      ..dispose();
    subtitles.clear();
    vttSubtitles.clear();
    _acceptingAudioSync = false;
    _pendingAudioSyncPosition = null;
    super.onClose();
  }

  void onReset({bool isStein = false}) {
    if (isFileSource) {
      cacheLocalProgress();
    }

    playedTime = null;
    defaultST = null;
    _sourceRevision++;
    _subtitleRequest++;
    isQuerying = false;
    _playInfoFuture = null;
    _initialProgressSelected = false;
    _playbackResume = PlaybackResume();
    _acceptingAudioSync = false;
    _pendingAudioSyncPosition = null;
    videoUrl = null;
    audioUrl = null;
    firstAudio = null;

    // danmaku
    savedDanmaku = null;

    // subtitle
    subtitles.clear();
    vttSubtitlesIndex.value = -1;
    vttSubtitles.clear();

    // sponsor block
    if (blockConfig.enableBlock) {
      resetBlock();
    }

    // view point
    if (plPlayerController.showViewPoints) {
      viewPointList.clear();
    }

    // volume
    volume = null;
    if (plPlayerController.showDmChart) {
      dmTrend.value = null;
    }

    if (!isFileSource) {
      // 每个分 P 单独读取配音列表，忽略上一分 P 尚未返回的切换请求。
      _audioLanguageRequest = null;
      switchingAudioLanguage.value = false;
      languages.value = null;
      currLang.value = null;

      // interactive video
      if (!isStein) {
        graphVersion = null;
      }
      steinEdgeInfo = null;
      showSteinEdgeInfo.value = false;
    }
  }

  late final Rx<LoadingState<List<double>>?> dmTrend =
      Rx<LoadingState<List<double>>?>(null);
  late final RxBool showDmTrendChart = true.obs;
  Object? _dmTrendRequest;

  Future<void> _getDmTrend() async {
    final request = _dmTrendRequest = Object();
    dmTrend.value = LoadingState<List<double>>.loading();
    final chartCid = cid.value;
    bool isCurrent() =>
        !isClosed &&
        chartCid == cid.value &&
        identical(request, _dmTrendRequest) &&
        dmTrend.value is Loading;
    if (isFileSource) {
      final localDir = entry.entryDirPath;
      var durationMs = entry.totalTimeMilli;
      if (durationMs <= 0 && plPlayerController.ownsVideo(bvid, chartCid)) {
        final source = plPlayerController.dataSource;
        if (source is FileSource && source.dir == localDir) {
          durationMs =
              plPlayerController
                  .videoPlayerController
                  ?.state
                  .duration
                  .inMilliseconds ??
              0;
        }
      }
      final chart = await DanmakuDensityTrend.buildFromFile(
        filePath: path.join(localDir, PathUtils.danmakuName),
        cid: chartCid,
        durationMs: durationMs,
        shouldCancel: () => !isCurrent(),
      );
      if (!isCurrent()) return;
      dmTrend.value = chart?.isNotEmpty == true
          ? Success(chart!)
          : const Error(null);
      return;
    }
    try {
      final chart = await DanmakuDensityTrend.load(
        cid: chartCid,
        durationMs: plPlayerController.durationInMilliseconds,
        isCurrent: isCurrent,
      );
      if (!isCurrent()) return;
      if (chart != null) {
        dmTrend.value = Success(chart);
        return;
      }
    } catch (error) {
      if (kDebugMode) debugPrint('_getDmTrend: $error');
    }
    if (!isCurrent()) return;
    try {
      final res = await Request().get(
        'https://bvc.bilivideo.com/pbp/data',
        queryParameters: {
          'aid': aid,
          'bvid': bvid,
          'cid': chartCid,
          'r': 'loader',
        },
        options: Options(
          headers: {
            'user-agent': BrowserUa.pc,
            'origin': 'https://www.bilibili.com',
            'referer': 'https://www.bilibili.com/video/$bvid',
          },
        ),
      );
      if (!isCurrent()) return;
      dynamic json;
      try {
        json = (res.data['modules'] as List).first['params']['data'];
      } catch (_) {
        json = res.data;
      }
      final data = PbpData.fromJson(json);
      final stepSec = data.stepSec ?? 0;
      if (stepSec != 0 && data.events?.eDefault?.isNotEmpty == true) {
        dmTrend.value = Success(data.events!.eDefault!);
        return;
      }
      if (isCurrent()) dmTrend.value = const Error(null);
    } catch (e) {
      if (isCurrent()) dmTrend.value = const Error(null);
      if (kDebugMode) debugPrint('_getDmTrend: $e');
    }
  }

  void showNoteList(BuildContext context) {
    String? title;
    try {
      title = ugcIntroCtr.videoDetail.value.title;
    } catch (_) {}
    if (plPlayerController.isFullScreen.value || showVideoSheet) {
      final child = NoteListPage(
        oid: aid,
        enableSlide: false,
        heroTag: heroTag,
        isStein: graphVersion != null,
        title: title,
      );
      PageUtils.showVideoBottomSheet(
        context,
        child: plPlayerController.darkVideoPage
            ? Theme(data: ThemeUtils.darkTheme, child: child)
            : child,
      );
    } else {
      childKey.currentState?.showBottomSheet(
        constraints: const BoxConstraints(),
        (context) => NoteListPage(
          oid: aid,
          heroTag: heroTag,
          isStein: graphVersion != null,
          title: title,
        ),
      );
    }
  }

  @pragma('vm:notify-debugger-on-exception')
  bool onSkipSegment() {
    try {
      if (plPlayerController.enableBlock) {
        if (listData.lastOrNull case final SegmentModel item) {
          onBlockPrompt(item);
          onRemoveItem(listData.indexOf(item), item);
          return true;
        }
      }
    } catch (e, s) {
      Utils.reportError(e, s);
    }
    return false;
  }

  void toAudioPage() {
    int? id;
    int? extraId;
    PlaylistSource from = PlaylistSource.UP_ARCHIVE;
    if (isPlayAll) {
      id = args['mediaId'];
      extraId = sourceType.extraId;
      from = sourceType.playlistSource!;
    } else if (isUgc) {
      try {
        id = ugcIntroCtr.videoDetail.value.ugcSeason?.id;
        if (id != null) {
          extraId = 8;
          from = PlaylistSource.MEDIA_LIST;
        }
      } catch (_) {}
    }
    _pendingAudioSyncPosition = null;
    _acceptingAudioSync = _autoPlay.value;
    AudioPage.toAudioPage(
      itemType: 1,
      id: id,
      oid: aid,
      subId: [cid.value],
      from: from,
      heroTag: _autoPlay.value ? heroTag : null,
      start: playedTime,
      audioUrl: audioUrl,
      extraId: extraId,
    );
  }

  Future<void> onDownload(BuildContext context) async {
    VideoDetailData? videoDetail;
    List<ugc.BaseEpisodeItem>? episodes;
    PgcInfoModel? pgcItem;
    if (isUgc) {
      try {
        videoDetail = ugcIntroCtr.videoDetail.value;
        if (videoDetail.ugcSeason?.sections case final sections?) {
          episodes = <ugc.BaseEpisodeItem>[];
          for (final i in sections) {
            if (i.episodes case final e?) {
              episodes.addAll(e);
            }
          }
        } else {
          episodes = videoDetail.pages;
        }
      } catch (e, s) {
        if (kDebugMode) {
          debugPrint('download ugc: $e\n\n$s');
        }
      }
    } else {
      try {
        pgcItem = pgcIntroCtr.pgcItem;
        episodes = pgcItem.episodes;
      } catch (e, s) {
        if (kDebugMode) {
          debugPrint('download pgc: $e\n\n$s');
        }
      }
    }
    if (episodes != null && episodes.isNotEmpty) {
      final downloadService = Get.find<DownloadService>();
      await downloadService.waitForInitialization;
      if (!context.mounted) {
        return;
      }
      final Set<int> cidSet = downloadService.downloadList
          .followedBy(downloadService.waitDownloadQueue)
          .map((e) => e.cid)
          .toSet();
      final targetCid = isUgc && videoDetail?.hasSeason == true
          ? ugcIntroCtr.seasonCid ?? cid.value
          : cid.value;
      final index = episodes.indexWhere((e) => e.cid == targetCid);

      final viewDownloads = await showModalBottomSheet<bool>(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        constraints: BoxConstraints(
          maxWidth: min(640, MediaQuery.shortestSideOf(context)),
        ),
        builder: (context) {
          final maxChildSize =
              PlatformUtils.isMobile && !MediaQuery.isPortraitOf(context)
              ? 1.0
              : 0.7;
          return DraggableScrollableSheet(
            snap: true,
            expand: false,
            minChildSize: 0,
            snapSizes: [maxChildSize],
            maxChildSize: maxChildSize,
            initialChildSize: maxChildSize,
            builder: (context, scrollController) => DownloadPanel(
              index: index,
              videoDetail: videoDetail,
              pgcItem: pgcItem,
              episodes: episodes!,
              scrollController: scrollController,
              ugcIntroController: isUgc ? ugcIntroCtr : null,
              cidSet: cidSet,
            ),
          );
        },
      );
      // 弹窗不是 GetPageRoute。先关闭弹窗，让缓存页直接覆盖播放页，
      // 由播放页的 didPushNext / didPopNext 统一暂停并恢复原播放状态。
      if (viewDownloads == true &&
          context.mounted &&
          ModalRoute.isCurrentOf(context) == true) {
        await Get.toNamed('/download');
      }
    }
  }

  void editPlayUrl() {
    String videoUrl = this.videoUrl ?? '';
    String audioUrl = this.audioUrl ?? '';
    Widget textField({
      required String label,
      required String initialValue,
      required ValueChanged<String> onChanged,
    }) => TextFormField(
      minLines: 1,
      maxLines: 3,
      onChanged: onChanged,
      initialValue: initialValue,
      decoration: InputDecoration(
        label: Text(label),
        border: const OutlineInputBorder(),
      ),
    );
    showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        constraints: Style.dialogFixedConstraints,
        title: const Text('播放地址'),
        content: Column(
          spacing: 20,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            textField(
              label: 'Video Url',
              initialValue: videoUrl,
              onChanged: (value) => videoUrl = value,
            ),
            textField(
              label: 'Audio Url',
              initialValue: audioUrl,
              onChanged: (value) => audioUrl = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              this.videoUrl = videoUrl;
              this.audioUrl = audioUrl;
              playerInit();
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }

  @pragma('vm:notify-debugger-on-exception')
  Future<void> onCast() async {
    SmartDialog.showLoading();
    final res = await VideoHttp.tvPlayUrl(
      cid: cid.value,
      objectId: epId ?? aid,
      playurlType: epId != null ? 2 : 1,
      qn: currentVideoQa.value?.code,
    );
    SmartDialog.dismiss();
    if (res case Success(:final response)) {
      final first = response.durl?.firstOrNull;
      if (first == null || first.playUrls.isEmpty) {
        SmartDialog.showToast('不支持投屏');
        return;
      }
      final url = VideoUtils.getCdnUrl(first.playUrls);

      String? title;
      try {
        if (isUgc) {
          title = Get.find<UgcIntroController>(
            tag: heroTag,
          ).videoDetail.value.title;
        } else {
          title = Get.find<PgcIntroController>(
            tag: heroTag,
          ).videoDetail.value.title;
        }
      } catch (_) {}
      if (kDebugMode) {
        debugPrint(title);
      }
      Get.toNamed(
        '/dlna',
        parameters: {
          'url': url,
          'title': ?title,
        },
      );
    } else {
      res.toast();
    }
  }
}
