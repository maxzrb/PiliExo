import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:PiliPlus/common/widgets/text_more/paragraph_more.dart';
import 'package:PiliPlus/common/widgets/text_more/rich_text_more.dart';
import 'package:PiliPlus/grpc/bilibili/main/community/reply/v1.pb.dart'
    show Content, ReplyInfo;
import 'package:PiliPlus/pages/video/reply/widgets/reply_item_grpc.dart';
import 'package:PiliPlus/pages/video/reply/widgets/reply_layout.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() async {
    GStorage.setting = await Hive.openBox('setting', bytes: Uint8List(0));
    GStorage.localCache = await Hive.openBox('localCache', bytes: Uint8List(0));
  });
  tearDownAll(Hive.close);

  testWidgets('评论区布局与折叠行数按偏好生效，线程回复仅保留层级缩进', (tester) async {
    final input = jsonDecode(
      File('test/fixtures/reply-layout.json').readAsStringSync(),
    );
    final reference = jsonDecode(
      File('test/ref/fate/reply-layout').readAsStringSync(),
    );
    final actual = <List<Object?>>[];
    for (final row in input['cases']) {
      await GStorage.setting.clear();
      await GStorage.setting.putAll({
        if (row['mode'] != null) SettingBoxKey.replyLayoutMode: row['mode'],
        if (row['lines'] != null) SettingBoxKey.replyLengthLimit: row['lines'],
      });
      await tester.pumpWidget(
        MaterialApp(
          home: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: (row['width'] as num).toDouble(),
              child: ReplyItemGrpc(
                replyItem: ReplyInfo(
                  content: Content(message: input['message']),
                ),
                replyLevel: row['level'] ?? 1,
                depth: row['depth'] ?? -1,
              ),
            ),
          ),
        ),
      );
      final layout = tester.widget<ReplyLayout>(find.byType(ReplyLayout));
      final message = find.byType(RichTextMore);
      final paragraph = tester.renderObject<RenderParagraphMore>(message);
      // 参考值依次为正文左边距、可用宽度、操作栏起点、行数上限和是否显示「查看更多」。
      actual.add([
        tester.getTopLeft(message).dx,
        double.parse(paragraph.constraints.maxWidth.toStringAsFixed(2)),
        if (layout.actions case final actions?)
          tester.getTopLeft(find.byWidget(actions)).dx
        else
          null,
        paragraph.maxLines,
        paragraph.didOverflowHeight,
      ]);
    }
    expect(actual, reference);
  });
}
