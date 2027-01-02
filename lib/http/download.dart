import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/video.dart';
import 'package:PiliPlus/models/common/account_type.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
import 'package:PiliPlus/models/video/play/url.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models_new/download/bili_download_media_file_info.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:collection/collection.dart';

abstract final class DownloadHttp {
  static const String referer = "https://www.bilibili.com/";
  static const String userAgent = "Bilibili Freedoooooom/MarkII";

  static Type2File _trackFile(BaseItem item, {required bool isAudio}) =>
      Type2File(
        id: item.id!,
        baseUrl: VideoUtils.getCdnUrl(
          item.playUrls.where((s) => s.isNotEmpty),
          isAudio: isAudio,
        ),
        bandwidth: item.bandWidth ?? 0,
        codecid: item.codecid ?? 0,
        size: 0,
        md5: '',
        noRexcode: false,
        frameRate: item.frameRate ?? '',
        width: item.width ?? 1,
        height: item.height ?? 1,
        dashDrmType: 0,
      );

  static Future<BiliDownloadMediaInfo> getVideoUrl({
    required BiliDownloadEntryInfo entry,
    SourceInfo? source,
    PageInfo? pageData,
    EpInfo? ep,
  }) async {
    final isLogin = Accounts.get(AccountType.video).isLogin;
    final res = await VideoHttp.videoUrl(
      avid: entry.avid,
      bvid: entry.bvid,
      cid: entry.cid,
      seasonId: entry.seasonId,
      epid: ep?.episodeId,
      qn: entry.preferedVideoQuality,
      tryLook: !isLogin && Pref.p1080,
      videoType: switch (ep?.from) {
        'pugv' => VideoType.pugv,
        != null when isLogin => VideoType.pgc,
        _ => VideoType.ugc,
      },
      voiceBalance: true,
    );
    if (res case Success(:final response)) {
      final dash = response.dash;

      // segments
      if (ep != null) entry.segments = response.clipInfoList;
      // volume
      entry.volume = response.volume;

      if (dash != null) {
        final audio = dash.audio
            ?.where((track) => track.playUrls.any((url) => url.isNotEmpty))
            .toList();
        Type2File? audioFile;
        if (audio != null && audio.isNotEmpty) {
          final selected = VideoUtils.findTargetAudio(
            audio,
            entry.audioQuality ??
                entry.preferedAudioQuality ??
                Pref.downloadAudioQa,
          );
          audioFile = _trackFile(selected, isAudio: true);
          entry.hasDashAudio = true;
        }

        final video = <Type2File>[];
        if (entry.audioOnly) {
          if (audioFile == null) throw DownloadStatus.noAudioFile;
          // 同档音质也可能切换配音，续传只比较实际选中的资源名，忽略 CDN 和签名。
          final name = Uri.tryParse(audioFile.baseUrl)?.pathSegments.lastOrNull;
          if ((entry.audioQuality != null &&
                  entry.audioQuality != audioFile.id) ||
              (entry.audioFileName != null && entry.audioFileName != name)) {
            throw DownloadStatus.noAudioFile;
          }
          entry
            ..typeTag = 'audio-${audioFile.id}'
            ..audioQuality = audioFile.id
            ..audioFileName = name != null && name.endsWith('.m4s')
                ? name
                : null;
        } else {
          final (
            targetQuality,
            targetFormat,
            _,
            videoDash,
          ) = VideoUtils.findTargetVideo(
            dash.video!,
            entry.preferedVideoQuality,
            response.acceptQuality,
            response.supportFormats,
            Pref.preferCodecs,
          );
          entry
            ..typeTag = targetQuality.toString()
            ..videoQuality = targetQuality
            ..preferedVideoQuality = targetQuality
            ..qualityPithyDescription =
                targetFormat.displayDesc ??
                VideoQuality.fromCode(targetQuality).shortDesc;
          video.add(_trackFile(videoDash, isAudio: false));
        }
        return Type2(
          duration: dash.duration ?? entry.totalTimeMilli ~/ 1000,
          video: video,
          audio: audioFile == null ? null : [audioFile],
          referer: referer,
          userAgent: userAgent,
        );
      } else {
        if (entry.audioOnly) throw DownloadStatus.noAudioFile;
        final first = response.durl!.first;
        final List<Type1Segment> segmentList = [
          Type1Segment(
            backupUrls: [],
            bytes: first.size ?? 0,
            duration: first.length ?? 0,
            md5: '',
            metaUrl: '',
            order: first.order ?? 0,
            url: VideoUtils.getCdnUrl(first.playUrls),
          ),
        ];
        final FormatItem? formatItem = response.supportFormats
            ?.firstWhereOrNull((e) => e.quality == response.quality);
        final String description =
            formatItem?.displayDesc ?? VideoQuality.clear480.shortDesc;
        final int targetVideoQa =
            formatItem?.quality ?? VideoQuality.clear480.code;

        entry
          ..mediaType = 1
          ..typeTag = targetVideoQa.toString()
          ..videoQuality = targetVideoQa
          ..preferedVideoQuality = targetVideoQa
          ..qualityPithyDescription = description;

        final List<Type1PlayerCodecConfig> playerCodecConfigList = [
          Type1PlayerCodecConfig(
            player: "IJK_PLAYER",
            useIjkMediaCodec: false,
          ),
          Type1PlayerCodecConfig(
            player: "ANDROID_PLAYER",
            useIjkMediaCodec: false,
          ),
        ];

        return Type1(
          from: pageData?.from ?? ep?.from,
          quality: entry.preferedVideoQuality,
          typeTag: entry.typeTag,
          description: description,
          playerCodecConfigList: playerCodecConfigList,
          segmentList: segmentList,
          parseTimestampMilli: 0,
          availablePeriodMilli: 0,
          isDownloaded: false,
          isResolved: true,
          timeLength: 0,
          marlinToken: '',
          videoCodecId: 0,
          videoProject: true,
          format: response.format!,
          playerError: 0,
          needVip: false,
          needLogin: false,
          intact: false,
          referer: referer,
          userAgent: userAgent,
        );
      }
    } else {
      throw res.toString();
    }
  }
}
