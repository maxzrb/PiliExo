import 'package:PiliPlus/plugin/pl_player/utils/hdr_fallback_diagnostic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Media3 回退诊断保留错误码并隐藏签名媒体地址', () {
    final text = HdrFallbackDiagnostic.describe(
      'Unexpected error at https://upos.example.com/video.m4s?token=secret 解码失败',
      code: 'ERROR_CODE_DECODING_FAILED',
    );

    expect(text, startsWith('ERROR_CODE_DECODING_FAILED: '));
    expect(text, contains('<媒体地址>'));
    expect(text, isNot(contains('token=secret')));
  });

  test('缺失错误消息时仍保留错误码并限制长度', () {
    expect(
      HdrFallbackDiagnostic.describe(null, code: 'PlatformException'),
      'PlatformException',
    );
    final text = HdrFallbackDiagnostic.describe('错' * 300);
    expect(text.length, HdrFallbackDiagnostic.maxMessageLength + 1);
    expect(text, endsWith('…'));
  });
}
