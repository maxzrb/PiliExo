import 'package:collection/collection.dart';
import 'package:PiliPlus/utils/audio_track_selector.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/common/video/cdn_type.dart';
import 'package:PiliPlus/models/common/video/video_decode_type.dart';
import 'package:PiliPlus/models/video/play/url.dart'
    show AudioItem, VideoItem, FormatItem, PlayUrlModel;
import 'package:PiliPlus/models_new/live/live_room_play_info/codec.dart';
import 'package:PiliPlus/utils/extension/iterable_ext.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:flutter/foundation.dart' show kDebugMode, debugPrint;

abstract final class VideoUtils {
  static CDNService cdnService = Pref.defaultCDNService;
  static String? customCdnHost = normalizeCdnHost(Pref.customVideoCdnHost);
  static String? liveCdnUrl = Pref.liveCdnUrl;
  static bool disableAudioCDN = Pref.disableAudioCDN;

  static const _proxyTf = 'proxy-tf-all-ws.bilivideo.com';

  static final _mirrorRegex = RegExp(
    r'^https?://(?:upos-\w+-(?!302)\w+|(?:upos|proxy)-tf-[^/]+)\.(?:bilivideo|akamaized)\.(?:com|net)(?::\d{1,5})?/upgcxcode',
  );

  static final _mirrorHostRegex = RegExp(
    r'^(?:upos-\w+-(?!302)\w+|(?:upos|proxy)-tf-[^/]+)\.(?:bilivideo|akamaized)\.(?:com|net)$',
  );

  static final _mCdnTfRegex = RegExp(
    r'^https?://(?:(?:(?:\d{1,3}\.){3}\d{1,3}|[^/]+\.mcdn\.bilivideo\.(?:com|cn|net))(?:\:\d{1,5})?/v\d/resource)',
  );

  /// PCDN 中转地址带自己的端口，改写到普通镜像时必须回到 HTTPS 默认端口，
  /// 否则会拼出不存在的“镜像域名:4483/8082”。
  static Uri _withMirrorHost(Uri uri, String host) =>
      uri.replace(scheme: 'https', host: host, port: 443);

  static String get cdnDescription =>
      customCdnHost == null ? cdnService.desc : customCdnHost!;

  static Future<void> setCdnSelection(VideoCdnSelection selection) async {
    await GStorage.setting.putAll({
      SettingBoxKey.CDNService: selection.service.name,
      SettingBoxKey.customVideoCdnHost: selection.host,
    });
    cdnService = selection.service;
    customCdnHost = selection.host;
  }

  static final _dnsLabel = RegExp(r'^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$');

