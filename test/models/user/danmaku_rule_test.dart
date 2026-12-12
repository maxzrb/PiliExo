import 'dart:io';

import 'package:PiliPlus/grpc/bilibili/community/service/dm/v1.pb.dart';
import 'package:PiliPlus/models/user/danmaku_block.dart';
import 'package:PiliPlus/models/user/danmaku_rule.dart';
import 'package:PiliPlus/pages/danmaku/controller.dart';
import 'package:PiliPlus/plugin/pl_player/utils/danmaku_options.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;

  setUpAll(() async {
    directory = await Directory('.dart_tool').createTemp('danmaku-rules-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
  });

  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('rule matching covers keyword, regex and uid', () {
    final filter = RuleFilter.fromRuleTypeEntries([
      [
        SimpleRule.fromJson({'id': 1, 'type': 0, 'filter': '广告'}),
      ],
      [
        SimpleRule.fromJson({'id': 2, 'type': 1, 'filter': r'^测试\d+$'}),
      ],
      [
        SimpleRule.fromJson({'id': 3, 'type': 2, 'filter': 'blocked-uid'}),
      ],
    ]);

    expect(filter.count, 3);
    expect(filter.remove(DanmakuElem(content: '这是广告')), isTrue);
    expect(filter.remove(DanmakuElem(content: '测试42')), isTrue);
    expect(
      filter.remove(
        DanmakuElem(content: '普通弹幕', midHash: 'blocked-uid'),
      ),
      isTrue,
    );
    expect(
      filter.remove(
        DanmakuElem(content: '普通弹幕', midHash: 'allowed-uid'),
      ),
      isFalse,
    );
  });

  test('adding a uid updates count once', () {
    final filter = RuleFilter.empty();
    expect(filter.isEmpty, isTrue);
    expect(filter.addUid('uid-1'), isTrue);
    expect(filter.addUid('uid-1'), isFalse);
    expect(filter.count, 1);
    expect(
      filter.remove(DanmakuElem(content: '弹幕', midHash: 'uid-1')),
      isTrue,
    );
  });

  test('playback filtering can be paused and never blocks own danmaku', () {
    final filter = RuleFilter(
      ['广告'],
      [RegExp('测试')],
      {'blocked-uid'},
    );
    final normal = DanmakuElem(content: '普通弹幕', midHash: 'allowed-uid');
    final keyword = DanmakuElem(content: '这是广告');
    final regexp = DanmakuElem(content: '测试42');
    final blockedUid = DanmakuElem(
      content: '普通弹幕',
      midHash: 'blocked-uid',
    );
    final selfBlocked = DanmakuElem(
      content: '这是广告',
      midHash: 'blocked-uid',
      isSelf: true,
    );
    final candidates = [normal, keyword, regexp, blockedUid, selfBlocked];

    expect(
      PlDanmakuController.filterForPlayback(
        candidates: candidates,
        filters: filter,
        enabled: false,
      ),
      same(candidates),
    );
    expect(
      PlDanmakuController.filterForPlayback(
        candidates: candidates,
        filters: filter,
        enabled: true,
      ),
      [normal, selfBlocked],
    );
  });

  test('playback merge filters raw senders before merging duplicates', () {
    final filter = RuleFilter.empty()..addUid('blocked-uid');
    final blocked = DanmakuElem(
      content: '同一句话',
      midHash: 'blocked-uid',
    );
    final firstAllowed = DanmakuElem(
      content: '同一句话',
      midHash: 'allowed-1',
    );
    final secondAllowed = DanmakuElem(
      content: '同一句话',
      midHash: 'allowed-2',
    );
    final candidates = [blocked, firstAllowed, secondAllowed];

    final filtered = PlDanmakuController.filterForPlayback(
      candidates: candidates,
      filters: filter,
      enabled: true,
    );
    final merged = PlDanmakuController.mergeForPlayback(filtered);
    expect(filtered, [firstAllowed, secondAllowed]);
    expect(merged, hasLength(1));
    expect(merged.single.content, '同一句话');
    expect(merged.single.count, 2);

    final mergedAgain = PlDanmakuController.mergeForPlayback(filtered);
    expect(mergedAgain.single.count, 2);
    expect(blocked.count, 0);
    expect(firstAllowed.count, 0);
    expect(secondAllowed.count, 0);
  });

  test('filter switch persists through both save paths', () async {
    expect(Pref.danmakuFilterEnabled, isTrue);
    DanmakuOptions.danmakuFilterEnabled = false;
    await DanmakuOptions.saveFilterEnabled();
    expect(Pref.danmakuFilterEnabled, isFalse);

    DanmakuOptions.danmakuFilterEnabled = true;
    await DanmakuOptions.save(1);
    expect(Pref.danmakuFilterEnabled, isTrue);
    expect(GStorage.setting.get(SettingBoxKey.danmakuFilterEnabled), isTrue);
  });
}
