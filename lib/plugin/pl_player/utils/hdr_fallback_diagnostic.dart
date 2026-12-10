/// 把 Media3 的异常整理成可复制、不会泄露完整媒体地址的诊断文本。
abstract final class HdrFallbackDiagnostic {
  static const maxMessageLength = 240;
  static final _urlPattern = RegExp(r'https?://\S+');
  static final _whitespacePattern = RegExp(r'\s+');

  static String describe(Object? error, {String? code}) {
    final prefix = code?.trim() ?? '';
    final raw = error?.toString().trim() ?? '';
    var detail = raw
        .replaceAll(_urlPattern, '<媒体地址>')
        .replaceAll(_whitespacePattern, ' ')
        .trim();
    if (detail.length > maxMessageLength) {
      detail = '${detail.substring(0, maxMessageLength)}…';
    }
    if (prefix.isEmpty) {
      return detail;
    }
    if (detail.isEmpty || detail.startsWith(prefix)) {
      return detail.isEmpty ? prefix : detail;
    }
    return '$prefix: $detail';
  }
}
