import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/build_config.dart';
import 'package:PiliPlus/http/api.dart';
import 'package:PiliPlus/utils/release_fallback.dart';
import 'package:PiliPlus/utils/release_version.dart';
import 'package:PiliPlus/utils/update.dart';
import 'package:dio/dio.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // 发布校验带上实际构建参数，使用对应版本的公开说明作为独立参考。
  if (ReleaseVersion.current case final current?) {
    final notes = File('version/release-notes-${current.tag}.md');
    if (notes.existsSync()) {
      testWidgets('离线打开当前版本的完整更新日志', (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            builder: FlutterSmartDialog.init(),
            home: const SizedBox.shrink(),
          ),
        );
        await Update.showReleaseNotes();
        await tester.pumpAndSettle();
        expect(find.text(current.tag), findsOneWidget);
        final body = tester.widget<SelectableText>(find.byType(SelectableText));
        expect(body.data, notes.readAsStringSync().trim());
        expect(BuildConfig.releaseNotes, body.data);
        SmartDialog.dismiss();
        await tester.pumpAndSettle();
      });
    }
  }

  const sumsUrl =
      'https://github.com/maxzrb/PiliExo/releases/latest/download/SHA256SUMS.txt';
  const notesUrl =
      'https://raw.githubusercontent.com/maxzrb/PiliExo/v26.12.24.1/'
      'version/release-notes-v26.12.24.1.md';
  final sums = File('test/fixtures/release_fallback/SHA256SUMS.txt')
      .readAsStringSync();
  final reference = jsonDecode(
    File('test/ref/fate/release-fallback').readAsStringSync(),
  ) as Map<String, dynamic>;
  final installed = ReleaseVersion.tryParse('v26.12.20.1')!;

  Response<dynamic> api(int status, {Object? body, Headers? headers}) =>
      Response<dynamic>(
        requestOptions: RequestOptions(path: Api.latestApp),
        statusCode: status,
        headers: headers,
        data: body,
      );

  test('正常响应直接使用 Release 资产，不重复请求其他地址', () async {
    final response = api(200, body: reference);
    final result = await Update.resolveLatest(
      response,
      installed,
      fallback: ReleaseFallback((_) => fail('不应读取备用地址')),
    );
    expect(result.error, isNull);
    expect(result.data, reference);
  });

  for (final code in [403, 429, -1, 502, 200]) {
    test('API $code 且无可用元数据时从正式附件还原双架构下载信息', () async {
      final urls = <String>[];
      final result = await Update.resolveLatest(
        api(code, body: '<html>Access denied</html>'),
        installed,
        fallback: ReleaseFallback((url) async {
          urls.add(url);
          return url == sumsUrl ? sums : '[修复] 测试说明\n';
        }),
      );
      expect(urls, [sumsUrl, notesUrl]);
      expect(result.error, isNull);
      expect(result.data, reference);
      final assets = (result.data!['assets'] as List)
          .cast<Map<String, dynamic>>();
      for (final abi in ['arm64-v8a', 'armeabi-v7a']) {
        final file = Update.findAndroidAsset(assets, [abi]);
        expect(file?['name'], 'PiliExo_android_v26.12.24.1_$abi.apk');
      }
    });
  }

  test('相同版本无需联网读取更新日志，支持 CRLF 清单', () async {
    final fallback = ReleaseFallback((url) async {
      expect(url, sumsUrl);
      return sums.trim().split(RegExp(r'\r?\n')).join('\r\n');
    });
    final result = await fallback.latest(
      ReleaseVersion.tryParse('v26.12.24.1')!,
    );
    expect(result?['tag_name'], 'v26.12.24.1');
    expect(result?.containsKey('body'), isFalse);
  });

  test('拒绝登录页、错误校验和、目录穿越、缺包、重复架构与混合版本', () async {
    final first = sums.split('\n').first;
    for (final invalid in [
      null,
      '<html>Proxy login</html>',
      sums.replaceFirst(RegExp('[0-9a-f]'), 'x'),
      sums.replaceFirst('PiliExo', '../PiliExo'),
      first,
      '$first\n$first',
      sums.replaceFirst('v26.12.24.1', 'v26.12.24.2'),
    ]) {
      final result = await Update.resolveLatest(
        api(
          403,
          headers: Headers.fromMap({
            'x-ratelimit-remaining': ['0'],
          }),
        ),
        installed,
        fallback: ReleaseFallback((_) async => invalid),
      );
      expect(result.data, isNull);
      expect(result.error, '检查更新失败：GitHub 访问触发限流，请稍后重试');
    }
  });

  test('说明地址返回代理页面时仍保留已验证的安装信息', () async {
    final fallback = ReleaseFallback(
      (url) async => url == sumsUrl ? sums : '<html>Sign in</html>',
    );
    final result = await fallback.latest(installed);
    expect(result?['body'], isNull);
    expect(result?['assets'], reference['assets']);
  });
}
