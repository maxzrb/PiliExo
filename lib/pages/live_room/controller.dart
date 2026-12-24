import 'dart:async' show Timer, StreamSubscription;
import 'dart:convert' show jsonDecode;
import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:PiliPlus/common/widgets/dialog/report.dart';
import 'package:PiliPlus/common/widgets/flutter/text_field/controller.dart';
import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/http/live.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/video.dart';
import 'package:PiliPlus/models/common/super_chat_type.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/model_owner.dart';
import 'package:PiliPlus/models_new/live/live_danmaku/danmaku_msg.dart';
import 'package:PiliPlus/models_new/live/live_danmaku/live_emote.dart';
import 'package:PiliPlus/models_new/live/live_dm_info/data.dart';
import 'package:PiliPlus/models_new/live/live_info_by_user/medal.dart';
import 'package:PiliPlus/models_new/live/live_medal_wall/uinfo_medal.dart';
import 'package:PiliPlus/models_new/live/live_room_info_h5/data.dart';
import 'package:PiliPlus/models_new/live/live_room_play_info/codec.dart';
import 'package:PiliPlus/models_new/live/live_room_play_info/stream.dart';
import 'package:PiliPlus/models_new/live/live_superchat/item.dart';
import 'package:PiliPlus/models_new/live/live_trace/data.dart';
import 'package:PiliPlus/pages/common/publish/publish_route.dart';
import 'package:PiliPlus/pages/danmaku/danmaku_model.dart';
import 'package:PiliPlus/pages/fans_medal/controller.dart';
import 'package:PiliPlus/pages/live_room/send_danmaku/view.dart';
import 'package:PiliPlus/pages/video/widgets/header_control.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_status.dart';
import 'package:PiliPlus/plugin/pl_player/utils/danmaku_options.dart';
import 'package:PiliPlus/plugin/pl_player/utils/live_startup_trace.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_requests.dart';
import 'package:PiliPlus/services/logger.dart' show logger;
import 'package:PiliPlus/services/service_locator.dart';
import 'package:PiliPlus/tcp/live.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/accounts/account.dart';
import 'package:PiliPlus/utils/android/bindings.g.dart';
import 'package:PiliPlus/utils/connectivity_utils.dart';
import 'package:PiliPlus/utils/danmaku_utils.dart';
import 'package:PiliPlus/utils/duration_utils.dart';
import 'package:PiliPlus/utils/extension/get_ext.dart';
import 'package:PiliPlus/utils/extension/iterable_ext.dart';
import 'package:PiliPlus/utils/extension/rx_ext.dart';
import 'package:PiliPlus/utils/global_data.dart';
import 'package:PiliPlus/utils/live_cdn_probe.dart';
import 'package:PiliPlus/utils/live_stream_selector.dart';
import 'package:PiliPlus/utils/num_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/theme_utils.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:canvas_danmaku/canvas_danmaku.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_throttle.dart';
import 'package:flutter/foundation.dart' show kDebugMode, kReleaseMode;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

part 'package:PiliPlus/pages/live_room/controller_mixin/block.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/data.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/dm.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/dm_stream.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/dm_trim.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/like.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/medal.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/sc.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/size.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/time.dart';
part 'package:PiliPlus/pages/live_room/controller_mixin/trace.dart';

const int _kMaxChatCount = 500;
const int _kTrimCount = _kMaxChatCount + 50;
const int _kSafeTrimIndex = 200;

