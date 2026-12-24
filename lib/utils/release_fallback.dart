import 'package:PiliPlus/common/constants.dart';
import 'package:PiliPlus/utils/release_version.dart';

/// GitHub 的正式 Release 附件不依赖 REST 接口。仅从同一次发布的清单恢复下载信息。
final class ReleaseFallback {
  const ReleaseFallback(this.readText);

  final Future<String?> Function(String url) readText;

  static const _releases = '${Constants.sourceCodeUrl}/releases';
  static final _checksum = RegExp(
    r'^([a-fA-F0-9]{64})  (PiliExo_android_(v\d{2}\.\d{1,2}\.\d{1,2}\.\d{1,9})_'
    r'(arm64-v8a|armeabi-v7a)\.apk)$',
  );

  Future<String?> notes(String tag) async {
    final body = (await readText(
      'https://raw.githubusercontent.com/maxzrb/PiliExo/$tag/'
      'version/release-notes-$tag.md',
    ))?.trim();
    // 代理的登录页和拦截页也可能返回 HTTP 200。
    if (body == null || !RegExp(r'^\[(新增|更改|修复|同步)\]').hasMatch(body)) {
      return null;
    }
    return body;
  }

  Future<Map<String, dynamic>?> latest(ReleaseVersion current) async {
    final text = await readText('$_releases/latest/download/SHA256SUMS.txt');
    if (text == null) return null;

    ReleaseVersion? version;
    final assets = <String, Map<String, String>>{};
    for (final line in text.trim().split(RegExp(r'\r?\n'))) {
      final match = _checksum.firstMatch(line);
      if (match == null) return null;
      final tag = match[3]!;
      final abi = match[4]!;
      version ??= ReleaseVersion.tryParse(tag);
      if (version == null || version.tag != tag || assets.containsKey(abi)) {
        return null;
      }
      final name = match[2]!;
      assets[abi] = {
        'name': name,
        'digest': 'sha256:${match[1]!.toLowerCase()}',
        'browser_download_url': '$_releases/download/$tag/$name',
      };
    }
    // 清单不完整或混入另一个版本时，不能据此提示已是最新或提供安装。
    if (version == null || assets.length != 2) return null;
    return {
      'tag_name': version.tag,
      'assets': assets.values.toList(),
      if (version.compareTo(current) > 0) 'body': await notes(version.tag),
    };
  }
}
