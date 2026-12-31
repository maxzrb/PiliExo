import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:PiliPlus/http/api.dart';
import 'package:PiliPlus/http/refresh.dart';
import 'package:PiliPlus/models/common/account_type.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/accounts/account.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

final _input = jsonDecode(
  File('test/fixtures/upstream-follow.json').readAsStringSync(),
);
final _ref = jsonDecode(
  File('test/ref/fate/upstream-follow').readAsStringSync(),
);

class _WriteFailureAccount extends LoginAccount {
  _WriteFailureAccount(LoginAccount source)
    : super(
        source.cookieJar,
        source.accessKey,
        source.refresh,
        source.type,
        source.buvid,
      );

  @override
  Future<void>? onChange() => accessKey == _input['renew']['access_token']
      ? Future.error(const FileSystemException('模拟写入失败'))
      : super.onChange();
}

class _Passport implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  int lifetime = 60;
  String? failure;
  Future<void> Function()? onConfirm;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final cookies = Map<String, String>.from(_input['cookies']);
    final tokens = Map<String, dynamic>.from(_input['renew']);
    if (failure == 'wrongMid') tokens['mid'] = 456;
    if (failure == 'wrongCookie') cookies['DedeUserID'] = '456';
    if (failure == 'csrf') cookies.remove('bili_jct');
    if (failure == 'session') cookies.remove('SESSDATA');
    if (failure == 'incomplete') tokens.remove('refresh_token');
    if (failure == 'missingMid') {
      tokens.remove('mid');
      cookies.remove('DedeUserID');
    }
    if (failure == 'offline') {
      throw DioException.connectionError(requestOptions: options, reason: '离线');
    }
    if (options.path == Api.confirmRefresh) await onConfirm?.call();
    final result = switch (options.path) {
      Api.oauthInfo => {
        'code': 0,
        'data': {
          'mid': failure == 'wrongInfo' ? 456 : 123,
          'expires_in': lifetime,
        },
      },
      Api.refreshToken => {
        'code': 0,
        'data': {
          'status': failure == 'status' ? 1 : 0,
          'token_info': tokens,
          'cookie_info': {
            'cookies': [
              for (final item in cookies.entries)
                {'name': item.key, 'value': item.value},
            ],
          },
        },
      },
      Api.confirmRefresh => {'code': failure == 'confirm' ? -1 : 0},
      _ => throw StateError('非预期请求'),
    };
    return ResponseBody.fromString(
      jsonEncode(result),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        HttpHeaders.setCookieHeader: [
          'SESSDATA=unconfirmed; Domain=.bilibili.com; Path=/',
        ],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

LoginAccount _account(String mid, {bool webOnly = false}) => LoginAccount(
  BiliCookieJar.fromJson({
    'DedeUserID': mid,
    'SESSDATA': 'old-$mid',
    'bili_jct': 'csrf-$mid',
  }),
  webOnly ? null : 'access-$mid',
  webOnly ? null : 'refresh-$mid',
  {AccountType.video},
  'XY-VIDEO',
);

List<String?> _credentials(LoginAccount a) => [
  a.accessKey,
  a.refresh,
  a.csrf,
  a.cookieJar.toJson()['SESSDATA'],
  a.grpcHeaders['authorization'],
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late _Passport server;
  late RefreshHttp http;
  late LoginAccount account;
  late LoginAccount mainAccount;

  setUpAll(() async {
    dir = await Directory('tmp').createTemp('renew-');
    Hive.init(dir.path);
    GStorage.regAdapter();
    GStorage.setting = await Hive.openBox('setting');
    GStorage.localCache = await Hive.openBox('localCache');
    Accounts.account = await Hive.openBox<LoginAccount>('account');
    addTearDown(() async {
      await Hive.close();
      await dir.delete(recursive: true);
    });
  });
  setUp(() async {
    server = _Passport();
    http = RefreshHttp(adapter: server);
    addTearDown(http.close);
    await Accounts.account.clear();
    mainAccount = _account('456')
      ..type.clear()
      ..type.add(AccountType.main);
    account = _account(_input['mid']);
    await mainAccount.onChange();
    await account.onChange();
    await Accounts.refresh(activate: false);
  });

  test('读取 Hive CE 2.23.3 写入的五字段账号、偏好和离线进度', () async {
    // 输入取自升级前的适配器和旧版 Hive，内容全部为模拟数据。
    for (final item in (_input['hive2233'] as Map).entries) {
      await File('${dir.path}/legacy_${item.key}.hive')
          .writeAsBytes(base64Decode(item.value));
    }
    final box = await Hive.openBox<LoginAccount>('legacy_account');
    final old = box.get(_input['mid'])!;
    final settings = await Hive.openBox('legacy_setting');
    final progress = await Hive.openBox<int>('legacy_watchprogress');
    expect([
      old.mid,
      old.buvid,
      old.type.single.name,
      old.csrf,
      settings.get('sample'),
      progress.get('987'),
    ], _ref['legacy']);
    expect(old.expiresAt, isNull);
    await progress.put('987', 74000);
    await progress.compact();
    await progress.close();
    expect((await Hive.openBox<int>('legacy_watchprogress')).get('987'), 74000);
  });

  test('并发续期只提交一次，确认使用视频账号原凭据，重开后同步 Cookie、CSRF 和 gRPC', () async {
    final initial = _credentials(mainAccount);
    final old = _credentials(account);
    final oldBuvid = account.cookieJar.toJson()['buvid3'];
    server.onConfirm = () async {
      expect(_credentials(account), old);
    };
    await Future.wait([
      account.refreshTokenIfNeeded(http),
      account.refreshTokenIfNeeded(http),
    ]);
    await account.refreshTokenIfNeeded(http);
    expect(
      server.requests.map((r) => r.uri.pathSegments.last),
      _ref['requests'],
    );
    for (final request in server.requests) {
      expect(request.extra['account'], same(account));
      expect(request.headers['x-bili-mid'], '123');
      expect(
        request.headers[HttpHeaders.cookieHeader],
        contains('SESSDATA=old-123'),
      );
      expect(request.followRedirects, isFalse);
      expect(request.queryParameters['access_key'], old.first);
      expect(request.method, request.path == Api.oauthInfo ? 'GET' : 'POST');
      if (request.method == 'POST') {
        expect(request.queryParameters['refresh_token'], old[1]);
      }
    }
    expect(
      server.requests.last.queryParameters,
      containsPair('session', 'new-session'),
    );
    expect(server.requests.last.queryParameters, containsPair('mid', 123));
    expect(_credentials(mainAccount), initial);
    expect(Accounts.main, same(mainAccount));
    expect(Accounts.video, same(account));
    expect(_credentials(account), _ref['refresh']);
    expect(account.cookieJar.toJson()['buvid3'], oldBuvid);
    final fromJson = LoginAccount.fromJson(jsonDecode(jsonEncode(account)));
    expect(fromJson.expiresAt, account.expiresAt);
    expect(_credentials(fromJson), _ref['refresh']);
    await Accounts.account.flush();
    final snapshot = await File(Accounts.account.path!).readAsBytes();
    final persisted = await Hive.openBox<LoginAccount>(
      'persisted',
      bytes: snapshot,
    );
    final saved = persisted.get('123')!;
    expect(_credentials(saved), _ref['refresh']);
    expect(saved.expiresAt, account.expiresAt);
    expect(saved.type, {AccountType.video});
  });

  test('只在有效期不足五天时续期，未到期账号复用已保存的到期时间', () async {
    final results = <bool>[];
    for (final seconds in _input['lifetime']) {
      final a = _account('123');
      await a.onChange();
      server.requests.clear();
      server.lifetime = seconds;
      await a.refreshTokenIfNeeded(http);
      if (seconds != 5 * Duration.secondsPerDay) {
        await a.refreshTokenIfNeeded(http);
      }
      results.add(server.requests.length == 3);
      expect(
        server.requests.where((r) => r.path == Api.oauthInfo),
        hasLength(1),
      );
    }
    expect(results, _ref['due']);
  });

  test('仅 Cookie 登录的账号不发送续期请求', () async {
    final a = _account('123', webOnly: true);
    await a.onChange();
    await a.refreshTokenIfNeeded(http);
    expect(server.requests, isEmpty);
  });

  for (final reason in [
    'offline',
    'wrongInfo',
    'wrongMid',
    'wrongCookie',
    'missingMid',
    'status',
    'incomplete',
    'csrf',
    'session',
    'confirm',
  ]) {
    test('续期失败保留原凭据且允许重试 $reason', () async {
      final original = _credentials(account);
      server.failure = reason;
      await account.refreshTokenIfNeeded(http);
      expect(_credentials(account), original);
      expect(account.expiresAt, isNull);
      expect(
        server.requests.any((r) => r.path == Api.confirmRefresh),
        reason == 'confirm',
      );
      server.failure = null;
      await account.refreshTokenIfNeeded(http);
      expect(_credentials(account), _ref['refresh']);
    });
  }

  test('确认后写入失败时回滚内存令牌、请求头及 Cookie', () async {
    final a = _WriteFailureAccount(account);
    await a.onChange();
    final initial = _credentials(a);
    await expectLater(
      a.refreshTokenIfNeeded(http),
      throwsA(isA<FileSystemException>()),
    );
    expect(_credentials(a), initial);
    expect(a.expiresAt, isNull);
    expect(Accounts.account.get('123'), same(a));
  });

  test('确认前切换主账号，旧主账号续期不会改写新主账号', () async {
    final initial = _credentials(mainAccount);
    Accounts.accountMode[AccountType.main.index] = account;
    server.onConfirm = () async {
      Accounts.accountMode[AccountType.main.index] = mainAccount;
    };
    await account.refreshTokenIfNeeded(http);
    expect(_credentials(account), _ref['refresh']);
    expect(Accounts.main, same(mainAccount));
    expect(_credentials(mainAccount), initial);
  });

  for (final replace in [false, true]) {
    test('确认返回前退出或同账号重新登录，不写回旧会话 replace=$replace', () async {
      final replacement = _account('123', webOnly: true);
      server.onConfirm = () async {
        if (replace) {
          await replacement.onChange();
        } else {
          await account.delete();
        }
      };
      await account.refreshTokenIfNeeded(http);
      expect(server.requests.last.path, Api.confirmRefresh);
      expect(Accounts.account.get('123'), replace ? same(replacement) : isNull);
      expect(account.accessKey, 'access-123');
    });
  }
}
