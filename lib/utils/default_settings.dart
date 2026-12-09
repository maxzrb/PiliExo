import 'package:PiliPlus/plugin/pl_player/models/audio_output_type.dart';
import 'package:PiliPlus/router/predictive_back_transition.dart';
import 'package:PiliPlus/utils/live_stream_protocol.dart';

/// 用户确认的默认设置。仅在设置键不存在时写入，不覆盖已有用户选择。
Map<String, Object?> createDefaultSettingValues() => {
  'CDNService': 'ali',
  'antiGoodsDyn': true,
  'antiGoodsReply': true,
  'appRcmd': false,
  'appRcmdRatio': 50,
  'audioNormalization': '1',
  'audioOutput': AudioOutput.defaultValue,
  'bluetoothLatencyCompensation': false,
  'bluetoothLatencyCodec': 'auto',
  'bluetoothLatencyTrimMs': 0,
  'autoPlayEnable': true,
  'autoUpdate': true,
  'autosync': '30',
  'biliSendCommAntifraud': true,
  'blockAtOnlyReply': false,
  'bufferSize': 16.0,
  'continuePlayInBackground': false,
  'danmakuBlockType': <int>[],
  'danmakuDuration': 7.0,
  'danmakuFixedV': false,
  'danmakuFontScale': 0.75,
  'danmakuFontScaleFS': 0.78,
  'danmakuLineHeight': 1.6,
  'danmakuMassiveMode': false,
  'danmakuOpacity': 1.0,
  'danmakuShowArea': 0.2,
  'danmakuStatic2Scroll': false,
  'danmakuStaticDuration': 4.0,
  'danmakuWeight': 1,
  'defaultAudioQa': 30251,
  'defaultAudioQaCellular': 30251,
  'defaultVideoQa': 129,
  'defaultVideoQaCellular': 129,
  'disableAudioCDN': true,
  'disableLikeMsg': true,
  'enableAudioFocus': true,
  'enableCommAntifraud': true,
  'enableCreateDynAntifraud': true,
  'enableHA': true,
  'enableMedia3Hdr': false,
  'enableMpvHdr': true,
  'hdrPlaybackRoute': 'mpv-native',
  'enableOnlineTotal': true,
  'enableQuickDouble': false,
  'enableSearchWord': true,
  'enableShowDanmaku': true,
  'enableSlideFS': true,
  'enableSponsorBlock': true,
  'floatingNavBar': true,
  'fontWeight': 5,
  'frostedSurfaceStyle': 1,
  'fullScreenGestureReverse': true,
  'fullScreenMode': 0,
  'hideTabBar': false,
  'horizontalScreen': true,
  'isPureBlackTheme': false,
  'keepLastFrame': true,
  'liveQuality': 10000,
  'liveQualityCellular': 10000,
  'liveStreamProtocol': LiveStreamProtocol.auto,
  'mainTabBarView': true,
  'mergeDanmaku': true,
  'minLikeRatioForRecommend': 1,
  'msgUnReadTypeV2': <int>[0, 1, 2, 4],
  'openInBrowser': true,
  'pageTransition': 15,
  'predictiveBackEnabled': true,
  'predictiveBackStyle': defaultPredictiveBackStyle.index,
  'predictiveBackSlidePercent': defaultPredictiveBackSlidePercent,
  'predictiveBackScalePercent': defaultPredictiveBackScalePercent,
  'pgcSkipType': 3,
  'pipNoDanmaku': true,
  'preInitPlayer': true,
  'preferCodecs': <String>['HEVC', 'DVH1', 'AV1', 'AVC'],
  'preferCodecsCellular': <String>['HEVC', 'DVH1', 'AV1', 'AVC'],
  'showDmChart': true,
  'showFSActionItem': false,
  'slideDismissReplyPage': false,
  'strokeWidth': 1.5,
  'subtitleBgOpaticy': 0.67,
  'subtitleFontScale': 0.9,
  'subtitleFontScaleFS': 1.25,
  'subtitleFontWeight': 5,
  'subtitlePaddingB': 24,
  'subtitlePaddingH': 24,
  'subtitleStrokeWidth': 2.0,
  'themeMode': 2,
  'useRelativeSlide': false,
  'useSideBar': false,
  'volumeSlideFeedbackStep': 3,
};

Map<String, Object?> createDefaultVideoValues() => {'cacheVideoFit': 1};

/// 返回新增的键数量；已有值保持不变。
int applyMissingDefaultValues(
  Map<String, Object?> defaults, {
  required bool Function(String key) containsKey,
  required void Function(String key, Object? value) setValue,
}) {
  var added = 0;
  for (final entry in defaults.entries) {
    if (containsKey(entry.key)) continue;
    setValue(entry.key, entry.value);
    added++;
  }
  return added;
}
