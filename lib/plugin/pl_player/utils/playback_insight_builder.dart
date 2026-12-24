import 'package:PiliPlus/plugin/pl_player/backends/media3_hdr.dart';
import 'package:PiliPlus/plugin/pl_player/backends/mpv_hdr.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:PiliPlus/plugin/pl_player/models/playback_insight.dart';
import 'package:PiliPlus/plugin/pl_player/models/playback_telemetry.dart';
import 'package:PiliPlus/plugin/pl_player/utils/decoder_operating_rate.dart';
import 'package:PiliPlus/plugin/pl_player/utils/media_bitrate.dart';
import 'package:PiliPlus/plugin/pl_player/utils/mpv_runtime_metrics.dart';
import 'package:media_kit/media_kit.dart';

/// 这里只读取后端缓存，不触发原生查询或通知。
PlaybackInsightSnapshot media3Snapshot({
  required HdrMedia3Controller hdr,
  required DataSource source,
  required PlaybackTelemetry current,
  required num? bitrate,
}) {
  final bufferedMs = (hdr.bufferedPosition - hdr.position).inMilliseconds.clamp(
    0,
    1 << 62,
  );
  final telemetry = current.copyWith(
    engine: current.engine.isEmpty ? 'Media3 原生 HDR' : null,
    quality: current.quality.isEmpty && source is HdrNetworkSource
        ? '${source.qualityCode}'
        : null,
    resolution: current.resolution.isEmpty
        ? formatResolution(hdr.width, hdr.height)
        : null,
    videoBitrate: current.videoBitrate.isEmpty && source.videoBitrate != null
        ? formatBitrate(source.videoBitrate)
        : null,
    audioBitrate: current.audioBitrate.isEmpty && source.audioBitrate != null
        ? formatBitrate(source.audioBitrate)
        : null,
    bandwidthEstimate: formatBitrate(bitrate),
    cdnHost: current.cdnHost.isEmpty ? mediaHost(source.videoSource) : null,
    cdnUri: current.cdnUri.isEmpty ? source.videoSource : null,
  );
  return PlaybackInsightSnapshot.fromTelemetry(
    telemetry,
    positionMs: hdr.position.inMilliseconds,
    durationMs: hdr.duration.inMilliseconds,
    forwardBufferMs: bufferedMs,
    speed: hdr.speed,
    isPlaying: hdr.isPlaying,
    playWhenReady: hdr.playWhenReady,
    isBuffering: hdr.isBuffering,
    firstFrame: hdr.firstFrameRendered,
  );
}

