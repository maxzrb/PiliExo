import 'package:PiliPlus/utils/path_utils.dart';
import 'package:path/path.dart' as path;

enum AudioTrackSwitchResult { unavailable, failed, switched }

sealed class DataSource {
  final String videoSource;
  final String? audioSource;
  final int? videoBitrate;
  final int? audioBitrate;
  final String? videoFrameRate;

  DataSource({
    required this.videoSource,
    required this.audioSource,
    this.videoBitrate,
    this.audioBitrate,
    this.videoFrameRate,
  });
}

/// 当前音轨的节点列表和刷新签名的入口。只供 Android mpv 分轨点播使用。
typedef MpvAudioSource = ({
  List<String> urls,
  Future<List<String>> Function() refresh,
});

class NetworkSource extends DataSource {
  final MpvAudioSource? mpvAudio;
  final bool hdrCompatibility;
  final String? videoCodecString;
  final String? audioCodecString;
  final String? videoMimeType;
  final String? audioMimeType;

  NetworkSource({
    this.hdrCompatibility = false,
    this.mpvAudio,
    this.videoCodecString,
    this.audioCodecString,
    this.videoMimeType,
    this.audioMimeType,
    required super.videoSource,
    required super.audioSource,
    super.videoBitrate,
    super.audioBitrate,
    super.videoFrameRate,
  });

  NetworkSource withAudioTrack(
    HdrTrackSource track, {
    MpvAudioSource? mpvAudio,
  }) => NetworkSource(
    mpvAudio: mpvAudio,
    hdrCompatibility: hdrCompatibility,
    videoSource: videoSource,
    videoBitrate: videoBitrate,
    videoFrameRate: videoFrameRate,
    videoCodecString: videoCodecString,
    videoMimeType: videoMimeType,
    audioSource: track.urls.first,
    audioBitrate: track.bitrate,
    audioCodecString: track.codecs,
    audioMimeType: track.mimeType,
  );
}

/// Media3 使用的单条 DASH fMP4 轨道。
///
/// URL 顺序由 Dart 侧按照当前 CDN 设置排列，原生侧会在请求失败时继续尝试
/// 后续地址，并从上次读取位置恢复 Range 请求。
class HdrTrackSource {
  final List<String> urls;
  final String? mimeType;
  final String? codecs;
  final int? width;
  final int? height;
  final String? frameRate;
  final int? bitrate;

  HdrTrackSource({
    required Iterable<String> urls,
    this.mimeType,
    this.codecs,
    this.width,
    this.height,
    this.frameRate,
    this.bitrate,
  }) : urls = urls.where((url) => url.isNotEmpty).toSet().toList() {
    if (this.urls.isEmpty) {
      throw ArgumentError('HDR 轨道至少需要一个 URL');
    }
  }

  Map<String, Object?> toJson() => {
    'urls': urls,
    if (mimeType != null) 'mimeType': mimeType,
    if (codecs != null) 'codecs': codecs,
    if (width != null) 'width': width,
    if (height != null) 'height': height,
    if (frameRate != null) 'frameRate': frameRate,
    if (bitrate != null) 'bitrate': bitrate,
  };
}

/// Media3 应用层 fallback 使用的视频 Representation。
///
/// 列表由 Dart 侧按“当前清晰度同分辨率 codec → 更低分辨率”排序，原生会在
/// Media3 明确报告视频解码/格式错误后按顺序尝试，不能把设备能力预判混入这里。
class HdrVideoRepresentation {
  HdrVideoRepresentation({
    required this.id,
    required this.qualityCode,
    required this.track,
  });

  final String id;
  final int qualityCode;
  final HdrTrackSource track;

  Map<String, Object?> toJson() => {
    'id': id,
    'qualityCode': qualityCode,
    ...track.toJson(),
  };
}

/// 在线 HDR 视频的完整播放源。
///
/// 该类型只由在线 UGC/PGC 播放页创建；直播、下载文件和普通 SDR 仍然使用
/// [NetworkSource] 或 [FileSource]，从而确保现有 mpv 路径不受影响。
class HdrNetworkSource extends NetworkSource {
  final bool useMpvHdr;
  final int qualityCode;
  final HdrTrackSource video;
  final HdrTrackSource? audio;
  final Map<String, String> headers;
  final List<HdrVideoRepresentation> videoRepresentations;

  HdrNetworkSource({
    this.useMpvHdr = false,
    super.mpvAudio,
    required this.qualityCode,
    required this.video,
    this.audio,
    this.headers = const {},
    Iterable<HdrVideoRepresentation>? videoRepresentations,
  }) : videoRepresentations = List.unmodifiable(
         (videoRepresentations == null || videoRepresentations.isEmpty)
             ? [
                 HdrVideoRepresentation(
                   id: 'primary',
                   qualityCode: qualityCode,
                   track: video,
                 ),
               ]
             : videoRepresentations,
       ),
       super(
         videoSource: video.urls.first,
         audioSource: audio?.urls.first,
         videoBitrate: video.bitrate,
         audioBitrate: audio?.bitrate,
         videoFrameRate: video.frameRate,
         videoCodecString: video.codecs,
         audioCodecString: audio?.codecs,
         videoMimeType: video.mimeType,
         audioMimeType: audio?.mimeType,
       );

  @override
  HdrNetworkSource withAudioTrack(
    HdrTrackSource track, {
    MpvAudioSource? mpvAudio,
  }) => HdrNetworkSource(
    mpvAudio: mpvAudio,
    useMpvHdr: useMpvHdr,
    qualityCode: qualityCode,
    video: video,
    videoRepresentations: videoRepresentations,
    audio: track,
    headers: headers,
  );
}

/// HDR 后端选择规则，保持平台和播放类型判断集中在一个无副作用接口中。
abstract final class HdrPlaybackPolicy {
  static const supportedQualityCodes = {125, 126, 129};

  static bool shouldUseMedia3({
    required bool isAndroid,
    required bool isLive,
    required bool isFile,
    required bool enabled,
    required int qualityCode,
  }) =>
      isAndroid &&
      !isLive &&
      !isFile &&
      enabled &&
      supportedQualityCodes.contains(qualityCode);
}

/// 播放页是否可以挂载统一播放器视图的判断。
abstract final class VideoOutputPolicy {
  static bool shouldBuildPlayer({
    required bool videoState,
    required bool autoPlay,
    required bool outputReady,
    required bool isMedia3Hdr,
  }) => videoState && autoPlay && (outputReady || isMedia3Hdr);
}

class FileSource extends DataSource {
  final String dir;
  final bool isMp4;

  FileSource({
    required this.dir,
    required this.isMp4,
    required bool hasDashAudio,
    required String typeTag,
  }) : super(
         videoSource: path.join(
           dir,
           typeTag,
           isMp4 ? PathUtils.videoNameType1 : PathUtils.videoNameType2,
         ),
         audioSource: isMp4 || !hasDashAudio
             ? null
             : path.join(dir, typeTag, PathUtils.audioNameType2),
       );
}
