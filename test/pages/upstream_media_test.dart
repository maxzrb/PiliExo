import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models_new/history/list.dart';
import 'package:PiliPlus/models_new/video/video_detail/episode.dart';
import 'package:PiliPlus/models_new/video/video_detail/page.dart';
import 'package:PiliPlus/pages/common/dyn/dyn_layout.dart';
import 'package:PiliPlus/pages/history_search/controller.dart';
import 'package:PiliPlus/pages/video/introduction/local/controller.dart';
import 'package:PiliPlus/pages/video/introduction/ugc/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_repeat.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

class _Online extends UgcIntroController {
  @override
  final cid = 0.obs;
  int? played;

  @override
  Future<bool> onChangeEpisode(
    BaseEpisodeItem episode, {
    bool isStein = false,
  }) async {
    played = episode.cid;
    return true;
  }
}

class _Offline extends LocalIntroController {
  @override
  int get aid => list[index.value].avid;
  int? played;

  @override
  void playIndex(int index, {BiliDownloadEntryInfo? entry}) {
    played = (entry ?? list[index]).cid;
  }
}

void main() {
  final input = jsonDecode(
    File('test/fixtures/upstream_20270102/media.json').readAsStringSync(),
  );
  final ref = jsonDecode(
    File('test/ref/fate/upstream-media').readAsStringSync(),
  );
  late Directory directory;
  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('upstream-media-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
  });
  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('按 FFmpeg 实际加载的音视频地址决定分段范围', () {
    final String a = input['akamai'];
    final String b = input['other'];
    const range = VideoUtils.needsAkamaiBoundedRange;
    expect([
      range(a, a),
      range(a, null),
      range(a, ''),
      range(a, b),
      range(b, a),
      range(b, b),
      range(b, a, onlyAudio: true),
      range(a, b, onlyAudio: true),
      range(a, null, onlyAudio: true),
    ], ref['range']);
  });

  test('分 P 顺序播放沿当前排列前进，尾项或未知分 P 不跨视频', () {
    expect(PlayRepeat.values.map((e) => e.name), ref['modes']);
    final controller = _Online();
    controller.videoDetail.value.pages = [
      for (final id in input['pages']) Part(cid: id),
    ];
    final result = <int?>[];
    for (final id in input['current']) {
      controller.cid.value = id;
      controller.played = null;
      expect(controller.nextPart(), ref['online'][result.length] != null);
      result.add(controller.played);
    }
    expect(result, ref['online']);
  });

  test('离线分 P 只续播同一投稿，不从无效位置或下一投稿开始', () {
    final controller = _Offline();
    for (final pair in input['local']) {
      controller.list.add(
        BiliDownloadEntryInfo(
          isCompleted: true,
          totalBytes: 1,
          downloadedBytes: 1,
          title: '',
          cover: '',
          preferedVideoQuality: 80,
          guessedTotalBytes: 1,
          totalTimeMilli: 5000,
          danmakuCount: 0,
          avid: pair[0],
          bvid: '',
          pageData: PageInfo(cid: pair[1], page: 1, hasAlias: false, tid: 1),
        ),
      );
    }
    final result = <int?>[];
    for (final index in input['indices']) {
      controller.index.value = index;
      controller.played = null;
      expect(controller.nextPart(), ref['local'][result.length] != null);
      result.add(controller.played);
    }
    expect(result, ref['local']);
  });

  test('下载清晰度首次跟随播放设置，单独修改后重开仍保留', () async {
    await GStorage.setting.putAll({
      SettingBoxKey.defaultVideoQa: input['play'][0],
      SettingBoxKey.defaultAudioQa: input['play'][1],
    });
    final before = [Pref.downloadVideoQa, Pref.downloadAudioQa];
    Pref.downloadVideoQa = VideoQuality.fromCode(input['download'][0]);
    Pref.downloadAudioQa = AudioQuality.fromCode(input['download'][1]);
    await GStorage.setting.flush();
    await File(GStorage.setting.path!).copy('${directory.path}/reopened.hive');
    final saved = await Hive.openBox('reopened');
    expect([
      before,
      [
        saved.get(SettingBoxKey.downloadVideoQa),
        saved.get(SettingBoxKey.downloadAudioQa),
      ],
      [Pref.defaultVideoQa, Pref.defaultAudioQa],
    ], ref['quality']);
  });

  test('删除回包按业务和编号匹配，结果已变动或目标已移除时不误删', () {
    final controller = HistorySearchController();
    addTearDown(controller.onClose);
    controller.loadingState.value = Success([
      for (final row in input['history'])
        HistoryItemModel.fromJson({
          'kid': row[0],
          'history': {'business': row[1]},
        }),
    ]);
    controller
      ..removeDeletedHistory(8, 'archive')
      ..removeDeletedHistory(8, 'archive');
    expect(
      controller.loadingState.value.data!.map(
        (e) => [e.kid, e.history.business],
      ),
      ref['history'],
    );
  });

  testWidgets('动态双栏拖动有上下限，双击复位，切回单栏占满宽度', (tester) async {
    final row = input['layout'];
    final List expected = ref['layout'];
    final saves = <double>[];
    const left = ValueKey('left');
    Widget build(bool dual) => Center(
      child: SizedBox(
        width: (row[0] as num).toDouble(),
        height: (row[1] as num).toDouble(),
        child: DynLayout(
          left: const SizedBox.expand(key: left),
          right: dual ? const SizedBox.expand() : null,
          ratio: dual ? row[2] : null,
          dividerColor: const Color(0xFF101010),
          onRatioChanged: saves.add,
        ),
      ),
    );
    double width() => tester.getSize(find.byKey(left)).width;
    Offset handle() =>
        tester.getCenter(find.byKey(left)) + Offset(width() / 2 + 6, 0);
    await tester.pumpWidget(build(true));
    expect(width(), expected[0]);
    await tester.dragFrom(handle(), const Offset(320, 0));
    await tester.pumpAndSettle();
    expect(width(), closeTo(expected[1], 0.01));
    await tester.tapAt(handle());
    await tester.pump(const Duration(milliseconds: 80));
    await tester.tapAt(handle());
    await tester.pumpAndSettle();
    expect(width(), closeTo(expected[2], 0.01));
    final drag = await tester.startGesture(handle());
    await drag.moveBy(const Offset(-50, 0));
    await drag.moveBy(const Offset(-300, 0));
    await tester.pump();
    expect(width(), closeTo(expected[4], 0.01));
    await drag.cancel();
    await tester.pumpAndSettle();
    expect(width(), closeTo(expected[2], 0.01));
    expect(saves, [0.9, 0.6]);
    await tester.pumpWidget(build(false));
    expect(width(), expected[3]);
  });
}