PlaybackInsightSnapshot mpvSnapshot({
  required PlayerState state,
  required DataSource source,
  required bool audioOnly,
  required bool nativeOutput,
  required MpvHdrController? hdr,
  required MpvRuntimeMetrics? metrics,
  required num? bitrate,
}) {
  final videoTrack = state.track.video;
  final audioTrack = state.track.audio;
  final videoParams = state.videoParams;
  final audioParams = state.audioParams;
  final networkSource = source is NetworkSource ? source : null;
  final declaredVideo = audioOnly ? null : networkSource;
  final videoBitrate = formatBitrate(
    MediaBitrate.preferDeclared(source.videoBitrate, videoTrack.bitrate),
  );
  final audioBitrate = formatBitrate(
    MediaBitrate.preferDeclared(source.audioBitrate, audioTrack.bitrate),
  );
  final audioChannelLayout =
      <String?>[
        audioParams.hrChannels,
        audioParams.channels,
        audioTrack.channels,
      ].firstWhere(
        (value) => value?.isNotEmpty == true,
        orElse: () => null,
      );
  final colorParts = [
    videoParams.primaries,
    videoParams.gamma,
    videoParams.pixelformat,
  ].whereType<String>().where((value) => value.isNotEmpty).toList();
  final telemetry = PlaybackTelemetry(
    engine: nativeOutput
        ? (hdr?.diagnostics.value['hdrActive'] == true
              ? 'mpv 原生 HDR'
              : 'mpv 原生输出')
        : 'mpv 兼容播放器',
    videoCodecString: declaredVideo?.videoCodecString ?? '',
    videoMimeType: declaredVideo?.videoMimeType ?? '',
    audioCodecString: networkSource?.audioCodecString ?? '',
    audioMimeType: networkSource?.audioMimeType ?? '',
    dolbyVisionProfile: hdr?.detectedDolbyVisionProfile?.toString() ?? '',
    hdrType: hdr?.hdrType ?? '',
    droppedFramesAvailable: metrics?.droppedFramesAvailable ?? false,
    droppedFrames: metrics?.droppedFrames ?? 0,
    recentDroppedFrames: metrics?.recentDroppedFrames ?? 0,
    resolution: formatResolution(state.width, state.height),
    videoCodec: metrics?.videoCodec ?? videoTrack.codec ?? '',
    videoColor: colorParts.join(' / '),
    frameRate: formatFrameRate(
      DecoderOperatingRate.resolveFrameRate(
        measured: metrics?.videoFrameRate,
        selectedTrack: videoTrack.fps,
        declared: audioOnly ? null : source.videoFrameRate,
      ),
    ),
    videoDecoder: metrics?.videoDecoder ?? videoTrack.decoder ?? '',
    videoDecoderType:
        hdr?.decoderType ??
        (videoParams.hwPixelformat?.isNotEmpty == true ? '硬解' : ''),
    videoBitrate: videoBitrate,
    audioCodec: metrics?.audioCodec ?? audioTrack.codec ?? '',
    audioSampleRate: formatSampleRate(
      audioParams.sampleRate ?? audioTrack.samplerate,
    ),
    audioChannelCount: formatChannelCount(
      audioParams.channelCount ?? audioTrack.channelscount,
    ),
    audioChannelLayout: audioChannelLayout ?? '',
    audioDecoder: metrics?.audioDecoder ?? audioTrack.decoder ?? '',
    audioBitrate: audioBitrate,
    cdnHost: mediaHost(source.videoSource),
    cdnUri: source.videoSource,
    bandwidthEstimate: formatBitrate(bitrate),
    playerState: state.buffering
        ? '缓冲中'
        : state.playing
        ? '播放中'
        : '已暂停',
  );
  return PlaybackInsightSnapshot.fromTelemetry(
    telemetry,
    positionMs: state.position.inMilliseconds,
    durationMs: state.duration.inMilliseconds,
    forwardBufferMs: (state.buffer - state.position).inMilliseconds.clamp(
      0,
      1 << 62,
    ),
    speed: state.rate,
    isPlaying: state.playing,
    playWhenReady: state.playing,
    isBuffering: state.buffering,
    firstFrame: state.width > 0 && state.height > 0,
  );
}

String formatResolution(int width, int height) =>
    width > 0 && height > 0 ? '$width×$height' : '';

String formatBitrate(num? bitrate) {
  if (bitrate == null || bitrate <= 0 || !bitrate.isFinite) {
    return '';
  }
  if (bitrate >= 1000000) {
    return '${(bitrate / 1000000).toStringAsFixed(2)} Mbps';
  }
  return '${(bitrate / 1000).toStringAsFixed(0)} kbps';
}

String formatFrameRate(num? frameRate, {String fallback = ''}) {
  if (frameRate == null || frameRate <= 0) return fallback;
  return '${frameRate.toStringAsFixed(2)} fps';
}

String formatSampleRate(num? sampleRate) {
  if (sampleRate == null || sampleRate <= 0) return '';
  return '${sampleRate.toStringAsFixed(0)} Hz';
}

String formatChannelCount(num? channelCount) {
  if (channelCount == null || channelCount <= 0) return '';
  return channelCount.toStringAsFixed(0);
}

String mediaHost(String source) => Uri.tryParse(source)?.host ?? '';
