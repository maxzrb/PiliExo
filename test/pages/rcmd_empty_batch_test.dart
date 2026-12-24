import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/model_rec_video_item.dart';
import 'package:PiliPlus/models/user/info.dart';
import 'package:PiliPlus/pages/rcmd/controller.dart';
import 'package:PiliPlus/pages/rcmd/view.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

class _EmptyNext extends RcmdController {
  _EmptyNext(this.sample);
  final Map sample;
  int calls = 0;
  @override
  Future<LoadingState<List<BaseRcmdVideoItemModel>>> customGetData() async {
    calls++;
    final items = calls == 1 ? sample['first'] : sample['rest'];
    return Success([for (final row in items) RcmdVideoItemModel.fromJson(row)]);
  }
}

void main() {
  final input = jsonDecode(
    File('test/fixtures/rcmd-empty-batch.json').readAsStringSync(),
  ) as Map;
  final expected = jsonDecode(
    File('test/ref/fate/rcmd-empty-batch').readAsStringSync(),
  );
  late Directory directory;
  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('rcmd-empty-');
    Hive.init(directory.path);
    GStorage.regAdapter();
    GStorage.localCache = await Hive.openBox('localCache');
    GStorage.setting = await Hive.openBox('setting');
    GStorage.userInfo = await Hive.openBox<UserInfoData>('userInfo');
    // 在真实异步环境预置设备方向，避免在组件测试的模拟时钟中触发持久化。
    await GStorage.setting.putAll({
      SettingBoxKey.horizontalScreen: false,
      SettingBoxKey.rcmdLoadLimit: input['limit'],
    });
  });
  tearDownAll(() async {
    Get.reset();
    await Hive.close();
    await directory.delete(recursive: true);
  });
  testWidgets('空页返回后静止的推荐页不连续请求', (tester) async {
    final c = _EmptyNext(input)..enableSaveLastData = false;
    Get.put<RcmdController>(c);
    await c.queryData();
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: RcmdPage())),
    );
    final counts = <int>[c.calls];
    for (int i = 0; i < input['frames']; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      counts.add(c.calls);
    }
    expect(counts, expected);
    expect(find.text('加载更多'), findsOneWidget);
    await tester.tap(find.text('加载更多'));
    await tester.pump();
    await tester.pump();
    expect(c.calls, counts.last + 1);
    await tester.pumpWidget(const SizedBox());
  });
}
