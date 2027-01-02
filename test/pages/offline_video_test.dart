import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/models/common/video/source_type.dart';
import 'package:PiliPlus/models/common/video/subtitle_pref_type.dart';
import 'package:PiliPlus/models_new/video/video_play_info/subtitle.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/models/common/video/video_type.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/pages/video/controller.dart';
import 'package:PiliPlus/pages/video/introduction/local/controller.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/data_source.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_status.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

import '../fixtures/upstream_20261229/samples.dart';

class _Intro extends LocalIntroController {
  _Intro(this._page);

  final VideoDetailController _page;

  @override
  VideoDetailController get videoDetailCtr => _page;
}

class _Player extends Fake implements PlPlayerController {
  int? sourceCid;
  @override
  bool processing = false;

  @override
  bool ownsVideo(String videoBvid, int videoCid) =>
      videoBvid == 'BV12gYjzxEix' && videoCid == sourceCid;

  @override
  final brightness = 0.0.obs;
  @override
  bool get enableBlock => false;
  @override
  bool get showViewPoints => false;
  @override
  bool get showDmChart => false;
  @override
  bool get isMedia3Hdr => false;
  @override
  Null get videoPlayerController => null;
  @override
  bool get preInitPlayer => false;

  @override
  final playerStatus = PlPlayerStatus(PlayerStatus.playing);

  Completer<void>? firstLoad;
  void Function()? onInit;
  final loads = <List<Object?>>[];

