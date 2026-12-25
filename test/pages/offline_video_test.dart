import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/models/common/video/source_type.dart';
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

class _Intro extends LocalIntroController {
  _Intro(this._page);

  final VideoDetailController _page;

  @override
  VideoDetailController get videoDetailCtr => _page;
}

class _Player extends Fake implements PlPlayerController {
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
