import 'package:PiliPlus/common/constants.dart';
import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/http/refresh.dart';
import 'package:PiliPlus/models/common/account_type.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/accounts/grpc_headers.dart';
import 'package:PiliPlus/utils/id_utils.dart';
import 'package:PiliPlus/utils/login_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart' show DioException, Options;
import 'package:hive_ce/hive.dart';

sealed class Account {
  Map<String, dynamic>? toJson() => null;

  Future<void>? onChange() => null;

  Set<AccountType> get type => const {};

  bool get activated => false;

  set activated(bool value) => throw UnimplementedError();

  String? get accessKey => throw UnimplementedError();

  DefaultCookieJar get cookieJar => throw UnimplementedError();

  String get csrf => throw UnimplementedError();

  Future<void> delete() => throw UnimplementedError();

  Map<String, String> get headers => throw UnimplementedError();

  Map<String, String> get grpcHeaders => throw UnimplementedError();

  bool get isLogin => throw UnimplementedError();

  int get mid => throw UnimplementedError();

  String? get refresh => throw UnimplementedError();

  set buvid(String value) => throw UnimplementedError();
  String get buvid => throw UnimplementedError();

  const Account();
}

@HiveType(typeId: 9)
class LoginAccount extends Account {
  @override
  final bool isLogin = true;
  @override
  @HiveField(0)
  final DefaultCookieJar cookieJar;
  String? _accessKey;
  @override
  @HiveField(1)
  String? get accessKey => _accessKey;
  String? _refresh;
  @override
  @HiveField(2)
  String? get refresh => _refresh;

  // 保存绝对到期时间（秒），未记录时间的旧账号首次启动时查询。
  int? _expiresAt;
  @HiveField(5)
  int? get expiresAt => _expiresAt;

  @override
  @HiveField(3)
  final Set<AccountType> type;

  late String _buvid = AnonymousAccount()._buvid;
  @override
  @HiveField(4)
  String get buvid => _buvid;
  @override
  set buvid(String value) {
    if (_buvid == value) return;
    _buvid = value;
    activated = false;
    grpcHeaders.addAll(GrpcHeaders.newHeaders(this));
    onChange();
  }

  @override
  bool activated = false;

  @override
  late final int mid = int.parse(_midStr);

  @override
  late final Map<String, String> headers = {
    ...Constants.baseHeaders,
    'x-bili-mid': _midStr,
    'x-bili-aurora-eid': IdUtils.genAuroraEid(mid),
  };

  @override
  late final Map<String, String> grpcHeaders = GrpcHeaders.newHeaders(this);

  @override
  String get csrf =>
      cookieJar.domainCookies['bilibili.com']!['/']!['bili_jct']!.cookie.value;

  bool _hasDelete = false;

  @override
  Future<void> delete() {
    _hasDelete = true;
    return Future.wait([cookieJar.deleteAll(), _box.delete(_midStr)]);
  }

  @override
  Future<void>? onChange() {
    if (_hasDelete) return null;
    return _box.put(_midStr, this);
  }

  @override
  Map<String, dynamic>? toJson() => {
    'cookies': cookieJar.toJson(),
    'accessKey': accessKey,
    'refresh': refresh,
    'expires_in': ?_expiresAt,
    'buvid': buvid,
    'type': type.map((i) => i.index).toList(),
  };

  late final String _midStr = cookieJar
      .domainCookies['bilibili.com']!['/']!['DedeUserID']!
      .cookie
      .value;

  late final Box<LoginAccount> _box = Accounts.account;

  LoginAccount(
    this.cookieJar,
    this._accessKey,
    this._refresh, [
    Set<AccountType>? type,
    String? buvid,
    this._expiresAt,
  ]) : type = type ?? {} {
    if (buvid != null) _buvid = buvid;
    cookieJar.setBuvid3();
  }

  factory LoginAccount.fromJson(Map json) => LoginAccount(
    BiliCookieJar.fromJson(json['cookies']),
    json['accessKey'],
    json['refresh'],
    (json['type'] as Iterable?)?.map((i) => AccountType.values[i]).toSet(),
    json['buvid'],
    json['expires_in'] as int?,
  );

  Future<void>? _refreshing;
  bool get _isCurrent =>
      !_hasDelete && _box.isOpen && identical(_box.get(_midStr), this);

  Future<void> refreshTokenIfNeeded(RefreshHttp http) {
    return _refreshing ??= _refreshToken(http)
        .whenComplete(() => _refreshing = null);
  }

  static int get _now => DateTime.now().millisecondsSinceEpoch ~/ 1000;

  Future<void> _refreshToken(RefreshHttp http) async {
    if ((_accessKey?.isEmpty ?? true) ||
        (_refresh?.isEmpty ?? true) ||
        !_isCurrent) {
      return;
    }
    try {
      final expires = _expiresAt;
      final remaining = expires == null
          ? await http.lifetime(this)
          : expires - _now;
      if (remaining == null || !_isCurrent) return;
      if (remaining >= 5 * Duration.secondsPerDay) {
        if (expires == null) {
          _expiresAt = _now + remaining;
          try {
            await onChange();
          } catch (_) {
            _expiresAt = null;
            rethrow;
          }
        }
        return;
      }

      final grant = await http.refresh(this);
      if (grant == null || !_isCurrent) return;
      // 确认请求用旧令牌和新会话。期间可能退出、导入或重新登录同一账号。
      final confirmed = await http.confirm(this, grant.cookies['SESSDATA']!);
      if (!confirmed || !_isCurrent) return;
      await _applyGrant(grant);
      if (_isCurrent && identical(Accounts.main, this)) {
        await LoginUtils.setWebCookie(this);
      }
    } on DioException {
      // 网络失败保留原登录状态，下一次启动再检查。异常中包含带签名的请求地址。
      return;
    }
  }

