import 'package:PiliPlus/models_new/live/live_room_play_info/stream.dart';
import 'package:PiliPlus/utils/live_stream_protocol.dart';

typedef LiveStreamIndices = ({
  int streamIndex,
  int formatIndex,
  int codecIndex,
  bool qualityMatched,
});

/// 选择直播流、容器和编码。
///
/// 顺序固定为画质 > 协议 > 编码：
/// 先锁定请求画质，再按协议顺序找到第一个在该画质有可用流的容器，
/// 最后在该容器内按首选解码格式选编码。
LiveStreamIndices selectLiveStreamIndices({
  required List<Stream> streams,
  required String protocolPreference,
  required List<String> codecPreference,
  int? requestedQn,
  ({String protocol, String format})? pairOverride,
  String? codecOverride,
}) {
  const fallback = (
    streamIndex: 0,
    formatIndex: 0,
    codecIndex: 0,
    qualityMatched: false,
  );

  final allPairs = <({int streamIndex, int formatIndex})>[];
  for (var streamIndex = 0; streamIndex < streams.length; streamIndex++) {
    final stream = streams[streamIndex];
    for (
      var formatIndex = 0;
      formatIndex < stream.format.length;
      formatIndex++
    ) {
      if (stream.format[formatIndex].codec.isNotEmpty) {
        allPairs.add((
          streamIndex: streamIndex,
          formatIndex: formatIndex,
        ));
      }
    }
  }
  if (allPairs.isEmpty) return fallback;

  final preferredPair =
      pairOverride ?? LiveStreamProtocol.pairOf(protocolPreference);
  final orderedPairs = <({int streamIndex, int formatIndex})>[];
  if (preferredPair == null) {
    orderedPairs.addAll(allPairs);
  } else {
    void addWhere(
      bool Function(Stream stream, ({int streamIndex, int formatIndex}) pair)
      test,
    ) {
      for (final pair in allPairs) {
        if (orderedPairs.any(
          (item) =>
              item.streamIndex == pair.streamIndex &&
              item.formatIndex == pair.formatIndex,
        )) {
          continue;
        }
        if (test(streams[pair.streamIndex], pair)) {
          orderedPairs.add(pair);
        }
      }
    }

    addWhere(
      (stream, pair) =>
          stream.protocolName == preferredPair.protocol &&
          stream.format[pair.formatIndex].formatName == preferredPair.format,
    );
    addWhere((stream, pair) => stream.protocolName == preferredPair.protocol);
    addWhere((stream, pair) => true);
  }
  if (orderedPairs.isEmpty) return fallback;

  final codecOrder = <String>[
    if (codecOverride != null && codecOverride.isNotEmpty) codecOverride,
    ...codecPreference.where((codec) => codec.isNotEmpty),
  ];
  final uniqueCodecOrder = <String>[];
  for (final codec in codecOrder) {
    if (!uniqueCodecOrder.contains(codec)) uniqueCodecOrder.add(codec);
  }

  bool matchesCodec(String? name, String preference) =>
      (name ?? '').toLowerCase() == preference.toLowerCase();

  for (final pair in orderedPairs) {
    final codecs = streams[pair.streamIndex].format[pair.formatIndex].codec;
    if (requestedQn != null) {
      final hasRequestedQn = codecs.any(
        (codec) => codec.currentQn.code == requestedQn,
      );
      if (!hasRequestedQn) continue;

      var codecIndex = -1;
      for (final preference in uniqueCodecOrder) {
        codecIndex = codecs.indexWhere(
          (codec) =>
              matchesCodec(codec.codecName, preference) &&
              codec.currentQn.code == requestedQn,
        );
        if (codecIndex >= 0) break;
      }
      if (codecIndex < 0) {
        codecIndex = codecs.indexWhere(
          (codec) => codec.currentQn.code == requestedQn,
        );
      }
      if (codecIndex >= 0) {
        return (
          streamIndex: pair.streamIndex,
          formatIndex: pair.formatIndex,
          codecIndex: codecIndex,
          qualityMatched: true,
        );
      }
    } else {
      var codecIndex = -1;
      for (final preference in uniqueCodecOrder) {
        codecIndex = codecs.indexWhere(
          (codec) => matchesCodec(codec.codecName, preference),
        );
        if (codecIndex >= 0) break;
      }
      if (codecIndex < 0) codecIndex = 0;
      return (
        streamIndex: pair.streamIndex,
        formatIndex: pair.formatIndex,
        codecIndex: codecIndex,
        qualityMatched: false,
      );
    }
  }

  final pair = orderedPairs.first;
  final codecs = streams[pair.streamIndex].format[pair.formatIndex].codec;
  var codecIndex = -1;
  for (final preference in uniqueCodecOrder) {
    codecIndex = codecs.indexWhere(
      (codec) => matchesCodec(codec.codecName, preference),
    );
    if (codecIndex >= 0) break;
  }
  if (codecIndex < 0) codecIndex = 0;
  return (
    streamIndex: pair.streamIndex,
    formatIndex: pair.formatIndex,
    codecIndex: codecIndex,
    qualityMatched: false,
  );
}