  // 只截获播放器加载边界，目录解析、续播和起播均走视频页正式逻辑。
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName != #setDataSource) {
      return super.noSuchMethod(invocation);
    }
    final source = invocation.positionalArguments.single as FileSource;
    final args = invocation.namedArguments;
    onInit = args[#onInit] as void Function()?;
    loads.add([
      args[#cid],
      source.videoSource.replaceAll('\\', '/'),
      source.audioSource?.replaceAll('\\', '/'),
      (args[#seekTo] as Duration?)?.inMilliseconds,
    ]);
    if (loads.length == 1 && firstLoad != null) return firstLoad!.future;
    return Future<void>.value();
  }
}

BiliDownloadEntryInfo _entry(Map<String, dynamic> input) =>
    BiliDownloadEntryInfo(
      mediaType: input['type'],
      hasDashAudio: input['audio'],
      typeTag: input['tag'],
      isCompleted: true,
      totalBytes: 100,
      downloadedBytes: 100,
      title: input['name'],
      cover: '',
      preferedVideoQuality: int.parse(input['tag']),
      guessedTotalBytes: 100,
      totalTimeMilli: 274000,
      danmakuCount: 0,
      avid: 100,
      bvid: 'BV12gYjzxEix',
      pageData: PageInfo(cid: input['cid'], page: 1, hasAlias: false, tid: 1),
    )..entryDirPath = input['dir'];

VideoDetailController _page(
  _Player player,
  BiliDownloadEntryInfo entry,
  String? oldDir,
) {
  final args = {
    'entry': entry,
    'sourceType': SourceType.file,
    'dirPath': ?oldDir,
  };
  return VideoDetailController(playerController: player)
    ..args = args
    ..aid = entry.avid
    ..bvid = entry.bvid
    ..cid = entry.cid.obs
    ..isVertical = false.obs
    ..videoType = VideoType.ugc
    ..isFileSource = true
    ..minVideoHeight = 200
    ..autoPlay = true
    ..initFileSource(args['entry'] as BiliDownloadEntryInfo);
}

void main() {
  final inputs = (jsonDecode(
    File('test/fixtures/offline-video.json').readAsStringSync(),
  ) as List).cast<Map<String, dynamic>>();
  final references = jsonDecode(
    File('test/ref/fate/offline-video').readAsStringSync(),
  ) as List;
  late Directory directory;
  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('offline-video-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
    GStorage.watchProgress = await Hive.openBox<int>('watchProgress');
  });
  setUp(() async {
    await GStorage.watchProgress.clear();
  });
  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  final subs = samples['subtitles'];
  final ref = expected['subtitles'];
  Future<LocalSubtitle> local(int id, String lan, {bool broken = false}) async {
    final sub = Subtitle(id: id, lan: lan).toLocal(directory.path);
    final file = File(sub.path);
    await file.create(recursive: true);
    await file.writeAsString(
      jsonEncode({
        'body': broken ? [null] : subs['body'],
      }),
    );
    return sub;
  }

  for (final kind in ['mixed', 'ai']) {
    for (final (i, mode) in (subs['modes'] as List).indexed) {
      test('离线字幕 $kind $mode：排除缺失文件并按偏好选轨', () async {
        await GStorage.setting.put(
          SettingBoxKey.subtitlePreferenceV2,
          SubtitlePrefType.values.byName(mode).index,
        );
        final player = _Player();
        final entry = _entry(inputs.first)
          ..subtitles = [
            Subtitle(id: 99, lan: 'zh').toLocal(directory.path),
            await local(1, subs['mixed'][0]),
            if (kind == 'mixed') await local(2, subs['mixed'][1]),
          ];
        final page = _page(player, entry, null);
        await page.queryVideoUrl();
        final ready = page.vttSubtitlesIndex.stream.firstWhere((n) => n >= 0);
        player.onInit!();
        final index = await ready.timeout(const Duration(seconds: 5));
        expect(index, ref[kind][i]);
        expect(page.subtitles.length, kind == 'mixed' ? 2 : 1);
        if (index > 0) {
          expect(page.vttSubtitles.keys, [index - 1]);
          expect(page.vttSubtitles[index - 1]?.id, ref['vtt']);
        }
      });
    }
  }
  test('损坏的字幕不妨碍起播，手动关闭后旧请求不能重新开启字幕', () async {
    await GStorage.setting.put(
      SettingBoxKey.subtitlePreferenceV2,
      SubtitlePrefType.on.index,
    );
    final player = _Player();
    final entry = _entry(inputs.first)
      ..subtitles = [await local(3, 'zh', broken: true), await local(4, 'en')];
    final page = _page(player, entry, null);
    await page.queryVideoUrl();
    final ready = page.vttSubtitlesIndex.stream.firstWhere((n) => n >= 0);
    player.onInit!();
    expect(await ready.timeout(const Duration(seconds: 5)), 0);
    expect(page.videoState.value, isTrue);
    final pending = page.setSubtitle(2);
    await page.setSubtitle(0);
    await pending;
    expect(page.vttSubtitlesIndex.value, 0);
  });

  test('首次加载未结束时切换离线视频，最终加载最后点击的条目', () async {
    final player = _Player()..firstLoad = Completer<void>();
    final list = inputs.map(_entry).toList();
    final page = _page(player, list.first, null)..cover = ''.obs;
    final intro = _Intro(page)..list.assignAll(list);
    final initial = page.queryVideoUrl();
    intro
      ..playIndex(1)
      ..playIndex(2);
    expect(player.loads, [references.first]);
    player.onInit!();
    expect(page.videoState.value, isFalse);
    player.firstLoad!.complete();
    await initial;
    expect(player.loads, [references.first, references.last]);
    player.onInit!();
    expect(page.videoState.value, isTrue);
  });

  test('离线续播尚未定位，短暂零进度不能覆盖原记录', () async {
    final entry = _entry(inputs[1]);
    await GStorage.watchProgress.put(entry.cid.toString(), inputs[1]['resume']);
    final player = _Player();
    final page = _page(player, entry, null);
    await page.queryVideoUrl();
    page
      ..playedTime = Duration.zero
      ..cacheLocalProgress();
    await _page(player, entry, null).queryVideoUrl();
    expect(player.loads.last, references[1]);
  });

  test('切换分 P 后旧片尾回调不改变新分 P 的起播点和分享时间', () async {
    final sample = jsonDecode(
      File('test/fixtures/upstream_20270102/part-position.json')
          .readAsStringSync(),
    );
    final ref = jsonDecode(
      File('test/ref/fate/part-position').readAsStringSync(),
    );
    final player = _Player();
    final previous = _entry(
      inputs.firstWhere((e) => e['cid'] == sample['previous']),
    );
    final current = _entry(
      inputs.firstWhere((e) => e['cid'] == sample['current']),
    );
    final page = _page(player, previous, null);
    final key = current.cid.toString();
    await GStorage.watchProgress.delete(key);
    addTearDown(() => GStorage.watchProgress.delete(key));
    page
      ..onReset()
      ..cid.value = current.cid
      ..initFileSource(current);
    final links = <String>[];
    for (final row in sample['events']) {
      player
        ..sourceCid = row[0]
        ..processing = row[1];
      page.onPlayerPosition(Duration(milliseconds: row[2]));
      links.add(page.playedTimePos(false));
      if (links.length == 1) {
        await page.queryVideoUrl();
        expect(player.loads.last.last, ref['start']);
      }
    }
    expect(links, ref['links']);
    await GStorage.watchProgress.put(key, sample['resume']);
    final resumed = _page(player, current, null);
    player.sourceCid = previous.cid;
    resumed.onPlayerPosition(Duration(milliseconds: sample['events'][0][2]));
    await resumed.queryVideoUrl();
    expect(player.loads.last.last, ref['resume']);
  });

  test('正常切换离线视频时使用新目录与该条目的续播位置', () async {
    final player = _Player();
    final list = inputs.map(_entry).toList();
    await GStorage.watchProgress.put(
      list[1].cid.toString(),
      inputs[1]['resume'] as int,
    );
    final page = _page(player, list.first, null)..cover = ''.obs;
    final intro = _Intro(page)..list.assignAll(list);
    await page.queryVideoUrl();
    intro.playIndex(1);
    await page.initPlayerIfNeeded(false);
    expect(player.loads, references.take(2).toList());
  });

  test('关闭自动播放和预加载时等手动播放再打开本地文件', () async {
    final player = _Player();
    final page = _page(player, _entry(inputs.first), null)..autoPlay = false;
    await page.queryVideoUrl();
    expect(player.loads, isEmpty);
    await page.playerInit(autoplay: true);
    expect(player.loads, [references.first]);
  });

  test('同一个离线条目重复触发起播只打开一次', () async {
    final player = _Player()..firstLoad = Completer<void>();
    final page = _page(player, _entry(inputs.first), null);
    final first = page.initPlayerIfNeeded(true);
    expect(page.initPlayerIfNeeded(false), same(first));
    player.firstLoad!.complete();
    await first;
    expect(player.loads, [references.first]);
  });

  for (var i = 0; i < inputs.length; i++) {
    final input = inputs[i];
    test(input['name'], () async {
      final entry = _entry(input);
      if (input['resume'] case final int ms) {
        await GStorage.watchProgress.put(entry.cid.toString(), ms);
      }
      final player = _Player();
      final page = _page(player, entry, input['oldDir']);
      await page.queryVideoUrl(autoFullScreenFlag: true);
      expect(player.loads.single, references[i]);
    });
  }
}
