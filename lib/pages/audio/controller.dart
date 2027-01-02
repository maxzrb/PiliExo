import 'dart:async';
import 'dart:io' show Platform;

import 'package:PiliPlus/common/constants.dart';
import 'package:PiliPlus/common/widgets/dialog/simple_dialog_option.dart';
import 'package:PiliPlus/grpc/audio.dart';
import 'package:PiliPlus/grpc/bilibili/app/listener/v1.pb.dart'
    show
        DetailItem,
        PlayURLResp,
        PlaylistSource,
        PlayInfo,
        ThumbUpReq_ThumbType,
        ListOrder,
        DashItem,
        ResponseUrl;
import 'package:PiliPlus/http/browser_ua.dart';
import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/audio_normalization.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models/video/play/url.dart' as http_model show Volume;
import 'package:PiliPlus/pages/common/common_intro_controller.dart'
    show FavMixin;
import 'package:PiliPlus/pages/dynamics_repost/view.dart';
import 'package:PiliPlus/pages/download/download/controller.dart';
import 'package:PiliPlus/pages/main_reply/view.dart';
import 'package:PiliPlus/pages/setting/models/play_settings.dart'
    show kMaxVolume;
import 'package:PiliPlus/pages/sponsor_block/block_mixin.dart';
import 'package:PiliPlus/pages/video/controller.dart';
import 'package:PiliPlus/pages/video/introduction/ugc/widgets/triple_mixin.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_repeat.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_status.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_requests.dart';
import 'package:PiliPlus/services/service_locator.dart';
import 'package:PiliPlus/services/shutdown_timer_service.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/android/android_helper.dart';
import 'package:PiliPlus/utils/audio_track_selector.dart';
import 'package:PiliPlus/utils/connectivity_utils.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/global_data.dart';
import 'package:PiliPlus/utils/id_utils.dart';
import 'package:PiliPlus/utils/offline_audio_index.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/share_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:fixnum/fixnum.dart' show Int64;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_kit/media_kit.dart';

