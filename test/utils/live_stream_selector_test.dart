import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models_new/live/live_room_play_info/codec.dart';
import 'package:PiliPlus/models_new/live/live_room_play_info/format.dart';
import 'package:PiliPlus/models_new/live/live_room_play_info/stream.dart';
import 'package:PiliPlus/utils/live_stream_protocol.dart';
import 'package:PiliPlus/utils/live_stream_selector.dart';
import 'package:flutter_test/flutter_test.dart';

CodecItem _codec(String name, int qn) => CodecItem(
  codecName: name,
  currentQn: LiveQuality.fromCode(qn),
  acceptQn: const [],
  baseUrl: '',
  urlInfo: const [],
);

Format _format(String name, List<CodecItem> codecs) =>
    Format(formatName: name, codec: codecs);

Stream _stream(String protocol, List<Format> formats) =>
    Stream(protocolName: protocol, format: formats);

LiveStreamIndices _select(
  List<Stream> streams, {
  String protocol = LiveStreamProtocol.auto,
  int? requestedQn = 10000,
  List<String> codecs = const ['hevc', 'avc'],
  ({String protocol, String format})? pairOverride,
  String? codecOverride,
}) => selectLiveStreamIndices(
  streams: streams,
  protocolPreference: protocol,
  codecPreference: codecs,
  requestedQn: requestedQn,
  pairOverride: pairOverride,
  codecOverride: codecOverride,
);

void main() {
  test('自动模式完全按服务端顺序', () {
    final streams = [
      _stream('http_hls', [
        _format('fmp4', [_codec('avc', 10000)]),
        _format('ts', [_codec('avc', 10000)]),
      ]),
      _stream('http_stream', [
        _format('flv', [_codec('avc', 10000)]),
      ]),
    ];

    final result = _select(streams);

    expect(result.streamIndex, 0);
    expect(result.formatIndex, 0);
    expect(result.qualityMatched, isTrue);
  });

  test('HLS-TS 原画只有 AVC 时保持 HLS-TS/AVC', () {
    final streams = [
      _stream('http_stream', [
        _format('flv', [_codec('avc', 10000), _codec('hevc', 250)]),
      ]),
      _stream('http_hls', [
        _format('ts', [_codec('avc', 10000), _codec('hevc', 250)]),
        _format('fmp4', [_codec('avc', 10000), _codec('hevc', 250)]),
      ]),
    ];

    final result = _select(streams, protocol: LiveStreamProtocol.hlsTs);

    expect(result.streamIndex, 1);
    expect(result.formatIndex, 0);
    expect(result.codecIndex, 0);
    expect(result.qualityMatched, isTrue);
  });

  test('HLS-TS 缺少请求画质时先回退同协议 fMP4，再回退其他协议', () {
    final streams = [
      _stream('http_stream', [
        _format('flv', [_codec('avc', 10000)]),
      ]),
      _stream('http_hls', [
        _format('ts', [_codec('avc', 250)]),
        _format('fmp4', [_codec('hevc', 10000), _codec('avc', 10000)]),
      ]),
    ];

    final result = _select(streams, protocol: LiveStreamProtocol.hlsTs);

    expect(result.streamIndex, 1);
    expect(result.formatIndex, 1);
    expect(result.codecIndex, 0);
    expect(result.qualityMatched, isTrue);
  });

  test('所有 HLS 都没有请求画质时回退 FLV 请求画质', () {
    final streams = [
      _stream('http_stream', [
        _format('flv', [_codec('avc', 10000)]),
      ]),
      _stream('http_hls', [
        _format('ts', [_codec('avc', 250)]),
        _format('fmp4', [_codec('hevc', 250)]),
      ]),
    ];

    final result = _select(streams, protocol: LiveStreamProtocol.hlsTs);

    expect(result.streamIndex, 0);
    expect(result.formatIndex, 0);
    expect(result.codecIndex, 0);
    expect(result.qualityMatched, isTrue);
  });

  test('自动模式把未知协议纳入服务端顺序', () {
    final streams = [
      _stream('http_quic', [
        _format('mp4', [_codec('hevc', 10000)]),
      ]),
      _stream('http_hls', [
        _format('ts', [_codec('avc', 10000)]),
      ]),
    ];

    final result = _select(streams);

    expect(result.streamIndex, 0);
    expect(result.formatIndex, 0);
    expect(result.codecIndex, 0);
  });

  test('显式协议不存在时把未知协议按服务端顺序纳入回退', () {
    final streams = [
      _stream('http_quic', [
        _format('mp4', [_codec('avc', 10000)]),
      ]),
      _stream('http_hls', [
        _format('ts', [_codec('avc', 10000)]),
      ]),
    ];

    final result = _select(streams, protocol: LiveStreamProtocol.httpFmp4);

    expect(result.streamIndex, 0);
    expect(result.codecIndex, 0);
    expect(result.qualityMatched, isTrue);
  });

  test('播放器手动线路只覆盖当前房间的协议、容器和编码', () {
    final streams = [
      _stream('http_stream', [
        _format('flv', [_codec('avc', 10000)]),
      ]),
      _stream('http_hls', [
        _format('ts', [_codec('avc', 10000), _codec('hevc', 10000)]),
      ]),
    ];

    final result = _select(
      streams,
      pairOverride: (protocol: 'http_stream', format: 'flv'),
      codecOverride: 'avc',
    );

    expect(result.streamIndex, 0);
    expect(result.formatIndex, 0);
    expect(result.codecIndex, 0);
    expect(result.qualityMatched, isTrue);
  });

  test('同画质优先首选编码，缺失时使用同画质其他编码', () {
    final streams = [
      _stream('http_hls', [
        _format('ts', [_codec('avc', 10000), _codec('hevc', 10000)]),
      ]),
    ];

    final hevcFirst = _select(
      streams,
      protocol: LiveStreamProtocol.hlsTs,
      requestedQn: 10000,
    );
    final avcFirst = _select(
      streams,
      protocol: LiveStreamProtocol.hlsTs,
      requestedQn: 10000,
      codecs: const ['avc', 'hevc'],
    );

    expect(hevcFirst.codecIndex, 1);
    expect(avcFirst.codecIndex, 0);
    expect(hevcFirst.qualityMatched, isTrue);
    expect(avcFirst.qualityMatched, isTrue);
  });

  test('请求画质在所有协议都不存在时按协议顺序回退并标记未匹配', () {
    final streams = [
      _stream('http_stream', [
        _format('flv', [_codec('avc', 250)]),
      ]),
      _stream('http_hls', [
        _format('ts', [_codec('hevc', 400)]),
      ]),
    ];

    final result = _select(streams, protocol: LiveStreamProtocol.hlsTs);

    expect(result.streamIndex, 1);
    expect(result.formatIndex, 0);
    expect(result.codecIndex, 0);
    expect(result.qualityMatched, isFalse);
  });
}