  Future<void> _applyGrant(RefreshGrant grant) async {
    final now = _now;
    final cookies = cookieJar.domainCookies['bilibili.com']!['/']!;
    final previous = Map.of(cookies);
    final oldAccess = _accessKey;
    final oldRefresh = _refresh;
    final oldExpiry = _expiresAt;
    final updated = {
      for (final entry in {...grant.cookies, 'b_nut': now.toString()}.entries)
        entry.key: SerializableCookie(
          Cookie(entry.key, entry.value)..setBiliDomain(),
        ),
    };
    cookies.addAll(updated);
    _accessKey = grant.access;
    _refresh = grant.refresh;
    _expiresAt = now + grant.lifetime;
    try {
      grpcHeaders.addAll(GrpcHeaders.newHeaders(this));
      await onChange();
    } catch (_) {
      _accessKey = oldAccess;
      _refresh = oldRefresh;
      _expiresAt = oldExpiry;
      if (!_hasDelete) {
        cookies
          ..clear()
          ..addAll(previous);
      }
      grpcHeaders.addAll(GrpcHeaders.newHeaders(this));
      rethrow;
    }
  }

  @override
  int get hashCode => mid.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is LoginAccount && mid == other.mid);
}

class AnonymousAccount extends Account {
  @override
  final bool isLogin = false;
  @override
  final DefaultCookieJar cookieJar = DefaultCookieJar()..setBuvid3();
  @override
  final String? accessKey = null;
  @override
  final String? refresh = null;
  @override
  final Set<AccountType> type = {};
  @override
  final int mid = 0;
  @override
  final String csrf = '';
  @override
  final Map<String, String> headers = Constants.baseHeaders;

  @override
  late final Map<String, String> grpcHeaders = GrpcHeaders.newHeaders(this);

  @override
  bool activated = true;

  late String _buvid = Pref.buvid;
  @override
  String get buvid => _buvid;
  @override
  set buvid(String value) {
    if (_buvid == value) return;
    _buvid = value;
    activated = false;
    grpcHeaders.addAll(GrpcHeaders.newHeaders(this));
    GStorage.setting.put(SettingBoxKey.buvid, value);
  }

  @override
  Future<void> delete() {
    grpcHeaders['x-bili-fawkes-req-bin'] = GrpcHeaders.fawkes;
    return cookieJar.deleteAll().whenComplete(() async {
      await refreshWebCookies();
      cookieJar.setBuvid3();
    });
  }

  /// 导入配置后清除旧匿名标识和请求头，保持运行时状态一致。
  void reloadBuvid() {
    _buvid = Pref.buvid;
    activated = false;
    grpcHeaders.addAll(GrpcHeaders.newHeaders(this));
  }

  static final _instance = AnonymousAccount._();

  AnonymousAccount._();

  /// 请求层就绪后获取匿名网页标识，避免在单例构造时递归初始化请求层。
  Future<void> refreshWebCookies() async {
    try {
      final res = await Request().get(
        '/x/frontend/finger/spi',
        options: Options(extra: {'account': const NoAccount()}),
      );
      final response = res.data;
      if (response['code'] != 0) return;
      final data = response['data'];
      final b3 = data['b_3'];
      final b4 = data['b_4'];
      if (b3 is! String || b3.isEmpty || b4 is! String || b4.isEmpty) return;
      final cookies = cookieJar.domainCookies
          .putIfAbsent(
            'bilibili.com',
            () => {'/': {}},
          )
          .putIfAbsent('/', () => {});
      final values = {
        'buvid3': b3,
        'buvid4': b4,
        'b_nut': (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString(),
      };
      for (final entry in values.entries) {
        cookies[entry.key] = SerializableCookie(
          Cookie(entry.key, entry.value)..setBiliDomain(),
        );
      }
    } catch (_) {
      // 网络失败时保留已有随机标识，不能破坏账号独立的 APP/gRPC 标识。
    }
  }

  factory AnonymousAccount() => _instance;

  @override
  int get hashCode => cookieJar.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnonymousAccount && cookieJar == other.cookieJar);
}

extension BiliCookie on Cookie {
  void setBiliDomain([String domain = '.bilibili.com']) {
    this.domain = domain;
    httpOnly = false;
    path = '/';
  }
}

extension BiliCookieJar on DefaultCookieJar {
  Map<String, String> toJson() {
    final cookies = domainCookies['bilibili.com']?['/'] ?? const {};
    return {for (final i in cookies.values) i.cookie.name: i.cookie.value};
  }

  List<Cookie> toList() =>
      domainCookies['bilibili.com']?['/']?.entries
          .map((i) => i.value.cookie)
          .toList() ??
      [];

  void setBuvid3() {
    (domainCookies['bilibili.com'] ??= {
      '/': {},
    })['/']!['buvid3'] ??= SerializableCookie(
      Cookie('buvid3', IdUtils.genBuvid3())..setBiliDomain(),
    );
  }

  static DefaultCookieJar fromJson(Map json) =>
      DefaultCookieJar(ignoreExpires: true)
        ..domainCookies['bilibili.com'] = {
          '/': {
            for (final i in json.entries)
              i.key: SerializableCookie(
                Cookie(i.key, i.value)..setBiliDomain(),
              ),
          },
        };

  static DefaultCookieJar fromList(List cookies) =>
      DefaultCookieJar(ignoreExpires: true)
        ..domainCookies['bilibili.com'] = {
          '/': {
            for (final i in cookies)
              i['name']!: SerializableCookie(
                Cookie(i['name']!, i['value']!)..setBiliDomain(),
              ),
          },
        };
}

final class NoAccount extends Account {
  const NoAccount();
}