class AudioController extends GetxController
    with
        GetTickerProviderStateMixin,
        TripleMixin,
        FavMixin,
        BlockConfigMixin,
        BlockMixin,
        AudioNormalizationMixin {
  late Int64 id;
  late Int64 oid;
  late List<Int64> subId;
  late int itemType;
  Int64? extraId;
  late final PlaylistSource from;
  @override
  bool get isUgc => itemType == 1;
  @override
  bool get isFileSource => offline;

  bool offline = false;
  int _offlineInitialIndex = 0;
  final offlineItem = Rxn<BiliDownloadEntryInfo>();
  List<BiliDownloadEntryInfo>? offlinePlaylist;

  final audioItem = Rxn<DetailItem>();

  final _requests = PlaybackRequests();
  @override
  Player? player;
  int? cacheAudioQa;

  late bool isDragging = false;
  final RxInt position = RxInt(0);
  final RxInt duration = RxInt(0);

  late final AnimationController animController;

  List<StreamSubscription>? _subscriptions;

  int? index;
  List<DetailItem>? playlist;

  late double speed = 1.0;
  PlayerStatus _playerStatus = .paused;

  void _updatePlaybackState({Duration? position, bool force = false}) {
    if (player case final player?) {
      videoPlayerServiceHandler?.onUpdateState(
        _playerStatus,
        player.state.buffering,
        false,
        position: position ?? player.state.position,
        speed: speed,
        force: force,
      );
    }
  }

  late final Rx<PlayRepeat> playMode = Pref.audioPlayMode.obs;

  @override
  late final isLogin = Accounts.main.isLogin;

  VideoDetailController? _videoDetailController;

  String? _prev;
  String? _next;
  bool get reachStart => offline ? (index ?? 0) <= 0 : _prev == null;

  ListOrder order = ListOrder.ORDER_NORMAL;

  double? _lastVolume;
  late final RxDouble desktopVolume = RxDouble(Pref.desktopVolume);

  Timer? _statusTimer;

  void _stopStatusTimer() {
    _statusTimer?.cancel();
    _statusTimer = null;
  }

  void _startStatusTimer() {
    _stopStatusTimer();
    _statusTimer = Timer(
      const Duration(milliseconds: 500),
      _updatePlaybackState,
    );
  }

  void toggleVolume() {
    if (_lastVolume == null) {
      _lastVolume = desktopVolume.value;
      setVolume(0, clearLastVolme: false);
    } else {
      setVolume(_lastVolume!);
    }
  }

  void setVolume(double volume, {bool clearLastVolme = true}) {
    if (clearLastVolme) {
      _lastVolume = null;
    }
    desktopVolume.value = volume;
    setVolumeCapped(player, volume);
  }

  void syncVolume([_]) {
    final volume = desktopVolume.value;
    PlPlayerController.instance
      ?..volume.value = volume
      ..applyPlayerVolume();
    GStorage.setting.put(SettingBoxKey.desktopVolume, volume.toPrecision(3));
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    final Duration? start = args['start'];
    if (args['heroTag'] case String heroTag) {
      try {
        _videoDetailController = Get.find<VideoDetailController>(tag: heroTag);
      } catch (_) {}
    }

    offline = args['offline'] == true;
    if (offline) {
      _initOfflinePlaylist(args);
    } else {
      oid = Int64(args['oid']);
      final id = args['id'];
      this.id = id != null ? Int64(id) : oid;
      subId = (args['subId'] as List<int>?)?.map(Int64.new).toList() ?? [oid];
      itemType = args['itemType'];
      from = args['from'];
      final int? extraId = args['extraId'];
      if (extraId != null) {
        this.extraId = Int64(extraId);
      }

      _queryPlayList(isInit: true);

      final String? audioUrl = args['audioUrl'];
      if (audioUrl == null) {
        unawaited(_queryPlayUrl(start: start));
      } else {
        _querySponsorBlock();
        unawaited(
          _openMedia(
            _requests.begin(),
            audioUrl,
            start: start,
            ua: BrowserUa.pc,
            referer: HttpString.baseUrl,
            volume: _videoDetailController?.volume,
          ),
        );
      }
    }

    videoPlayerServiceHandler
      ?..onPlay = onPlay
      ..onPause = onPause
      ..onSeek = onSeek
      ..onSkipToNext = playNext
      ..onSkipToPrevious = playPrev
      ..isPlaying = (() => player?.state.playing ?? false)
      ..hasEpisodes = () =>
          (offlinePlaylist?.length ?? playlist?.length ?? 0) > 1 ||
          (audioItem.rawValue?.parts.length ?? 0) > 1;

    animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    if (shutdownTimerService.isActive) {
      shutdownTimerService
        ..onPause = onPause
        ..isPlaying = () => isPlaying;
    }
    if (offline) {
      _playOfflineIndex(_offlineInitialIndex, start: start);
    }
  }

  void _initOfflinePlaylist(Map args) {
    // 离线统一按 UGC 处理，先初始化依赖字段，避免空缓存时视图读取
    // isUgc/oid 等 late 字段触发 LateInitializationError
    itemType = 1;
    from = PlaylistSource.UP_ARCHIVE;
    oid = Int64(0);
    id = oid;
    subId = const <Int64>[];
    offlinePlaylist = List<BiliDownloadEntryInfo>.from(
      args['playlist'] ?? Get.find<DownloadController>().episodes,
    );
    if (offlinePlaylist!.isEmpty) {
      SmartDialog.showToast('没有可播放的缓存');
      return;
    }
    _offlineInitialIndex = OfflineAudioIndex.resolve(
      offlinePlaylist!.map((entry) => entry.cid).toList(growable: false),
      cid: args['cid'] as int?,
      index: args['index'] as int?,
    );
    final entry = offlinePlaylist![_offlineInitialIndex];
    oid = Int64(entry.avid);
    id = oid;
    subId = [Int64(entry.cid)];
    cacheAudioQa = Pref.defaultAudioQa;
  }

  @override
  bool get isPlaying {
    return player?.state.playing ?? false;
  }

  Future<void>? onPlay() async {
    if (player == null) return;
    await player?.play();
    await audioSessionHandler?.setActive(true);
  }

  Future<void>? onPause() async {
    if (player == null) return;
    await player?.pause();
    await audioSessionHandler?.setActive(false);
  }

  Future<void>? playOrPause() {
    if (player == null) return null;
    if (player!.state.playing) {
      return onPause();
    } else {
      return onPlay();
    }
  }

  Future<void>? onSeek(Duration duration) {
    _videoDetailController?.syncPositionFromAudio(duration);
    _updatePlaybackState(position: duration, force: true);
    return player?.seek(duration);
  }

  void _updateCurrItem(DetailItem item) {
    audioItem.value = item;
    hasLike.value = item.stat.hasLike_7;
    coinNum.value = item.stat.hasCoin_8 ? 2 : 0;
    hasFav.value = item.stat.hasFav;
    videoPlayerServiceHandler?.onVideoDetailChange(
      item,
      (subId.firstOrNull ?? oid).toInt(),
      hashCode.toString(),
    );
  }

  Future<void> _queryPlayList({
    bool isInit = false,
    bool isLoadPrev = false,
    bool isLoadNext = false,
  }) async {
    final res = await AudioGrpc.audioPlayList(
      id: id,
      oid: isInit ? oid : null,
      subId: isInit ? subId : null,
      itemType: isInit ? itemType : null,
      from: isInit ? from : null,
      next: isLoadPrev
          ? _prev
          : isLoadNext
          ? _next
          : null,
      extraId: extraId,
      order: order,
    );
    if (_requests.isClosed) return;
    if (res case Success(:final response)) {
      if (isInit) {
        late final paginationReply = response.paginationReply;
        _prev = response.reachStart ? null : paginationReply.prev;
        _next = response.reachEnd ? null : paginationReply.next;
        final index = response.list.indexWhere((e) => e.item.oid == oid);
        if (index != -1) {
          this.index = index;
          playlist = response.list;
          _updateCurrItem(response.list[index]);
          _updatePlaybackState();
        }
      } else if (isLoadPrev) {
        _prev = response.reachStart ? null : response.paginationReply.prev;
        if (response.list.isNotEmpty) {
          index += response.list.length;
          playlist?.insertAll(0, response.list);
        }
      } else if (isLoadNext) {
        _next = response.reachEnd ? null : response.paginationReply.next;
        if (response.list.isNotEmpty) {
          playlist?.addAll(response.list);
        }
      }
    } else {
      res.toast();
    }
  }

  @pragma('vm:notify-debugger-on-exception')
  void _querySponsorBlock() {
    if (isUgc && enableSponsorBlock) {
      _blockPlaybackReady = false;
      try {
        final bvid = IdUtils.av2bv(oid.toInt());
        final cid = subId.first.toInt();
        querySponsorBlock(bvid: bvid, cid: cid);
      } catch (_) {}
    }
  }

  Future<LoadingState<PlayURLResp>> fetchPlayUrl() => AudioGrpc.audioPlayUrl(
    itemType: itemType,
    oid: oid,
    subId: subId,
  );

  Future<void> _queryPlayUrl({DetailItem? target, Duration? start}) async {
    final request = _requests.begin();
    _querySponsorBlock();
    final res = await fetchPlayUrl();
    if (!request.isCurrent) return;
    if (res case Success(:final response)) {
      await _onPlay(request, response, target: target, start: start);
    } else {
      res.toast();
    }
  }

  Future<void> _onPlay(
    PlaybackRequest request,
    PlayURLResp data, {
    DetailItem? target,
    Duration? start,
  }) async {
    final PlayInfo? playInfo = data.playerInfo.values.firstOrNull;
    if (playInfo != null) {
      http_model.Volume? volume;
      if (playInfo.hasVolume()) {
        final volumeInfo = playInfo.volume;
        volume = http_model.Volume(
          measuredI: volumeInfo.measuredI,
          measuredLra: volumeInfo.measuredLra,
          measuredTp: volumeInfo.measuredTp,
          measuredThreshold: volumeInfo.measuredThreshold,
          targetOffset: volumeInfo.targetOffset,
          targetI: volumeInfo.targetI,
          targetTp: volumeInfo.targetTp,
        );
      }
      if (playInfo.hasPlayDash()) {
        final playDash = playInfo.playDash;
        final audios = playDash.audio;
        if (audios.isEmpty) {
          return;
        }
        if (cacheAudioQa == null) {
          final wifi = await ConnectivityUtils.isWiFi;
          if (!request.isCurrent) return;
          cacheAudioQa = wifi
              ? Pref.defaultAudioQa
              : Pref.defaultAudioQaCellular;
        }
        final audio = AudioTrackSelector.select(
          tracks: audios,
          preferredId: cacheAudioQa!,
          idOf: (track) => track.id,
        );
        await _openMedia(
          request,
          VideoUtils.getCdnUrl(audio.playUrls, isAudio: true),
          start: start,
          volume: volume,
          target: target,
        );
      } else if (playInfo.hasPlayUrl()) {
        final playUrl = playInfo.playUrl;
        final durls = playUrl.durl;
        if (durls.isEmpty) {
          return;
        }
        final durl = durls.first;
        await _openMedia(
          request,
          VideoUtils.getCdnUrl(durl.playUrls),
          start: start,
          volume: volume,
          target: target,
        );
      }
    }
  }

  Future<void> _openMedia(
    PlaybackRequest request,
    String url, {
    Duration? start,
    String ua = Constants.userAgentApp,
    String? referer,
    http_model.Volume? volume,
    DetailItem? target,
    BiliDownloadEntryInfo? entry,
  }) async {
    try {
      await request.open(() async {
        // 创建与打开共用同一把锁。后来的切换等待并复用首次创建的播放器。
        await _initPlayerIfNeeded();
        final output = player;
        if (!request.isCurrent || output == null) return;
        if (entry == null) {
          output.setMediaHeader(userAgent: ua, headers: {'Referer': ?referer});
        }
        position.value = 0;
        await output.open(
          Media(
            url,
            start: start,
            extras: entry == null ? audioFilterExtras(volume) : null,
          ),
          play: false,
        );
        if (!request.isCurrent) return;
        _blockPlaybackReady = true;
        if (entry == null) {
          await initSkip();
          if (!request.isCurrent) return;
        } else if (enableBlock) {
          resetBlock();
          if (entry.segments case final list? when list.isNotEmpty) {
            handleSBData(list);
          }
        }
        await output.play();
        if (!request.isCurrent) return;
        await audioSessionHandler?.setActive(true);
        if (!request.isCurrent) return;
        if (target != null) _updateCurrItem(target);
        if (entry != null) {
          videoPlayerServiceHandler?.onVideoDetailChange(
            entry,
            entry.cid,
            hashCode.toString(),
          );
        }
      });
    } catch (e) {
      if (request.isCurrent) SmartDialog.showToast(e.toString());
    }
  }

  Future<Player> createAudioPlayer() => Player.create(
    configuration: PlayerConfiguration(
      options: {
        if (Platform.isAndroid) 'ao': Pref.audioOutput,
        'volume-max': kMaxVolume.toString(),
        ...Pref.initBuffer(),
      },
    ),
  );

  Future<void> _initPlayerIfNeeded() async {
    if (player != null) return;
    final output = await createAudioPlayer();
    try {
      if (_requests.isClosed) return;
      await setVolumeCapped(
        output,
        PlatformUtils.isDesktop ? desktopVolume.value : Pref.playerVolume / 100,
      );
      if (_requests.isClosed) return;
      player = output;
    } finally {
      if (player != output) await output.dispose();
    }
    _bindPlayerStreams();
  }

  @visibleForTesting
  void attachForTesting({
    Player? testPlayer,
    VideoDetailController? videoDetailController,
  }) {
    player = testPlayer;
    _videoDetailController = videoDetailController;
    animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    if (testPlayer != null) _bindPlayerStreams();
  }

  void _bindPlayerStreams() {
    final output = player!;
    final stream = output.stream;
    _subscriptions = [
      stream.audioParams.listen((params) {
        if (params.sampleRate != null && identical(output, player)) {
          onAudioReconfigured(output);
        }
      }),
      stream.position.listen((position) {
        if (isDragging) return;
        final seconds = position.inSeconds;
        if (seconds != this.position.value) {
          this.position.value = seconds;
          _videoDetailController?.syncPositionFromAudio(position);
          _updatePlaybackState(position: position);
        }
      }),
      stream.duration.listen((duration) {
        this.duration.value = duration.inSeconds;
      }),
      stream.playing.listen((playing) {
        if (playing) {
          animController.forward();
          _playerStatus = .playing;
          _stopStatusTimer();
          _updatePlaybackState();
        } else {
          animController.reverse();
          _playerStatus = .paused;
          _startStatusTimer();
        }
      }),
      stream.buffering.listen((buffering) {
        if (!_playerStatus.isCompleted) {
          _stopStatusTimer();
          _updatePlaybackState();
        }
      }),
      stream.completed.listen((completed) {
        if (completed) {
          final duration = player?.state.duration;
          if (duration != null && duration > Duration.zero) {
            _videoDetailController?.syncPositionFromAudio(duration);
          }
          _playerStatus = .completed;
          _startStatusTimer();
          if (shutdownTimerService.isWaiting) {
            shutdownTimerService.handleWaiting();
          } else {
            switch (playMode.value) {
              case PlayRepeat.pause:
                break;
              case PlayRepeat.listOrder:
                playNext();
                break;
              case PlayRepeat.singleCycle:
                onPlay();
                break;
              case PlayRepeat.listCycle:
                if (!playNext()) {
                  if (index != null &&
                      index != 0 &&
                      (playlist != null || offline)) {
                    playIndex(0);
                  } else {
                    onPlay();
                  }
                }
                break;
              case PlayRepeat.autoPlayRelated:
              case PlayRepeat.partsOnly:
                break;
            }
          }
        }
      }),
    ];
  }

  @override
  Future<void> actionLikeVideo() async {
    if (!isLogin) {
      SmartDialog.showToast('账号未登录');
      return;
    }
    final newVal = !hasLike.value;
    final res = await AudioGrpc.audioThumbUp(
      oid: oid,
      subId: subId,
      itemType: itemType,
      type: newVal
          ? ThumbUpReq_ThumbType.LIKE
          : ThumbUpReq_ThumbType.CANCEL_LIKE,
    );
    if (res case Success(:final response)) {
      hasLike.value = newVal;
      try {
        audioItem.value!.stat
          ..hasLike_7 = newVal
          ..like += newVal ? 1 : -1;
        audioItem.refresh();
      } catch (_) {}
      SmartDialog.showToast(response.message);
    } else {
      res.toast();
    }
  }

  @override
  Future<void> actionTriple() async {
    if (!isLogin) {
      SmartDialog.showToast('账号未登录');
      return;
    }
    final res = await AudioGrpc.audioTripleLike(
      oid: oid,
      subId: subId,
      itemType: itemType,
    );
    if (res case Success(:final response)) {
      hasLike.value = true;
      if (response.coinOk && !hasCoin) {
        coinNum.value = 2;
        GlobalData().afterCoin(2);
        try {
          audioItem.value!.stat
            ..hasCoin_8 = true
            ..coin += 2;
          audioItem.refresh();
        } catch (_) {}
      }
      hasFav.value = true;
      if (!hasCoin) {
        SmartDialog.showToast('投币失败');
      } else {
        SmartDialog.showToast('三连成功');
      }
    } else {
      res.toast();
    }
  }

  @override
  int get copyright => audioItem.value?.arc.copyright ?? 1;

  @override
  Future<void> onPayCoin(int coin, bool coinWithLike) async {
    final res = await AudioGrpc.audioCoinAdd(
      oid: oid,
      subId: subId,
      itemType: itemType,
      num: coin,
      thumbUp: coinWithLike,
    );
    if (res.isSuccess) {
      final updateLike = !hasLike.value && coinWithLike;
      if (updateLike) {
        hasLike.value = true;
      }
      coinNum.value += coin;
      try {
        final stat = audioItem.value!.stat
          ..hasCoin_8 = true
          ..coin += coin;
        if (updateLike) {
          stat
            ..hasLike_7 = true
            ..like += 1;
        }
        audioItem.refresh();
      } catch (_) {}
      GlobalData().afterCoin(coin);
    } else {
      res.toast();
    }
  }

  @override
  void showFavBottomSheet(BuildContext context, {bool isLongPress = false}) {
    if (!isLogin) {
      SmartDialog.showToast('账号未登录');
      return;
    }
    if (enableQuickFav) {
      if (!isLongPress) {
        actionFavVideo(isQuick: true);
      } else {
        PageUtils.showFavBottomSheet(context: context, ctr: this);
      }
    } else if (!isLongPress) {
      PageUtils.showFavBottomSheet(context: context, ctr: this);
    }
  }

  void showReply() {
    MainReplyPage.toMainReplyPage(
      oid: oid.toInt(),
      replyType: isUgc ? 1 : 14,
    );
  }

  void actionShareVideo(BuildContext context) {
    final audioUrl = isUgc
        ? '${HttpString.baseUrl}/video/${IdUtils.av2bv(oid.toInt())}'
        : '${HttpString.baseUrl}/audio/au$oid';
    showDialog(
      context: context,
      builder: (_) => SimpleDialog(
        clipBehavior: Clip.hardEdge,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          DialogOption(
            child: const Text('复制链接', style: TextStyle(fontSize: 14)),
            onPressed: () {
              Get.back();
              Utils.copyText(audioUrl);
            },
          ),
          DialogOption(
            child: const Text('其它app打开', style: TextStyle(fontSize: 14)),
            onPressed: () {
              Get.back();
              PiliAndroidHelper.openUrl(audioUrl);
            },
          ),
          if (PlatformUtils.isMobile)
            DialogOption(
              child: const Text('分享视频', style: TextStyle(fontSize: 14)),
              onPressed: () {
                Get.back();
                if (audioItem.value case DetailItem(
                  :final arc,
                  :final owner,
                )) {
                  ShareUtils.shareText(
                    '${arc.title} '
                    'UP主: ${owner.name}'
                    ' - $audioUrl',
                  );
                }
              },
            ),
          if (isLogin)
            DialogOption(
              child: const Text('分享至动态', style: TextStyle(fontSize: 14)),
              onPressed: () {
                Get.back();
                if (audioItem.value case DetailItem(
                  :final arc,
                  :final owner,
                )) {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    builder: (context) => RepostPanel(
                      rid: oid.toInt(),
                      dynType: isUgc ? 8 : 256,
                      pic: arc.cover,
                      title: arc.title,
                      uname: owner.name,
                    ),
                  );
                }
              },
            ),
          if (isUgc && isLogin)
            DialogOption(
              child: const Text('分享至消息', style: TextStyle(fontSize: 14)),
              onPressed: () {
                Get.back();
                if (audioItem.value case DetailItem(
                  :final arc,
                  :final owner,
                )) {
                  try {
                    PageUtils.pmShare(
                      context,
                      content: {
                        "id": oid.toString(),
                        "title": arc.title,
                        "headline": arc.title,
                        "source": 5,
                        "thumb": arc.cover,
                        "author": owner.name,
                        "author_id": owner.mid.toString(),
                      },
                    );
                  } catch (e) {
                    SmartDialog.showToast(e.toString());
                  }
                }
              },
            ),
        ],
      ),
    );
  }

  bool _playAdjacentPart(int offset) {
    if (offline) return false;
    // 上一项的详情可能还在显示，连续切换应基于最近选中的条目。
    final selected = index;
    if (selected == null || playlist == null) return false;
    final item = playlist![selected];
    final parts = item.parts;
    if (parts.length < 2) return false;
    final current = parts.indexWhere((part) => part.subId == subId.firstOrNull);
    final target = current + offset;
    if (current < 0 || target < 0 || target >= parts.length) return false;
    final part = parts[target];
    oid = part.oid;
    subId = [part.subId];
    _videoDetailController = null;
    unawaited(_queryPlayUrl(target: item));
    return true;
  }

  bool playPrev() {
    if (offline) {
      if (index != null && index! > 0 && offlinePlaylist != null) {
        playIndex(index! - 1);
        return true;
      }
      return false;
    }
    if (_playAdjacentPart(-1)) return true;
    if (index != null && index! > 0 && playlist != null) {
      playIndex(index! - 1);
      return true;
    }
    return false;
  }

  bool playNext() {
    if (offline) {
      if (index != null &&
          offlinePlaylist != null &&
          index! + 1 < offlinePlaylist!.length) {
        playIndex(index! + 1);
        return true;
      }
      return false;
    }
    if (_playAdjacentPart(1)) return true;
    if (index != null && playlist != null) {
      final next = index! + 1;
      if (next < playlist!.length) {
        if (next == playlist!.length - 1 && _next != null) {
          _queryPlayList(isLoadNext: true);
        }
        playIndex(next);
        return true;
      }
    }
    return false;
  }

  Future<void> playIndex(int index, {List<Int64>? subId}) async {
    if (_requests.isClosed) return;
    if (offline) {
      return _playOfflineIndex(index);
    }
    final audioItem = playlist![index];
    if (index == this.index &&
        subId == null &&
        identical(this.audioItem.rawValue, audioItem)) {
      return;
    }
    this.index = index;
    final item = audioItem.item;
    oid = item.oid;
    this.subId =
        subId ??
        (item.subId.isNotEmpty ? item.subId : [audioItem.parts.first.subId]);
    itemType = item.itemType;
    _videoDetailController = null;
    await _queryPlayUrl(target: audioItem);
  }

  Future<void> _playOfflineIndex(int index, {Duration? start}) async {
    if (offlinePlaylist == null ||
        index < 0 ||
        index >= offlinePlaylist!.length) {
      return;
    }
    this.index = index;
    final entry = offlinePlaylist![index];
    offlineItem.value = entry;
    oid = Int64(entry.avid);
    id = oid;
    subId = [Int64(entry.cid)];
    itemType = 1;
    position.value = 0;
    _blockPlaybackReady = false;
    final request = _requests.begin();
    final source = FileSource(
      dir: entry.entryDirPath,
      typeTag: entry.typeTag!,
      isMp4: entry.mediaType == 1,
      hasDashAudio: entry.hasDashAudio,
    );
    await _openMedia(
      request,
      source.audioSource ?? source.videoSource,
      start: start,
      entry: entry,
    );
  }

  void setSpeed(double speed) {
    if (player case final player?) {
      this.speed = speed;
      player.setRate(speed);
      _updatePlaybackState();
    }
  }

  @override
  (Object, int) get getFavRidType => (oid, isUgc ? 2 : 12);

  @override
  void updateFavCount(int count) {
    try {
      audioItem.value!.stat
        ..hasFav = count > 0
        ..favourite += count;
      audioItem.refresh();
    } catch (_) {}
  }

  Future<void> loadPrev(BuildContext context) async {
    if (offline) return;
    if (_prev == null) return;
    final length = playlist!.length;
    await _queryPlayList(isLoadPrev: true);
    if (length != playlist!.length && context.mounted) {
      (context as Element).markNeedsBuild();
    }
  }

  Future<void> loadNext(BuildContext context) async {
    if (offline) return;
    if (_next == null) return;
    final length = playlist!.length;
    await _queryPlayList(isLoadNext: true);
    if (length != playlist!.length && context.mounted) {
      (context as Element).markNeedsBuild();
    }
  }

  void onChangeOrder(ListOrder value) {
    if (offline) return;
    if (order != value) {
      order = value;
      _queryPlayList(isInit: true);
    }
  }

  @override
  BlockConfigMixin get blockConfig => this;

  @override
  int get currPosInMilliseconds => player?.state.position.inMilliseconds ?? 0;

  @override
  int? get timeLength => player?.state.duration.inMilliseconds ?? 0;

  @override
  Future<void>? seekTo(Duration duration, {bool userInitiated = true}) =>
      onSeek(duration);

  @override
  bool get autoPlay => true;

  @override
  bool get preInitPlayer => true;

  bool _blockPlaybackReady = false;
  @override
  bool get blockPlaybackReady => _blockPlaybackReady;

  @override
  void onClose() {
    _requests.close();
    _stopStatusTimer();
    shutdownTimerService
      ..onPause = null
      ..isPlaying = null
      ..reset();
    videoPlayerServiceHandler
      ?..onPlay = null
      ..onPause = null
      ..onSeek = null
      ..onSkipToNext = null
      ..onSkipToPrevious = null
      ..isPlaying = null
      ..hasEpisodes = null
      ..onVideoDetailDispose(hashCode.toString());
    _subscriptions?.forEach((e) => e.cancel());
    _subscriptions?.clear();
    _subscriptions = null;
    player?.dispose();
    player = null;
    animController.dispose();
    super.onClose();
  }
}

extension on DashItem {
  Iterable<String> get playUrls sync* {
    yield baseUrl;
    yield* backupUrl;
  }
}

extension on ResponseUrl {
  Iterable<String> get playUrls sync* {
    yield url;
    yield* backupUrl;
  }
}
