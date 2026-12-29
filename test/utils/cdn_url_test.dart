import 'package:PiliPlus/models/common/video/cdn_type.dart';
import 'package:PiliPlus/models/video/play/url.dart';
import 'package:PiliPlus/utils/default_settings.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/upstream_20261229/samples.dart';

void main() {
  final urls = Map<String, String>.from(samples['cdn']['urls']);
  final defaults = createDefaultSettingValues();
  for (final (i, row) in (samples['cdn']['cases'] as List).indexed) {
    test('分轨原址和镜像候选 $row', () {
      VideoUtils.cdnService = CDNService.values.byName(
        defaults['CDNService'] as String,
      );
      VideoUtils.disableAudioCDN =
          row['mode'] == 'default' && defaults['disableAudioCDN'] as bool;
      final original = (row['urls'] as List).map((id) => urls[id]!).toList();
      final result = VideoUtils.getCdnUrls(original, isAudio: true);
      expect(result.first, urls[expected['cdn'][i]]);
      expect(result, containsAll(original));
      expect(
        result.toSet(),
        everyElement(
          isIn([
            ...original,
            if (original.contains(urls['valid'])) urls['mirror-valid'],
          ]),
        ),
      );
    });
  }

  test('自定义域名保留缺少签名参数的地址', () {
    final url = urls['missing']!.replaceFirst(
      'c.edge.mountaintoys.cn',
      'upos-sz-mirrorcos.bilivideo.com',
    );
    VideoUtils.customCdnHost = 'mirror.example.org';
    VideoUtils.cdnService = CDNService.ali;
    expect(VideoUtils.getCdnUrls([url]), [url]);
  });
  const cosov =
      'https://upos-sz-mirrorcosov.bilivideo.com/upgcxcode/01/video.m4s'
      '?os=cosovbv&upsig=cosov-signature';
  const akamai =
      'https://upos-hz-mirrorakam.akamaized.net/upgcxcode/01/video.m4s'
      '?os=akam&upsig=akamai-signature&hdnts=exp%3D123~hmac%3Dabc&x=one%2btwo';
  const mcdn = 'https://example.mcdn.bilivideo.cn:4483/v1/resource/video.m4s';
  const mcdnAudio =
      'https://xy115x238x200x47xy.mcdn.bilivideo.cn:8082/v1/resource/upgcxcode/'
      '61/60/44695946061/44695946061-1-30280.m4s'
      '?e=expires&os=mcdn&upsig=relay-signature';
  const mountainAudio =
      'https://svxs2w.edge.mountaintoys.cn:4483/upgcxcode/'
      '61/60/44695946061/44695946061-1-30280.m4s'
      '?e=expires&os=mcdn&upsig=mountain-signature';
  const expectedAliAudio =
      'https://upos-sz-mirrorali.bilivideo.com/upgcxcode/'
      '61/60/44695946061/44695946061-1-30280.m4s'
      '?e=expires&os=mcdn&upsig=mountain-signature';
  const aliPcdn =
      'https://upos-sz-mirrorali.bilivideo.com:4483/upgcxcode/01/video.m4s'
      '?os=ali&upsig=ali-signature';
  const expectedAliMirror =
      'https://upos-sz-mirrorali.bilivideo.com/upgcxcode/01/video.m4s'
      '?os=ali&upsig=ali-signature';

  setUp(() {
    VideoUtils.cdnService = CDNService.akamai;
    VideoUtils.customCdnHost = null;
    VideoUtils.disableAudioCDN = false;
  });

  test('重新取址不跨配音、资源、编码或音质', () {
    VideoUtils.cdnService = CDNService.baseUrl;
    VideoUtils.disableAudioCDN = true;
    VideoUtils.customCdnHost = null;
    AudioItem track(int id, String file, [String codec = 'aac']) =>
        AudioItem.fromJson({
          'id': id,
          'codecs': codec,
          'base_url': 'https://example.org/upgcxcode/$file.m4s?new=1',
        });
    final original = track(30280, 'a');
    final fresh = track(30280, 'a')
      ..baseUrl = 'https://cdn.example.org/upgcxcode/a.m4s?new=2';
    final info = PlayUrlModel(
      dash: Dash(
        audio: [
          track(30216, 'a'),
          track(30280, 'b'),
          track(30280, 'a', 'flac'),
        ],
      ),
    )..curLanguage = 'en';
    expect(VideoUtils.refreshedAudioUrls(info, original, 'en'), isEmpty);
    info.dash!.audio!.add(fresh);
    expect(VideoUtils.refreshedAudioUrls(info, original, ''), isEmpty);
    expect(VideoUtils.refreshedAudioUrls(info, original, 'en'), [
      fresh.baseUrl,
    ]);
  });

  test('Akamai selects its signed backup without changing any bytes', () {
    expect(VideoUtils.getCdnUrl([cosov, akamai]), akamai);
  });

  test('Akamai keeps a signed primary URL', () {
    expect(VideoUtils.getCdnUrl([akamai, cosov]), akamai);
  });

  test('Akamai finds its backup after a relay URL', () {
    expect(VideoUtils.getCdnUrl([mcdn, cosov, akamai]), akamai);
  });

  test('missing Akamai backup preserves the original primary URL', () {
    expect(VideoUtils.getCdnUrl([cosov]), cosov);
    expect(VideoUtils.getCdnUrl([mcdn, cosov]), mcdn);
  });

  test('Akamai selects the signed audio backup too', () {
    expect(VideoUtils.getCdnUrl([cosov, akamai], isAudio: true), akamai);
  });

  test('disabled audio CDN still keeps the original audio mirror', () {
    VideoUtils.disableAudioCDN = true;
    expect(VideoUtils.getCdnUrl([cosov, akamai], isAudio: true), cosov);
    expect(VideoUtils.getCdnUrl([cosov, akamai]), akamai);
  });

  test('backup URL keeps the original PCDN relay when no mirror exists', () {
    VideoUtils.cdnService = CDNService.backupUrl;
    final chosen = VideoUtils.getCdnUrl(
      [mcdnAudio, mountainAudio],
      defaultCDNService: CDNService.backupUrl,
      isAudio: true,
    );
    expect(chosen, mountainAudio);
    expect(Uri.parse(chosen).host, isNot(CDNService.ali.host));

    final routes = VideoUtils.getCdnUrls(
      [mcdnAudio, mountainAudio],
      isAudio: true,
    );
    expect(routes.first, mountainAudio);
    expect(
      routes.where(
        (url) =>
            url.contains('${CDNService.ali.host}:4483') ||
            url.contains('${CDNService.ali.host}:8082'),
      ),
      isEmpty,
    );
  });

  test('configured cloud mirrors remove the PCDN port and keep signature', () {
    for (final service in [CDNService.ali, CDNService.cos, CDNService.hw]) {
      final chosen = VideoUtils.getCdnUrl(
        [mcdnAudio, mountainAudio],
        defaultCDNService: service,
        isAudio: true,
      );
      final uri = Uri.parse(chosen);
      expect(uri.host, service.host);
      expect(uri.port, 443);
      expect(uri.hasPort, isFalse);
      expect(uri.queryParameters['upsig'], 'mountain-signature');
      expect(uri.queryParameters['os'], 'mcdn');
      expect(
        chosen,
        Uri.parse(mountainAudio)
            .replace(scheme: 'https', host: service.host, port: 443)
            .toString(),
      );
    }
  });

  test('nonstandard-port mirror URL is repaired or skipped for backup', () {
    expect(
      VideoUtils.getCdnUrl(
        [aliPcdn],
        defaultCDNService: CDNService.backupUrl,
      ),
      expectedAliMirror,
    );
    expect(
      VideoUtils.getCdnUrl(
        [aliPcdn, cosov],
        defaultCDNService: CDNService.backupUrl,
      ),
      cosov,
    );
  });

  test('disabled audio CDN keeps the relay instead of mixing ports', () {
    VideoUtils.disableAudioCDN = true;
    expect(
      VideoUtils.getCdnUrl(
        [mcdnAudio, mountainAudio],
        defaultCDNService: CDNService.ali,
        isAudio: true,
      ),
      mountainAudio,
    );
    expect(
      VideoUtils.getCdnUrl(
        [aliPcdn],
        defaultCDNService: CDNService.ali,
        isAudio: true,
      ),
      expectedAliMirror,
    );
    expect(
      VideoUtils.getCdnUrl(
        [mcdnAudio, mountainAudio],
        defaultCDNService: CDNService.ali,
      ),
      expectedAliAudio,
    );
  });

  test('base and backup selection retain their existing behavior', () {
    expect(
      VideoUtils.getCdnUrl([
        mcdn,
        cosov,
        akamai,
      ], defaultCDNService: CDNService.baseUrl),
      mcdn,
    );
    expect(
      VideoUtils.getCdnUrl([
        mcdn,
        cosov,
        akamai,
      ], defaultCDNService: CDNService.backupUrl),
      cosov,
    );
  });

  test('other configured mirrors retain their existing behavior', () {
    expect(
      VideoUtils.getCdnUrl([cosov, akamai], defaultCDNService: CDNService.ali),
      Uri.parse(cosov).replace(host: CDNService.ali.host).toString(),
    );
  });

  test('Akamai hostname must match exactly', () {
    const lookalike =
        'https://upos-hz-mirrorakam.akamaized.net.example.com/video.m4s';
    expect(VideoUtils.getCdnUrl([cosov, lookalike, akamai]), akamai);
    expect(VideoUtils.getCdnUrl([cosov, lookalike]), cosov);
  });

  test(
    'normalizes CDN domains without keeping query strings or credentials',
    () {
      expect(
        VideoUtils.normalizeCdnHost(
          ' https://CN-SH-CT-01-01.bilivideo.com/upgcxcode/1?x=2 ',
        ),
        'cn-sh-ct-01-01.bilivideo.com',
      );
      expect(VideoUtils.normalizeCdnHost('cdn.example.com/extra'), isNull);
      expect(
        VideoUtils.normalizeCdnHost('https://user@cdn.example.com'),
        isNull,
      );
      expect(VideoUtils.normalizeCdnHost('ftp://cdn.example.com'), isNull);
    },
  );

  test('selects the exact signed URL for a configured regional host', () {
    const host = 'cn-sh-ct-01-01.bilivideo.com';
    const signed =
        'https://$host/upgcxcode/01/video.m4s?upsig=regional-signature&x=one%2btwo';
    VideoUtils.customCdnHost = host;
    expect(VideoUtils.getCdnUrl([cosov, signed, akamai]), signed);
  });

  test('uses the regional host with the original mirror URL as a fallback', () {
    const host = 'cn-sh-ct-01-01.bilivideo.com';
    VideoUtils.customCdnHost = host;
    final routes = VideoUtils.getCdnUrls([cosov, akamai]);
    expect(routes.first, Uri.parse(cosov).replace(host: host).toString());
    expect(routes, containsAll([cosov, akamai]));
    expect(
      VideoUtils.getCdnUrl([
        cosov,
        akamai,
      ], defaultCDNService: CDNService.akamai),
      akamai,
    );
  });

  test('custom hosts do not affect audio with CDN replacement disabled', () {
    VideoUtils.customCdnHost = 'cn-sh-ct-01-01.bilivideo.com';
    VideoUtils.disableAudioCDN = true;
    expect(VideoUtils.getCdnUrl([cosov, akamai], isAudio: true), cosov);
  });

  test(
    'custom hosts are not used to rewrite Akamai-only media or API URLs',
    () {
      VideoUtils.cdnService = CDNService.baseUrl;
      VideoUtils.customCdnHost = 'cn-sh-ct-01-01.bilivideo.com';
      const api = 'https://bvc.bilivideo.com/pbp/data';
      expect(VideoUtils.getCdnUrl([akamai]), akamai);
      expect(VideoUtils.getCdnUrl([api]), api);
    },
  );
}