class LiveRoomController extends GetxController
    with
        _LiveDataMixin,
        _LiveSCMixin,
        _LiveTimeMixin,
        _LiveTraceMixin,
        _LiveMedalMixin,
        _LiveBlockMixin,
        _LiveDMMixin,
        _LiveDMTrimMixin,
        _LiveDMStreamMixin,
        _LiveSizeMixin,
        _LiveLikeMixin {
  LiveRoomController(this.heroTag, {int? roomId})
    : roomId = roomId ?? Get.arguments;
  final String heroTag;

  @override
  int roomId;
  @override
  final plPlayerController = PlPlayerController.getInstance(isLive: true);

  @override
  bool get ownsLivePlayback =>
      plPlayerController.isLive &&
      PlPlayerController.playOwner == (tag: heroTag, type: null);

  void startService({bool startTrace = true, bool startDM = true}) {
    _startLiveTimeTimer();
    if (startTrace) _startLiveTraceTimer();
    if (startDM) startLiveMsgStream();
  }

  void stopService({bool stopTrace = true, bool stopDM = true}) {
    _stopLiveTimeTimer();
    if (stopTrace) _stopLiveTraceTimer();
    if (stopDM) stopLiveMsgStream();
  }

  @override
  void onInit() {
    super.onInit();
    liveStartupTrace('page.init roomId=$roomId');
    Future.wait(
      [queryLiveUrl(autoFullScreenFlag: true), queryLiveInfoH5()],
    ).whenComplete(_initLiveTraceIfNeeded);
    if (heartbeat.isLogin && !Pref.historyPause) {
      VideoHttp.roomEntryAction(roomId: roomId);
    }
  }

  Future<void>? playerInit({
    required PlaybackRequest request,
    bool autoplay = true,
    bool autoFullScreenFlag = false,
  }) {
    if (videoUrl == null) {
      return null;
    }
    return plPlayerController.setDataSource(
      NetworkSource(videoSource: videoUrl!, audioSource: null),
      isLive: true,
      liveRequest: request,
      autoplay: autoplay,
      isVertical: isVertical.value,
      autoFullScreenFlag: autoFullScreenFlag,
    );
  }

  final _requests = PlaybackRequests();
  bool _covered = false;

  void coverPlayback() {
    _covered = true;
    _requests.invalidate();
    _stopSizeSub();
  }

  Future<void> resumePlayback({required bool autoplay}) async {
    _covered = false;
    if (videoUrl == null) {
      await queryLiveUrl();
      await _initLiveTraceIfNeeded();
      return;
    }
    if (plPlayerController.playerStatus.isPlaying &&
        plPlayerController.cid == null) {
      _startSizeSub();
      return;
    }
    await _openLive(_requests.begin(), autoplay: autoplay);
  }

  Future<void> queryLiveUrl({bool autoFullScreenFlag = false}) async {
    if (_covered || _requests.isClosed) return;
    final request = _requests.begin();
    final isWiFi = await ConnectivityUtils.isWiFi;
    if (!request.isCurrent) return;
    _isWiFi = isWiFi;
    currentQn.value ??= .fromCode(
      isWiFi ? Pref.liveQuality : Pref.liveQualityCellular,
    );
    final queryQn = currentQn.value!.code;
    final codecLabel = (_isWiFi ? Pref.preferCodecs : Pref.preferCodecsCellular)
        .map((codec) => codec.name)
        .join(',');
    liveStartupTrace(
      'settings qnWifi=${Pref.liveQuality} '
      'qnCellular=${Pref.liveQualityCellular} '
      'protocol=${Pref.liveStreamProtocol} '
      'codecs=$codecLabel '
      'sessionOverride=${_liveStreamSessionOverride?.join(',') ?? 'none'} '
      'liveCdn=${Uri.tryParse(Pref.liveCdnUrl ?? '')?.host ?? 'default'}',
    );
    liveStartupTrace('api.begin qn=$queryQn');
    final apiWatch = Stopwatch()..start();
    final res = await LiveHttp.liveRoomInfo(
      roomId: roomId,
      qn: queryQn,
      onlyAudio: plPlayerController.onlyPlayAudio.value,
    );
    liveStartupTrace('api.reply ${apiWatch.elapsedMilliseconds}ms');
    if (!request.isCurrent) return;
    if (res case Success(:final response)) {
      liveStartupTrace(
        'api.success liveStatus=${response.liveStatus} '
        'streams=${response.playurlInfo?.playurl?.stream.length ?? 0}',
      );
      if (response.liveStatus != 1) {
        _showDialog('当前直播间未开播');
        return;
      }
      final playurl = response.playurlInfo?.playurl;
      if (playurl == null) {
        _showDialog('无法获取播放地址');
        return;
      }

      // uid
      ruid = response.uid;

      // roomId
      if (response.roomId case final roomId?) {
        this.roomId = roomId;
      }

      // live time
      liveTime.value = response.liveTime;
      _startLiveTimeTimer();

      isVertical.value = response.isPortrait ?? false;
      stream = playurl.stream;
      _initStreamIndex();
      await Future.wait([
        if (!isLoaded.value && isMainLogin) _fetchBlockRules(),
        initLiveUrl(
          streamIndex: streamIndex,
          formatIndex: formatIndex,
          codecIndex: codecIndex,
          liveUrlIndex: _preferredUrlIndex,
          autoCdn: true,
          autoFullScreenFlag: autoFullScreenFlag,
        ),
      ]);
    } else {
      _showDialog(res.toString());
    }
  }

  late List<Stream> stream;
  int streamIndex = 0;
  int formatIndex = 0;
  int codecIndex = 0;
  int liveUrlIndex = 0;
  int _preferredUrlIndex = 0;
  bool _isWiFi = true;
  List<String>? _liveStreamSessionOverride;

  void setLiveStreamSessionOverride(
    String protocol,
    String format,
    String codec,
  ) {
    _liveStreamSessionOverride = [protocol, format, codec];
  }

  void _initStreamIndex() {
    final codecPreference =
        (_isWiFi ? Pref.preferCodecs : Pref.preferCodecsCellular)
            .map((codec) => codec.name.toLowerCase())
            .toList();
    final override = _liveStreamSessionOverride;
    final selected = selectLiveStreamIndices(
      streams: stream,
      protocolPreference: Pref.liveStreamProtocol,
      codecPreference: codecPreference,
      requestedQn: currentQn.value?.code,
      pairOverride: override == null
          ? null
          : (protocol: override[0], format: override[1]),
      codecOverride: override?[2],
    );
    streamIndex = selected.streamIndex;
    formatIndex = selected.formatIndex;
    codecIndex = selected.codecIndex;
  }

  Future<int> selectLiveCdn(CodecItem item, int preferredIndex) {
    if (!Platform.isAndroid) return Future.value(preferredIndex);
    return pickFastestLiveCdn(
      urls: [
        for (var i = 0; i < item.urlInfo.length; i++)
          VideoUtils.getLiveCdnUrl(item, index: i),
      ],
      preferredIndex: preferredIndex,
      trace: liveStartupTrace,
    );
  }

  Future<void> initLiveUrl({
    int streamIndex = 0,
    int formatIndex = 0,
    int codecIndex = 0,
    int liveUrlIndex = 0,
    bool autoCdn = false,
    bool autoFullScreenFlag = false,
  }) async {
    if (_covered || _requests.isClosed) return;
    final request = _requests.begin();
    this.streamIndex = streamIndex;
    this.formatIndex = formatIndex;
    this.codecIndex = codecIndex;

    final streamItem = stream.getOrFirst(streamIndex);
    final formatItem = streamItem.format.getOrFirst(formatIndex);
    final CodecItem item = formatItem.codec.getOrFirst(codecIndex);
    if (liveUrlIndex < 0 || liveUrlIndex >= item.urlInfo.length) {
      liveUrlIndex = 0;
    }
    if (!autoCdn) _preferredUrlIndex = liveUrlIndex;
    acceptQnList = item.acceptQn;
    // 以服务端返回的码率为准
    currentQn.value = item.currentQn;
    final isHls =
        (streamItem.protocolName ?? '').contains('hls') ||
        VideoUtils.getLiveCdnUrl(item, index: liveUrlIndex).contains('.m3u8');
    if (autoCdn && isHls && item.urlInfo.length > 1) {
      liveStartupTrace(
        'cdn.probe.begin preferred=$liveUrlIndex '
        'candidates=${item.urlInfo.length}',
      );
      final selected = await selectLiveCdn(item, liveUrlIndex);
      if (!request.isCurrent) return;
      liveUrlIndex = selected;
      liveStartupTrace('cdn.probe.pick index=$selected');
    }
    this.liveUrlIndex = liveUrlIndex;
    videoUrl = VideoUtils.getLiveCdnUrl(item, index: liveUrlIndex);
    liveStartupTrace(
      'source protocol=${streamItem.protocolName} '
      'format=${formatItem.formatName} codec=${item.codecName} '
      'qn=${item.currentQn.code} urlIndex=$liveUrlIndex '
      'host=${Uri.tryParse(videoUrl!)?.host ?? ''}',
    );
    // 播放器应在起播前挂载，弹幕屏蔽规则可在后台加载。
    isLoaded.value = true;
    await _openLive(request, autoFullScreenFlag: autoFullScreenFlag);
  }

  Future<void> _openLive(
    PlaybackRequest request, {
    bool autoplay = true,
    bool autoFullScreenFlag = false,
  }) => request.open(() async {
    _stopSizeSub();
    liveStartupTrace('player.init.begin');
    final future = playerInit(
      request: request,
      autoplay: autoplay,
      autoFullScreenFlag: autoFullScreenFlag,
    );
    if (future == null) return;
    final watch = Stopwatch()..start();
    await future;
    if (!request.isCurrent) return;
    liveStartupTrace('player.init.reply ${watch.elapsedMilliseconds}ms');
    _startSizeSub();
  });

  Future<void> queryLiveInfoH5() async {
    final res = await LiveHttp.liveRoomInfoH5(roomId: roomId);
    if (_requests.isClosed) return;
    if (res case Success(:final response)) {
      roomInfoH5.value = response;
      title.value = response.roomInfo?.title ?? '';
      watchedShow.value = response.watchedShow?.textLarge;
      if (!_covered) {
        videoPlayerServiceHandler?.onVideoDetailChange(
          response,
          roomId,
          heroTag,
        );
      }
    } else {
      res.toast();
    }
  }

  void _showDialog(String title) {
    showDialog(
      context: Get.context!,
      builder: (_) => AlertDialog(
        title: Text(title),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: Text(
              '关闭',
              style: TextStyle(color: ThemeUtils.theme.colorScheme.outline),
            ),
          ),
          TextButton(
            onPressed: () {
              if (plPlayerController.isDesktopPip) {
                plPlayerController.exitDesktopPip();
              }
              Get
                ..back()
                ..back();
            },
            child: const Text('退出'),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    _requests.close();
    stopService();
    super.onClose();
  }

  // 修改画质
  Future<void>? changeQn(LiveQuality qn) {
    if (currentQn.value == qn) {
      return null;
    }
    currentQn.value = qn;
    return queryLiveUrl();
  }

  void toastNotLogin() {
    SmartDialog.showToast('账号未登录');
  }

  void onSendDanmaku([bool fromEmote = false]) {
    if (kReleaseMode && !isMainLogin) {
      toastNotLogin();
      return;
    }
    getUserMedal();
    Get.key.currentState!.push(
      PublishRoute(
        barrierColor: Colors.transparent,
        pageBuilder: (context, animation, secondaryAnimation) {
          return Theme(
            data: ThemeUtils.darkTheme,
            child: LiveSendDmPanel(
              liveRoomController: this,
              items: savedDanmaku,
              autofocus: !fromEmote,
              panelType: fromEmote ? .emoji : .none,
              onSave: (msg) {
                if (msg.isEmpty) {
                  savedDanmaku?.clear();
                  savedDanmaku = null;
                } else {
                  savedDanmaku = msg.toList();
                }
              },
            ),
          );
        },
        transitionDuration: fromEmote
            ? const Duration(milliseconds: 400)
            : PlatformUtils.isDesktop
            ? const Duration(milliseconds: 350)
            : const Duration(milliseconds: 400),
      ),
    );
  }

  void onAtUser(DanmakuMsg item) {
    savedDanmaku = [
      RichTextItem.fromStart(
        '@${item.name} ',
        rawText: item.extra.mid.toString(),
        type: .at,
        id: item.extra.id.toString(),
      ),
    ];
    onSendDanmaku();
  }

  void reportSC(SuperChatItem item) {
    if (!isMainLogin) {
      toastNotLogin();
      return;
    }
    autoWrapReportDialog(
      Get.context!,
      ReportOptions.liveDanmakuReport,
      withContent: ReportOptions.liveDanmakuReportCheck,
      contentRequired: ReportOptions.liveDanmakuReportCheck,
      (reasonType, reasonDesc, banUid) {
        return LiveHttp.superChatReport(
          id: item.id,
          roomId: roomId,
          uid: item.uid,
          msg: item.message,
          reason: ReportOptions.liveDanmakuReport['']![reasonType]!,
          ts: item.ts,
          token: item.token,
        );
      },
    );
  }

  void toggleDanmaku() {
    final newVal = !plPlayerController.enableShowLiveDanmaku.rawValue;
    plPlayerController.enableShowLiveDanmaku.value = newVal;
    if (!plPlayerController.tempPlayerConf) {
      GStorage.setting.put(
        SettingBoxKey.enableShowLiveDanmaku,
        newVal,
      );
    }
  }
}