  static String? normalizeCdnHost(String? value) {
    final input = value?.trim();
    if (input == null || input.isEmpty) return null;
    final isUrl = input.contains('://');
    final uri = Uri.tryParse(isUrl ? input : 'https://$input');
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.userInfo.isNotEmpty ||
        uri.hasPort ||
        (!isUrl && (uri.path.isNotEmpty || uri.hasQuery || uri.hasFragment))) {
      return null;
    }
    final host = uri.host.toLowerCase();
    final labels = host.split('.');
    return labels.length > 1 && labels.every(_dnsLabel.hasMatch) ? host : null;
  }

  // 边缘专用路径及缺少声明参数的地址只保留原址，换域名会破坏签名。
  static bool _canRewriteMirror(Uri uri) {
    if (!uri.path.startsWith('/upgcxcode/')) return false;
    final params = uri.queryParameters;
    final required = params['uparams'];
    if (required == null || required.isEmpty) return true;
    for (final field in required.split(',')) {
      final key = field.trim();
      if (key.isNotEmpty && (params[key]?.isEmpty ?? true)) return false;
    }
    return true;
  }

  static String? _pickCustomCdn(Iterable<String> urls, String host) {
    String? preferred;
    String? backup;
    for (final url in urls) {
      final uri = Uri.tryParse(url);
      if (uri == null ||
          (uri.scheme != 'http' && uri.scheme != 'https') ||
          !uri.path.startsWith('/upgcxcode/')) {
        continue;
      }
      if (uri.host == host) return url;
      if (!_canRewriteMirror(uri) ||
          uri.host == CDNService.akamai.host ||
          !(uri.host.endsWith('.bilivideo.com') ||
              uri.host.endsWith('.bilivideo.cn'))) {
        continue;
      }
      if (_mirrorRegex.hasMatch(url) && uri.queryParameters['os'] != 'mcdn') {
        preferred ??= url;
      }
      backup ??= url;
    }
    final source = preferred ?? backup;
    if (source == null) return null;
    return _replaceOrigin(source, host);
  }

  // 只替换来源，保留签名路径和查询串的原始转义形式。
  static String _replaceOrigin(String source, String host) {
    final pathStart = source.indexOf('/', source.indexOf('://') + 3);
    return Uri(scheme: 'https', host: host).origin +
        source.substring(pathStart);
  }

  static bool isAkamaiUrl(String url) =>
      Uri.tryParse(url)?.host == CDNService.akamai.host;

  /// Akamai 节点拒绝开放式 Range 请求（如 bytes=0- 或不带 Range 返回 403），
  /// 需要让 FFmpeg 使用有界分段请求；该选项对同一条目所有轨道生效，
  /// 因此仅在实际使用的轨道全部为 Akamai 地址时启用。
  static bool needsAkamaiBoundedRange(
    String videoSource,
    String? audioSource, {
    bool onlyAudio = false,
  }) {
    final useAudioOnly =
        onlyAudio && audioSource != null && audioSource.isNotEmpty;
    final video = useAudioOnly ? audioSource : videoSource;
    final audio = useAudioOnly ? null : audioSource;
    if (!isAkamaiUrl(video)) return false;
    return audio == null || audio.isEmpty || isAkamaiUrl(audio);
  }

  static String getCdnUrl(
    Iterable<String> urls, {
    CDNService? defaultCDNService,
    String? customHost,
    bool isAudio = false,
  }) {
    customHost ??= defaultCDNService == null ? customCdnHost : null;
    if (customHost != null && !(isAudio && disableAudioCDN)) {
      final chosenUrl = _pickCustomCdn(urls, customHost);
      if (chosenUrl != null) return chosenUrl;
    }
    defaultCDNService ??= cdnService;

    if (defaultCDNService == CDNService.baseUrl) {
      return urls.first;
    }

    if (defaultCDNService == CDNService.akamai &&
        !(isAudio && disableAudioCDN)) {
      // Akamai签名绑定原地址，必须保留接口提供的完整URL及编码查询串。
      return urls.firstWhere(
        (url) => Uri.tryParse(url)?.host == CDNService.akamai.host,
        orElse: () => urls.first,
      );
    }

    final keepOriginal =
        defaultCDNService == CDNService.backupUrl ||
        (isAudio && disableAudioCDN);
    String? mcdnTf;
    String? portMirror;
    String? relayUpgcxcode;

    String last = '';
    for (final url in urls) {
      last = url;
      if (_mirrorRegex.hasMatch(url)) {
        final uri = Uri.tryParse(url);
        if (uri == null || (!keepOriginal && !_canRewriteMirror(uri))) continue;
        if (uri.queryParameters['os'] == 'mcdn') {
          // upos-sz-mirrorcoso1.bilivideo.com os=mcdn
          relayUpgcxcode = url;
        } else if (uri.hasPort) {
          // 普通镜像优先于中转，但仍优先选择无需修正端口的原始地址。
          portMirror ??= _replaceOrigin(
            url,
            keepOriginal
                ? uri.host
                : defaultCDNService.host ?? CDNService.ali.host!,
          );
        } else {
          if (keepOriginal) return url;
          return _withMirrorHost(
            uri,
            defaultCDNService.host ?? CDNService.ali.host!,
          ).toString();
        }
        continue;
      }

      if (_mCdnTfRegex.hasMatch(url)) {
        mcdnTf = url;
        continue;
      }

      // upos-\w*-302.* & bcache & mcdn host but upgcxcode path
      if (url.contains('/upgcxcode/')) {
        final uri = Uri.tryParse(url);
        if (uri != null && (keepOriginal || _canRewriteMirror(uri))) {
          relayUpgcxcode = url;
        }
        continue;
      }

      // may be deprecated
      if (url.contains('szbdyd.com')) {
        final uri = Uri.parse(url);
        final hostname =
            uri.queryParameters['xy_usource'] ?? defaultCDNService.host;
        return uri
            .replace(scheme: 'https', host: hostname, port: 443)
            .toString();
      }

      if (kDebugMode) {
        debugPrint('unknown cdn type: $url');
      }
    }

    if (portMirror != null) return portMirror;
    if (relayUpgcxcode != null) {
      final uri = Uri.parse(relayUpgcxcode);
      if (keepOriginal) {
        // 没有普通镜像时保留接口下发的原始签名地址；仅修正镜像域名的非默认端口。
        return _mirrorHostRegex.hasMatch(uri.host)
            ? _withMirrorHost(uri, uri.host).toString()
            : relayUpgcxcode;
      }
      return _withMirrorHost(
        uri,
        defaultCDNService.host ?? CDNService.ali.host!,
      ).toString();
    }
    return mcdnTf == null
        ? last
        : Uri(
            scheme: 'https',
            host: _proxyTf,
            queryParameters: {'url': mcdnTf},
          ).toString();
  }

  /// 返回按当前 CDN 设置排序的完整候选 URL 列表。
  ///
  /// Media3 和 Android mpv 分轨音频保留备用地址，以便在 403、5xx
  /// 或读取中断时从相同字节位置续传。
  static List<String> getCdnUrls(
    Iterable<String> urls, {
    CDNService? defaultCDNService,
    bool isAudio = false,
  }) {
    final source = urls.where((url) => url.isNotEmpty).toList();
    if (source.isEmpty) return const [];
    final result = <String>[
      getCdnUrl(
        source,
        defaultCDNService: defaultCDNService,
        isAudio: isAudio,
      ),
    ];
    for (final url in source) {
      final transformed = getCdnUrl(
        [url],
        defaultCDNService: defaultCDNService,
        isAudio: isAudio,
      );
      if (!result.contains(transformed)) result.add(transformed);
      if (!result.contains(url)) result.add(url);
    }
    return result;
  }

  /// 字节续传必须命中原音轨。刷新签名不能沿用默认选轨的降级规则。
  static List<String> refreshedAudioUrls(
    PlayUrlModel? response,
    AudioItem current,
    String language,
  ) {
    if (response == null ||
        (response.curLanguage ?? '') != language ||
        current.id == null) {
      return const [];
    }
    Set<String> files(AudioItem item) => {
      for (final url in item.playUrls)
        if (Uri.tryParse(url)?.pathSegments.lastOrNull case final name?
            when name.endsWith('.m4s'))
          name,
    };

    final original = files(current);
    for (final item in response.dash?.audio ?? const <AudioItem>[]) {
      if (item.id != current.id ||
          item.codecs != current.codecs ||
          item.playUrls.isEmpty) {
        continue;
      }
      final refreshed = files(item);
      if (original.isNotEmpty &&
          refreshed.isNotEmpty &&
          !refreshed.any(original.contains)) {
        continue;
      }
      return getCdnUrls(item.playUrls, isAudio: true);
    }
    return const [];
  }

  static String getLiveCdnUrl(CodecItem e, {int index = 0}) {
    final urlInfo = e.urlInfo.getOrFirst(index);
    return (liveCdnUrl ?? urlInfo.host) + e.baseUrl + urlInfo.extra;
  }

  static VideoDecodeFormatType selectCodec(
    Iterable<String> codecs,
    List<VideoDecodeFormatType> preferCodecs,
  ) {
    if (preferCodecs.isNotEmpty) {
      int bestIndex = preferCodecs.length;
      for (final e in codecs) {
        for (int i = 0; i < bestIndex; i++) {
          if (preferCodecs[i].codes.any(e.startsWith)) {
            bestIndex = i;
            if (bestIndex == 0) {
              return preferCodecs[0];
            }
            break;
          }
        }
      }
      if (bestIndex < preferCodecs.length) {
        return preferCodecs[bestIndex];
      }
    }
    for (final codec in codecs) {
      for (final value in VideoDecodeFormatType.values) {
        if (value.codes.any(codec.startsWith)) return value;
      }
    }
    return preferCodecs.firstOrNull ?? VideoDecodeFormatType.AVC;
  }

  /// 从实际轨道按设置页顺序选择，画质编号本身不表示质量高低。
  static int _findAvailableVideoQuality(
    List<VideoItem> videoList,
    List<int>? acceptQuality,
    int preferQuality,
  ) {
    final available = videoList.map((e) => e.quality.code).toSet();
    const qualities = VideoQuality.values;
    final preferredIndex = qualities.indexWhere((e) => e.code == preferQuality);
    if (preferredIndex >= 0) {
      for (var i = preferredIndex; i < qualities.length; i++) {
        if (available.contains(qualities[i].code)) return qualities[i].code;
      }
    } else if (available.contains(preferQuality)) {
      return preferQuality;
    }
    for (final quality in qualities) {
      if (available.contains(quality.code)) return quality.code;
    }
    return videoList.first.quality.code;
  }

  static (
    int targetQuality,
    FormatItem targetFormat,
    VideoDecodeFormatType targetDecode,
    VideoItem targetVideo,
  )
  findTargetVideo(
    List<VideoItem> videoList,
    int preferQuality,
    List<int>? acceptQuality,
    List<FormatItem>? supportFormats,
    List<VideoDecodeFormatType> preferCodecs,
  ) {
    if (videoList.isEmpty) throw StateError('没有可用视频轨道');

    final targetQuality = _findAvailableVideoQuality(
      videoList,
      acceptQuality,
      preferQuality,
    );

    final targetQaVideoList = videoList
        .where((e) => e.quality.code == targetQuality)
        .toList();
    final targetFormat =
        supportFormats?.firstWhereOrNull((e) => e.quality == targetQuality) ??
        FormatItem(
          quality: targetQuality,
          codecs: targetQaVideoList
              .map((e) => e.codecs)
              .whereType<String>()
              .toList(),
        );
    final codecs = targetFormat.codecs?.where((e) => e.isNotEmpty).toList();
    final targetDecode = VideoUtils.selectCodec(
      codecs != null && codecs.isNotEmpty
          ? codecs
          : targetQaVideoList.map((e) => e.codecs).whereType<String>(),
      preferCodecs,
    );

    final targetVideo = targetQaVideoList.firstWhere(
      (e) => e.codecs != null && targetDecode.codes.any(e.codecs!.startsWith),
      orElse: () => targetQaVideoList.first,
    );

    return (targetVideo.quality.code, targetFormat, targetDecode, targetVideo);
  }

  static AudioItem findTargetAudio(
    List<AudioItem> audioList,
    int preferQuality,
  ) {
    return AudioTrackSelector.select(
      tracks: audioList,
      preferredId: preferQuality,
      idOf: (track) => track.id,
    );
  }
}
