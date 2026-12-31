import 'dart:io';

import 'package:PiliPlus/http/api.dart';
import 'package:PiliPlus/utils/accounts/account.dart';
import 'package:PiliPlus/utils/accounts/account_manager/account_mgr.dart';
import 'package:PiliPlus/utils/app_sign.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

/// 续期请求不走通用日志、自动重试和 Cookie 回写，确认前只使用原账号的凭据。
class RefreshHttp {
  RefreshHttp({HttpClientAdapter? adapter}) {
    _client.httpClientAdapter =
        adapter ??
        IOHttpClientAdapter(
          createHttpClient: () => HttpClient()..badCertificateCallback = null,
        );
  }

  final _client = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      followRedirects: false,
    ),
  );

  void close() => _client.close();

  Future<Map?> _request(
    LoginAccount account,
    String url, {
    String? session,
  }) async {
    final params = <String, dynamic>{
      'access_key': account.accessKey,
      if (url != Api.oauthInfo) 'refresh_token': account.refresh,
      if (session != null) ...{'mid': account.mid, 'session': session},
    };
    AppSign.appSign(params);
    final cookies = await account.cookieJar.loadForRequest(Uri.parse(url));
    final response = await _client.request<Object?>(
      url,
      queryParameters: params,
      options: Options(
        method: url == Api.oauthInfo ? 'GET' : 'POST',
        extra: {'account': account},
        headers: {
          ...account.headers,
          HttpHeaders.cookieHeader: AccountManager.getCookies(cookies),
        },
      ),
    );
    final body = response.data;
    return body is Map && body['code'] == 0 ? body : null;
  }

  Future<int?> lifetime(LoginAccount account) async {
    final body = await _request(account, Api.oauthInfo);
    final info = body?['data'];
    if (info is! Map || !_matches(info['mid'], account.mid)) return null;
    final seconds = info['expires_in'];
    return seconds is int && seconds >= 0 ? seconds : null;
  }

  static bool _matches(Object? value, int mid) =>
      value == null || value.toString() == mid.toString();

  Future<RefreshGrant?> refresh(LoginAccount account) async {
    final body = await _request(account, Api.refreshToken);
    final data = body?['data'];
    if (data is! Map || data['status'] != 0) return null;
    final token = data['token_info'];
    final info = data['cookie_info'];
    if (token is! Map || info is! Map || !_matches(token['mid'], account.mid)) {
      return null;
    }
    final access = token['access_token'];
    final refresh = token['refresh_token'];
    final lifetime = token['expires_in'];
    final entries = info['cookies'];
    if (access is! String ||
        access.isEmpty ||
        refresh is! String ||
        refresh.isEmpty ||
        lifetime is! int ||
        lifetime <= 0 ||
        entries is! List) {
      return null;
    }
    const names = {
      'SESSDATA',
      'bili_jct',
      'DedeUserID',
      'DedeUserID__ckMd5',
      'sid',
    };
    final cookies = <String, String>{};
    for (final entry in entries) {
      if (entry case {'name': final String name, 'value': final String value}
          when names.contains(name) && value.isNotEmpty) {
        cookies[name] = value;
      }
    }
    if (!cookies.containsKey('SESSDATA') ||
        !cookies.containsKey('bili_jct') ||
        (token['mid'] == null && cookies['DedeUserID'] == null) ||
        !_matches(cookies['DedeUserID'], account.mid)) {
      return null;
    }
    return (
      access: access,
      refresh: refresh,
      lifetime: lifetime,
      cookies: cookies,
    );
  }

  Future<bool> confirm(LoginAccount account, String session) async =>
      await _request(account, Api.confirmRefresh, session: session) != null;
}

typedef RefreshGrant = ({
  String access,
  String refresh,
  int lifetime,
  Map<String, String> cookies,
});
