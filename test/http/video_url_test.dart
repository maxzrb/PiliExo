import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:PiliPlus/http/api.dart';
import 'package:PiliPlus/http/dynamics.dart';
import 'package:PiliPlus/http/member.dart';
import 'package:PiliPlus/models/dynamics/result.dart';
import 'package:PiliPlus/utils/global_data.dart';
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:PiliPlus/utils/wbi_sign.dart';
import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/http/login.dart';
import 'package:PiliPlus/grpc/bilibili/metadata/device.pb.dart';
import 'package:PiliPlus/grpc/bilibili/metadata.pb.dart';
import 'package:PiliPlus/utils/login_utils.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/video.dart';
import 'package:PiliPlus/models/common/account_type.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/common/video/cdn_type.dart';
import 'package:PiliPlus/models/common/video/video_decode_type.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
import 'package:PiliPlus/models/video/play/url.dart';
import 'package:PiliPlus/models_new/history/list.dart';
import 'package:PiliPlus/pages/history/widgets/item.dart' show onPushHistory;
import 'package:PiliPlus/pages/mine/widgets/history_item.dart';
import 'package:PiliPlus/pages/video/controller.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/accounts/account.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:dio/dio.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

import '../fixtures/upstream_20261229/samples.dart';

class _PlayUrlAdapter implements HttpClientAdapter {
  final responses = <Map<String, dynamic>>[];
  // 跨账号续播会并发取流和查询观看记录，按接口匹配独立响应。
  final responsesByPath = <String, Map<String, dynamic>>{};
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final response =
        responsesByPath.remove(options.path) ??
        (responses.isNotEmpty
            ? responses.removeAt(0)
            : throw StateError('固定响应已用完，禁止额外请求'));
    return ResponseBody.fromString(
      jsonEncode(response),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _DubPlayer extends Fake implements PlPlayerController {
  @override
  final brightness = 0.0.obs;
  @override
  final int cacheAudioQa = AudioQuality.k192.code;
  @override
  int? cacheVideoQa = 80;
  @override
  final enableSponsorBlock = false;
  @override
  final enableBlock = false;
  @override
  final showViewPoints = false;
  @override
  final showDmChart = false;
  @override
  final tryLook = false;
  @override
  final enableAudioNormalization = false;
  @override
  final processing = false;
  @override
  final playWhenReady = false;
  @override
  final isPlaying = false;
  @override
  Duration currentPosition = const Duration(seconds: 42);

  AudioTrackSwitchResult audioSwitchResult = AudioTrackSwitchResult.unavailable;
  final audioSwitchUrls = <String>[];
  MpvAudioSource? activeAudio;

  @override
  Future<AudioTrackSwitchResult> switchPlaybackAudioTrack(
    HdrTrackSource track, {
    MpvAudioSource? mpvAudio,
    required bool Function() canApply,
  }) async {
    expect(canApply(), isTrue);
    audioSwitchUrls.add(track.urls.first);
    activeAudio = mpvAudio;
    return audioSwitchResult;
  }
}

class _DubPage extends VideoDetailController {
  _DubPage(_DubPlayer player, PlayUrlModel original)
    : super(playerController: player) {
    bvid = 'BV12gYjzxEix';
    args = {};
    cid = 32230671121.obs;
    videoType = VideoType.ugc;
    isFileSource = false;
    videoState.value = true;
    data = original;
    firstVideo = original.dash!.video!.single;
    languages.value = original.language!.items;
    currLang.value = original.curLanguage;
    currentVideoQa.value = VideoQuality.fromCode(80);
    currentDecodeFormats = VideoDecodeFormatType.AVC;
    currentAudioQa = AudioQuality.k192;
  }

  final loads = <(String?, Duration?, bool?)>[];

  @override
  Future<void>? initPlayerIfNeeded(bool autoFullScreenFlag) => null;

  @override
  Future<void> playerInit({
    bool? autoplay,
    bool autoFullScreenFlag = false,
    Duration? resumePosition,
  }) async {
    loads.add((firstAudio?.baseUrl, resumePosition, autoplay));
  }
}

// 两个语言均用常见音质 ID。切换语言时应根据本次响应选择音频地址。
Map<String, dynamic> _dubResponse(
  String language,
  List<int> audioIds, {
  String? videoUrl,
  bool changesMouth = false,
}) => {
  'cur_language': language,
  'language': {
    'support': true,
    'items': [
      {
        'lang': 'en',
        'title': 'English',
        'production_type': 2,
        'video_mouth_shape_change': changesMouth,
      },
    ],
  },
  'dash': {
    'video': [
      {
        'id': 80,
        'codecs': 'avc1.640034',
        'base_url': videoUrl ?? 'https://example.com/video/$language.m4s',
      },
    ],
    'audio': [
      for (final id in audioIds)
        {
          'id': id,
          'base_url': 'https://example.com/audio/$language-$id.m4s',
        },
    ],
  },
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  final adapter = _PlayUrlAdapter();

  setUpAll(() async {
    // 使用临时存储，所有请求由内存适配器响应。
    directory = await Directory.systemTemp.createTemp('ogv-test-');
    Hive.init(directory.path);
    GStorage.regAdapter();
    Accounts.account = await Hive.openBox<LoginAccount>('account');
    GStorage.setting = await Hive.openBox('setting');
    GStorage.localCache = await Hive.openBox('localCache');
    await GStorage.setting.put(SettingBoxKey.enableHttp2, false);
    await GStorage.setting.put(SettingBoxKey.retryCount, 0);
    await GStorage.localCache.putAll({
      LocalCacheKey.timeStamp: DateTime.now().millisecondsSinceEpoch,
      LocalCacheKey.mixinKey: '0123456789abcdef0123456789abcdef',
    });
    Request();
    Request.dio.httpClientAdapter = adapter;
  });

  setUp(() {
    adapter.responses.clear();
    adapter.responsesByPath.clear();
    adapter.requests.clear();
    Accounts.accountMode[AccountType.video.index] = AnonymousAccount();
  });

  tearDownAll(() async {
    Request.dio.close();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  final network = samples['network'];
  final ref = expected['network'];
  test('热门页保留过滤前条数与服务端终点，黑名单仍生效', () async {
    final blocked = GlobalData().blackMids;
    addTearDown(() => GlobalData().blackMids = blocked);
    GlobalData().blackMids = {1};
    for (final last in [false, true]) {
      adapter.responses.add({
        'code': 0,
        'data': {
          'list': [samples['cards']['item']],
          'no_more': last,
        },
      });
      final result = await VideoHttp.hotVideoList(pn: 1, ps: 20);
      expect(result.data.rawCount, 1);
      expect(result.data.noMore, last);
      expect(result.data.list, isEmpty);
    }
  });
  test('全局原图优先于缩略图请求，仍升级到 HTTPS', () {
    final original = GlobalData().imgQuality;
    addTearDown(() => GlobalData().imgQuality = original);
    GlobalData().imgQuality = 100;
    expect(ImageUtils.thumbnailUrl(network['image'], 50), ref['image']);
  });
  test('WBI 跨月同日过期，失败可重试，并发合并且成功后复用', () async {
    final cache = GStorage.localCache;
    final saved = cache.toMap();
    addTearDown(() => cache.putAll(saved));
    final now = DateTime.now();
    final old = DateTime(now.year - 4, now.month, now.day);
    await cache.put(LocalCacheKey.timeStamp, old.millisecondsSinceEpoch);
    adapter.responses.addAll(
      (network['wbi'] as List).cast<Map<String, dynamic>>(),
    );
    expect(await WbiSign.getWbiKeys(), isEmpty);
    expect(cache.get(LocalCacheKey.timeStamp), old.millisecondsSinceEpoch);
    final a = WbiSign.getWbiKeys();
    final b = WbiSign.getWbiKeys();
    expect(await a, ref['wbi']);
    expect(await b, ref['wbi']);
    expect(await WbiSign.getWbiKeys(), ref['wbi']);
    expect(adapter.requests, hasLength(2));
    await cache.put(LocalCacheKey.timeStamp, old.millisecondsSinceEpoch);
    adapter.responses.add(network['wbi'][1]);
    expect(await WbiSign.getWbiKeys(), ref['wbi']);
    expect(adapter.requests, hasLength(3));
  });
  for (final feed in [true, false]) {
    for (final (i, cursor) in (network['offsets'] as List).indexed) {
      test('过滤空页只跟随前进的游标 feed=$feed offset=[$cursor]', () async {
        final old = (
          DynamicsDataModel.enableFilter,
          DynamicsDataModel.banWordForDyn,
          DynamicsDataModel.antiGoodsDyn,
        );
        addTearDown(() {
          DynamicsDataModel.enableFilter = old.$1;
          DynamicsDataModel.banWordForDyn = old.$2;
          DynamicsDataModel.antiGoodsDyn = old.$3;
        });
        DynamicsDataModel.enableFilter = true;
        DynamicsDataModel.banWordForDyn = RegExp('^');
        DynamicsDataModel.antiGoodsDyn = false;
        adapter.responses.addAll([
          {
            'code': 0,
            'data': {
              'has_more': true,
              'offset': cursor,
              'items': [
                {'id_str': '1'},
              ],
            },
          },
          {
            'code': 0,
            'data': {'has_more': false, 'offset': 'end', 'items': []},
          },
        ]);
        final result = feed
            ? await DynamicsHttp.followDynamic(offset: 'same')
            : await MemberHttp.memberDynamic(mid: 1, offset: 'same');
        expect(result.isSuccess, isTrue);
        expect(adapter.requests.length, ref['requests'][i]);
      });
    }
  }

  final input = jsonDecode(
    File('test/fixtures/upstream_20261104/input.json')
        .readAsStringSync(encoding: utf8),
  );
  final reference = jsonDecode(
    File('test/fixtures/upstream_20261104/reference.json')
        .readAsStringSync(encoding: utf8),
  );
  for (var i = 0; i < (input['video'] as List).length; i++) {
    final sample = input['video'][i];
    test('固定样例：${sample['name']}', () async {
      adapter.responses.addAll(
        (sample['responses'] as List).cast<Map<String, dynamic>>(),
      );
      final result = await VideoHttp.videoUrl(
        cid: 123,
        qn: 129,
        epid: 456,
        seasonId: 789,
        tryLook: false,
        videoType: VideoType.values.byName(sample['type']),
        language: 'zh-Hans',
        voiceBalance: true,
      );
      expect({
        'requests': adapter.requests
            .map(
              (request) => {
                'path': request.path,
                'method': request.method,
                'bizType': request.queryParameters['biz_type'],
                'epid': request.queryParameters['ep_id'],
                'qn': request.queryParameters['qn'],
                'language': request.queryParameters['cur_language'],
                'voiceBalance': request.queryParameters['voice_balance'],
                'hasBody': request.data != null,
                'fnval': request.queryParameters['fnval'],
              },
            )
            .toList(),
        'quality': result.dataOrNull?.quality,
        'progress': result.dataOrNull?.lastPlayTime,
        'error': result is Error ? result.errMsg : null,
      }, reference['video'][i]);
      expect(adapter.responses, isEmpty);
    });
  }

  // 固定样例仅验证真实播放函数的拒绝响应处理，不代表平台实播验收。
  final accessInput = jsonDecode(
    File('test/fixtures/playback_access_boundary/input.json')
        .readAsStringSync(encoding: utf8),
  ) as List;
  final accessReference = jsonDecode(
    File('test/fixtures/playback_access_boundary/reference.json')
        .readAsStringSync(encoding: utf8),
  ) as List;
  for (var i = 0; i < accessInput.length; i++) {
    final sample = accessInput[i];
    test('播放权限固定样例：${sample['name']}', () async {
      adapter.responses.addAll(
        (sample['responses'] as List).cast<Map<String, dynamic>>(),
      );
      final result = await VideoHttp.videoUrl(
        cid: 123,
        qn: 80,
        tryLook: sample['tryLook'] as bool,
        videoType: VideoType.values.byName(sample['type']),
      );
      final data = result.dataOrNull;
      expect({
        'name': sample['name'],
        'requests': adapter.requests.length,
        'tryLookSent': adapter.requests.single.queryParameters['try_look'] == 1,
        'isError': result is Error,
        'mentionsCharge':
            result is Error && (result.errMsg?.contains('充电') ?? false),
        'hasPlayModel': data != null,
        'videoStreams': data?.dash?.video?.length ?? 0,
        'segments': data?.durl?.length ?? 0,
      }, accessReference[i]);
      expect(adapter.responses, isEmpty);
    });
  }

  group('历史记录续播', () {
    final data = jsonDecode(
      File('test/fixtures/history_progress.json').readAsStringSync(),
    );
    final ref = jsonDecode(
      File('test/ref/fate/history-progress').readAsStringSync(),
    );
    final rows = (data['rows'] as List).cast<Map<String, dynamic>>();

    Future<void> setupRoutes(WidgetTester tester, {Widget? home}) async {
      addTearDown(Get.reset);
      await tester.pumpWidget(
        GetMaterialApp(
          builder: FlutterSmartDialog.init(),
          home: Scaffold(body: home ?? const Text('历史记录')),
          getPages: [
            GetPage(
              name: '/videoV',
              page: () => const Scaffold(body: Text('播放页')),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
    }

    // 截获播放页收到的实际参数。请求、剧集选择和导航均走正式入口。
    Future<Map> open(WidgetTester tester, HistoryItemModel item) async {
      if (item.history.business == 'pgc') {
        adapter.responses.add({'code': 0, 'result': data['season']});
      } else if (item.history.business == 'cheese') {
        adapter.responses.add({'code': 0, 'data': data['season']});
      } else if (item.history.cid == null) {
        adapter.responses.add({'code': 0, 'data': data['parts']});
      }
      final pending = onPushHistory(item);
      await tester.pumpAndSettle();
      expect(find.text('播放页'), findsOneWidget);
      final args = Map.of(Get.arguments as Map);
      Get.back();
      await tester.pumpAndSettle();
      await pending;
      expect(adapter.responses, isEmpty);
      return args;
    }

    for (final (i, row) in rows.indexed) {
      testWidgets('同一条目只传一次，刷新后的新条目可重新续播 #$i', (tester) async {
        await setupRoutes(tester);
        final item = HistoryItemModel.fromJson(row);
        final first = ref['first'][i];
        expect(item.playbackProgress, first);
        final initial = <String, dynamic>{'progress': ?first};
        for (final (entry, expected) in [
          (item, initial),
          (item, ref['reopen']),
          (HistoryItemModel.fromJson(row), initial),
        ]) {
          final args = await open(tester, entry);
          expect(args['cid'], ref['cid'][i]);
          expect((args['videoType'] as VideoType).name, ref['type'][i]);
          expect({
            if (args.containsKey('progress')) 'progress': args['progress'],
          }, expected);
          expect(entry.progress, row['progress']);
        }
      });
    }

    for (final i in [0, 5, 6]) {
      testWidgets('我的历史卡片返回后才刷新 #$i', (tester) async {
        final item = HistoryItemModel.fromJson(rows[i]);
        var refreshes = 0;
        await setupRoutes(
          tester,
          home: MineHistoryItem(
            item: item,
            onPop: () => refreshes++,
          ),
        );
        if (i != 0) {
          adapter.responses.add({
            'code': 0,
            (i == 5 ? 'result' : 'data'): data['season'],
          });
        }
        await tester.tap(find.byType(MineHistoryItem));
        await tester.pumpAndSettle();
        expect(find.text('播放页'), findsOneWidget);
        expect(Get.arguments['progress'], ref['first'][i]);
        final during = refreshes;
        Get.back();
        await tester.pumpAndSettle();
        expect([during, refreshes], ref['mineRefreshes']);
      });
    }

    for (final i in [4, 5, 6]) {
      testWidgets('分 P 或剧集未解析成功，重试仍带原进度 #$i', (tester) async {
        await setupRoutes(tester);
        final item = HistoryItemModel.fromJson(rows[i]);
        adapter.responses.add({'code': -1, 'message': '本次加载失败'});
        final pending = onPushHistory(item);
        await tester.pumpAndSettle();
        await pending;
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();
        expect(find.text('播放页'), findsNothing);
        expect(adapter.requests, hasLength(1));
        final args = await open(tester, item);
        expect(args['progress'], ref['first'][i]);
      });
    }

    testWidgets('无效课程链接不消耗进度，显式时间链接仍然每次有效', (tester) async {
      await setupRoutes(tester);
      final item = HistoryItemModel.fromJson(rows.last)..uri = 'invalid';
      await onPushHistory(item);
      expect(adapter.requests, isEmpty);
      item.uri = rows.last['uri'];
      expect((await open(tester, item))['progress'], ref['first'].last);
      for (var i = 0; i < 2; i++) {
        adapter.responses.add({'code': 0, 'result': data['season']});
        expect(PageUtils.viewPgcFromUri('ep700', progress: 12000), isTrue);
        await tester.pumpAndSettle();
        expect(Get.arguments['progress'], 12000);
        Get.back();
        await tester.pumpAndSettle();
      }
    });

    testWidgets('课程整季链接按季请求，历史与普通入口保持原有定位', (tester) async {
      await setupRoutes(tester);
      final item = HistoryItemModel.fromJson(rows.last)
        ..uri = data['courseLink'];
      expect((await open(tester, item))['progress'], ref['first'].last);
      adapter.responses.add({'code': 0, 'data': data['season']});
      expect(
        PageUtils.viewPgcFromUri(item.uri!, isPgc: false, progress: 12000),
        isTrue,
      );
      await tester.pumpAndSettle();
      expect(Get.arguments['progress'], 12000);
      expect(Get.arguments['cid'], ref['cid'].last);
      for (final request in adapter.requests) {
        expect(request.queryParameters['season_id'], ref['courseSeason']);
        expect(request.queryParameters.containsKey('ep_id'), isFalse);
      }
      Get.back();
      await tester.pumpAndSettle();
    });

    for (final separate in [false, true]) {
      testWidgets('再次打开由记录账号决定续播点，跨账号=$separate', (tester) async {
        await setupRoutes(tester);
        final item = HistoryItemModel.fromJson(rows.first);
        LoginAccount account(String mid) => LoginAccount(
          BiliCookieJar.fromJson({'DedeUserID': mid, 'bili_jct': 'csrf'}),
          'test-key',
          'test-refresh',
        );
        final old = Accounts.heartbeat;
        addTearDown(
          () => Accounts.accountMode[AccountType.heartbeat.index] = old,
        );
        Accounts.accountMode[AccountType.video.index] = account('123');
        Accounts.accountMode[AccountType.heartbeat.index] = separate
            ? account('234')
            : Accounts.video;
        final points = <int?>[];
        for (var visit = 0; visit < 2; visit++) {
          final args = await open(tester, item);
          final original = _dubResponse('', [30280])
            ..['last_play_cid'] = item.history.cid
            ..['last_play_time'] = data['resume']['stream'];
          final page = _DubPage(_DubPlayer(), PlayUrlModel.fromJson(original))
            ..args.addAll(args);
          if (separate && visit == 1) {
            adapter.responsesByPath[Api.playInfo] = {
              'code': 0,
              'data': {
                'last_play_cid': item.history.cid,
                'last_play_time': data['resume']['recording'],
              },
            };
          }
          adapter.responses.add({'code': 0, 'data': original});
          await tester.runAsync(page.queryVideoUrl);
          points.add(page.defaultST?.inMilliseconds);
        }
        expect(points, ref[separate ? 'differentAccounts' : 'sameAccount']);
        expect(
          adapter.requests.where((r) => r.path == Api.playInfo),
          hasLength(separate ? 1 : 0),
        );
      });
    }
  });

  group('配音语言', () {
    setUp(() {
      Accounts.accountMode[AccountType.video.index] = LoginAccount(
        BiliCookieJar.fromJson({'DedeUserID': '123', 'bili_jct': 'csrf'}),
        'access-key',
        'refresh-token',
      );
    });

    test('首次进入和切换分 P 都请求原声', () async {
      final original = _dubResponse('', [30280])..remove('cur_language');
      final dubbed = _dubResponse('en', [30232]);
      final page = _DubPage(_DubPlayer(), PlayUrlModel.fromJson(original));
      adapter.responses.addAll([
        {'code': 0, 'data': original},
        {'code': 0, 'data': dubbed},
        {'code': 0, 'data': original},
      ]);

      await page.queryVideoUrl();
      await page.setLanguage('en');
      expect(page.currLang.value, 'en');
      page.onReset();
      page.cid.value += 1;
      await page.queryVideoUrl();

      expect(page.currLang.value ?? '', '');
      expect(page.firstAudio?.baseUrl, 'https://example.com/audio/-30280.m4s');
      expect(
        adapter.requests.map(
          (request) => request.queryParameters['cur_language'],
        ),
        ['', 'en', ''],
      );
    });

    test('切换配音保留暂停、进度和首选音质，恢复原声时重新应用首选档', () async {
      final player = _DubPlayer();
      final original = _dubResponse('', [30232, 30280]);
      final page = _DubPage(player, PlayUrlModel.fromJson(original));
      adapter.responses.addAll([
        {
          'code': 0,
          'data': _dubResponse('en', [30232]),
        },
        {'code': 0, 'data': original},
      ]);
      expect(page.audioLanguageOptions.map((item) => item.title), [
        '原声',
        'English（AI）',
      ]);

      await page.setLanguage('en');
      expect(page.currLang.value, 'en');
      expect(page.currentAudioQa, AudioQuality.k132);
      expect(player.cacheAudioQa, AudioQuality.k192.code);
      expect(page.loads.single, (
        'https://example.com/audio/en-30232.m4s',
        const Duration(seconds: 42),
        false,
      ));

      player.currentPosition = const Duration(seconds: 57);
      await page.setLanguage('');
      expect(page.currLang.value, '');
      expect(page.currentAudioQa, AudioQuality.k192);
      expect(page.loads.last, (
        'https://example.com/audio/-30280.m4s',
        const Duration(seconds: 57),
        false,
      ));
      expect(
        adapter.requests.map(
          (request) => request.queryParameters['cur_language'],
        ),
        ['en', ''],
      );
      expect(player.audioSwitchUrls, isEmpty);
    });

    const videoPath = '/upgcxcode/21/11/32230671121/32230671121-1-30080.m4s';
    final sameVideoOriginal = _dubResponse(
      '',
      [30280],
      videoUrl: 'https://a.bilivideo.com$videoPath?deadline=1',
    );
    final sameVideoDubbed = _dubResponse(
      'en',
      [30232],
      videoUrl: 'https://b.bilivideo.com$videoPath?deadline=2',
    );

    test('相同视频分轨换 CDN 时原地切换配音和原声', () async {
      final player = _DubPlayer()
        ..audioSwitchResult = AudioTrackSwitchResult.switched;
      final page = _DubPage(player, PlayUrlModel.fromJson(sameVideoOriginal));
      adapter.responses.addAll([
        {'code': 0, 'data': sameVideoDubbed},
        {'code': 0, 'data': sameVideoOriginal},
      ]);

      await page.setLanguage('en');
      expect(page.currLang.value, 'en');
      await page.setLanguage('');
      expect(page.currLang.value, '');
      expect(player.audioSwitchUrls, [
        'https://example.com/audio/en-30232.m4s',
        'https://example.com/audio/-30280.m4s',
      ]);
      expect(page.loads, isEmpty);
    });

    test('分轨地址刷新保留当前配音和音质，换分 P 后旧请求失效', () async {
      final previous = VideoUtils.cdnService;
      addTearDown(() => VideoUtils.cdnService = previous);
      VideoUtils.cdnService = CDNService.baseUrl;
      final player = _DubPlayer()
        ..audioSwitchResult = AudioTrackSwitchResult.switched;
      final page = _DubPage(player, PlayUrlModel.fromJson(sameVideoOriginal));
      final fresh = _dubResponse('en', [30280, 30232]);
      const url = 'https://example.com/audio/en-30232.m4s?new=1';
      const backup = 'https://backup.example.com/audio/en-30232.m4s';
      fresh['dash']['audio'][1]['base_url'] = url;
      fresh['dash']['audio'][1]['backup_url'] = [backup];
      adapter.responses.addAll([
        {'code': 0, 'data': sameVideoDubbed},
        {'code': 0, 'data': fresh},
      ]);
      await page.setLanguage('en');
      final source = player.activeAudio!;
      expect(source.urls.first, 'https://example.com/audio/en-30232.m4s');
      expect(await source.refresh(), [url, backup]);
      final params = adapter.requests.last.queryParameters;
      expect(params['cur_language'], 'en');
      expect(params['cid'].toString(), page.cid.value.toString());
      expect(params['bvid'], page.bvid);
      expect(page.loads, isEmpty);
      expect(page.currLang.value, 'en');
      expect(page.firstAudio?.id, 30232);
      page.onReset();
      page.cid.value++;
      expect(await source.refresh(), isEmpty);
      expect(adapter.requests, hasLength(2));
    });

    test('配音包含口型改动时重新加载声画并恢复进度', () async {
      final player = _DubPlayer()
        ..audioSwitchResult = AudioTrackSwitchResult.switched;
      final page = _DubPage(player, PlayUrlModel.fromJson(sameVideoOriginal));
      adapter.responses.add({
        'code': 0,
        'data': _dubResponse(
          'en',
          [30232],
          videoUrl: 'https://b.bilivideo.com$videoPath?deadline=2',
          changesMouth: true,
        ),
      });

      await page.setLanguage('en');
      expect(player.audioSwitchUrls, isEmpty);
      expect(page.loads.single.$2, const Duration(seconds: 42));
    });

    testWidgets('原地切轨失败时保留原声且不重载', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          builder: FlutterSmartDialog.init(),
          home: const SizedBox.shrink(),
        ),
      );
      final player = _DubPlayer()
        ..audioSwitchResult = AudioTrackSwitchResult.failed;
      final original = PlayUrlModel.fromJson(sameVideoOriginal);
      final page = _DubPage(player, original);
      adapter.responses.add({'code': 0, 'data': sameVideoDubbed});

      await tester.runAsync(() => page.setLanguage('en'));

      expect(page.data, same(original));
      expect(page.currLang.value, '');
      expect(page.loads, isEmpty);
      expect(page.switchingAudioLanguage.value, isFalse);
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });

    testWidgets('接口返回原声时不切换或重载当前播放', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          builder: FlutterSmartDialog.init(),
          home: const SizedBox.shrink(),
        ),
      );
      final original = _dubResponse('', [30232, 30280]);
      final page = _DubPage(_DubPlayer(), PlayUrlModel.fromJson(original));
      adapter.responses.add({'code': 0, 'data': original});

      await tester.runAsync(() => page.setLanguage('en'));

      expect(adapter.requests.single.queryParameters['cur_language'], 'en');
      expect(page.currLang.value, '');
      expect(page.currentAudioQa, AudioQuality.k192);
      expect(page.loads, isEmpty);
      expect(page.videoState.value, isTrue);
      expect(page.switchingAudioLanguage.value, isFalse);
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });
  });

  test('匿名网页 Cookie 获取成功或失败均保留 APP/gRPC 独立标识', () async {
    final anonymous = AnonymousAccount();
    final originalBuvid = anonymous.buvid;
    final originalHeaders = Map<String, String>.from(anonymous.grpcHeaders);
    adapter.responses.add({
      'code': 0,
      'data': {'b_3': 'web-b3', 'b_4': 'web-b4'},
    });
    await anonymous.refreshWebCookies();
    expect(anonymous.cookieJar.toJson(), containsPair('buvid3', 'web-b3'));
    expect(anonymous.cookieJar.toJson(), containsPair('buvid4', 'web-b4'));
    expect(adapter.requests.single.extra['account'], isA<NoAccount>());
    for (final response in [
      {'code': -1, 'message': '固定失败'},
      {
        'code': 0,
        'data': {'b_3': '', 'b_4': 'bad'},
      },
    ]) {
      adapter.responses.add(response);
      await anonymous.refreshWebCookies();
      expect(anonymous.cookieJar.toJson(), containsPair('buvid3', 'web-b3'));
    }
    expect(anonymous.buvid, originalBuvid);
    expect(anonymous.grpcHeaders, originalHeaders);
    expect(Pref.buvid, originalBuvid);
  });

  test('匿名与视频账号的 buvid 独立且各自同步 gRPC 元数据', () async {
    final account = LoginAccount(
      BiliCookieJar.fromJson({'DedeUserID': '123', 'bili_jct': 'csrf'}),
      'access-key',
      'refresh-token',
    );
    Accounts.accountMode[AccountType.video.index] = account;
    final oldBuvid = account.grpcHeaders['buvid'];
    await LoginUtils.setBuvid('XY-NEW-DEVICE-ID');
    expect(oldBuvid, isNot('XY-NEW-DEVICE-ID'));
    expect(LoginHttp.headers['buvid'], 'XY-NEW-DEVICE-ID');
    expect(account.grpcHeaders['buvid'], oldBuvid);
    account.buvid = 'XY-VIDEO-DEVICE-ID';
    await account.onChange();
    for (final current in {account, AnonymousAccount()}) {
      final expected = current == account
          ? 'XY-VIDEO-DEVICE-ID'
          : 'XY-NEW-DEVICE-ID';
      final headers = current.grpcHeaders;
      expect(headers['buvid'], expected);
      expect(
        Device.fromBuffer(base64Decode(headers['x-bili-device-bin']!)).buvid,
        expected,
      );
      expect(
        Metadata.fromBuffer(base64Decode(headers['x-bili-metadata-bin']!))
            .buvid,
        expected,
      );
    }
    expect(GStorage.setting.get(SettingBoxKey.buvid), 'XY-NEW-DEVICE-ID');
  });
}
