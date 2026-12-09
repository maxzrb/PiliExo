/// 直播优先协议。值为协议 + 容器组合，自动跟随服务端顺序。
abstract final class LiveStreamProtocol {
  static const auto = 'auto';
  static const flv = 'flv';
  static const httpTs = 'http_ts';
  static const httpFmp4 = 'http_fmp4';
  static const hlsTs = 'hls_ts';
  static const hlsFmp4 = 'hls_fmp4';

  static const options = <(String, String)>[
    (auto, '自动（服务端顺序）'),
    (flv, 'HTTP-FLV'),
    (httpTs, 'HTTP-TS'),
    (httpFmp4, 'HTTP-fMP4'),
    (hlsTs, 'HLS-TS'),
    (hlsFmp4, 'HLS-fMP4'),
  ];

  static ({String protocol, String format})? pairOf(String value) =>
      switch (value) {
        flv => (protocol: 'http_stream', format: 'flv'),
        httpTs => (protocol: 'http_stream', format: 'ts'),
        httpFmp4 => (protocol: 'http_stream', format: 'fmp4'),
        hlsTs => (protocol: 'http_hls', format: 'ts'),
        hlsFmp4 => (protocol: 'http_hls', format: 'fmp4'),
        _ => null,
      };

  static String labelOf(String value) => options
      .firstWhere(
        (entry) => entry.$1 == value,
        orElse: () => (auto, '自动（服务端顺序）'),
      )
      .$2;
}
