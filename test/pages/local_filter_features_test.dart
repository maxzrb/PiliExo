import 'dart:io';

import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/search/search_type.dart';
import 'package:PiliPlus/models_new/live/live_emote/datum.dart';
import 'package:PiliPlus/pages/blacklist/controller.dart';
import 'package:PiliPlus/pages/live_emote/controller.dart';
import 'package:PiliPlus/pages/live_emote/view.dart';
import 'package:PiliPlus/pages/search_panel/video/controller.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

import '../fixtures/upstream_features/samples.dart';

class _Emotes extends LiveEmotePanelController {
  _Emotes(this.kind) : super(5);
  final int kind;
  @override
  Future<LoadingState<List<LiveEmoteDatum>?>> customGetData() async => Success([
    LiveEmoteDatum.fromJson({'pkg_type': kind, 'emoticons': samples['emotes']}),
  ]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final dir = await Directory.systemTemp.createTemp('filter-');
    Hive.init(dir.path);
    GStorage.regAdapter();
    GStorage.setting = await Hive.openBox('setting');
    GStorage.localCache = await Hive.openBox('localCache');
    await GStorage.setting.put(SettingBoxKey.horizontalScreen, false);
    addTearDown(() async {
      await Hive.close();
      await dir.delete(recursive: true);
    });
  });
  tearDown(Get.reset);
  test('本地黑名单分行解析、去重并持久化，无效行不会被拼成新 UID', () async {
    final input = samples['uids'];
    final ref = expected['uids'];
    final controller = BlackListController();
    controller.blackMids.addAll(List<int>.from(input['existing']));
    for (final key in ['paste', 'invalid']) {
      final result = controller.addLocalUsers(input[key]);
      expect([
        result.added,
        result.duplicate,
        result.invalid,
      ], ref[key == 'paste' ? 'counts' : 'invalid']);
      expect(controller.blackMids.toList(), ref['mids']);
    }
    await GStorage.localCache.flush();
    expect(Pref.blackMids.toList(), ref['mids']);
    controller.onClose();
  });
  test('发布日期允许先选更早的截止日，保留有效起点并覆盖当地整天', () {
    final controller =
        SearchVideoController(
            keyword: '样例',
            searchType: SearchType.all,
            tag: 'range',
          )
          ..pubBeginDate = DateTime(2025, 6)
          ..pubEndDate = DateTime(2025, 7, 1);
    for (final (i, step) in (samples['dates'] as List).indexed) {
      controller.selectPublicationDate(
        DateTime.parse(step[1]),
        isFirst: step[0],
      );
      final ref = expected['dates'][i];
      expect(
        controller.pubBegin,
        DateTime.parse('${ref[0]}T00:00:00').millisecondsSinceEpoch ~/ 1000,
      );
      expect(
        controller.pubEnd,
        DateTime.parse('${ref[1]}T23:59:59').millisecondsSinceEpoch ~/ 1000,
      );
      expect(controller.customPubBeginDate, i != 2);
      expect(controller.pubTimeType, isNull);
    }
    controller.onClose();
  });
  for (final kind in [3, 1]) {
    testWidgets('直播表情包 $kind 拦截未解锁项，旧接口仍可用', (tester) async {
      Get.put<LiveEmotePanelController>(_Emotes(kind), tag: '5');
      final chosen = <String>[];
      final sent = <String>[];
      await tester.pumpWidget(
        GetMaterialApp(
          builder: FlutterSmartDialog.init(),
          home: Scaffold(
            body: LiveEmotePanel(
              roomId: 5,
              onChoose: (e, _, _) => chosen.add(e.emoji!),
              onSendEmoticonUnique: (e) => sent.add(e.emoji!),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        tester
            .widgetList<Icon>(find.byIcon(Icons.lock_outline))
            .map((icon) => icon.semanticLabel),
        expected['emotes']['locked'],
      );
      final items = find.descendant(
        of: find.byType(GridView),
        matching: find.byType(InkWell),
      );
      expect(items, findsNWidgets(4));
      for (var i = 0; i < 4; i++) {
        await tester.tap(items.at(i));
        await tester.pump();
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();
      }
      expect(kind == 3 ? chosen : sent, expected['emotes']['choose']);
      expect(kind == 3 ? sent : chosen, isEmpty);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
