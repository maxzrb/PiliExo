import 'dart:io';

import 'package:PiliPlus/models_new/live/live_danmaku/danmaku_msg.dart';
import 'package:PiliPlus/models_new/live/live_superchat/item.dart';
import 'package:PiliPlus/pages/danmaku/danmaku_model.dart';
import 'package:PiliPlus/pages/live_room/controller.dart';
import 'package:PiliPlus/pages/live_room/superchat/superchat_card.dart';
import 'package:PiliPlus/pages/live_room/widgets/chat_panel.dart';
import 'package:PiliPlus/pages/video/controller.dart';
import 'package:PiliPlus/pages/video/introduction/pgc/controller.dart';
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

import '../fixtures/upstream_features/samples.dart';

class _Player extends Fake implements PlPlayerController {
  @override
  final brightness = 0.0.obs;
}

class _Pgc extends PgcIntroController {
  final _page = VideoDetailController(playerController: _Player());
  @override
  VideoDetailController get videoDetailCtr => _page;
}

class _Room extends Fake implements LiveRoomController {
  @override
  final scrollController = ScrollController();
  @override
  final disableAutoScroll = false.obs;
  @override
  final messages = <dynamic>[].obs;
  @override
  bool autoScroll = false;
  @override
  int builtLength = 0;
  @override
  int chatSimpleIndex = 0;
  @override
  int get trimDmIndex => 0;
  @override
  int? get ruid => null;
  @override
  bool get showSuperChat => false;
  @override
  bool get isMainLogin => false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final data = samples['share'];
  final ref = expected['share'];
  final copied = <String>[];
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  setUpAll(() async {
    final dir = await Directory.systemTemp.createTemp('share-text-');
    Hive.init(dir.path);
    GStorage.setting = await Hive.openBox('setting');
    GStorage.localCache = await Hive.openBox('localCache');
    await GStorage.setting.put(SettingBoxKey.horizontalScreen, false);
    addTearDown(() async {
      await Hive.close();
      await dir.delete(recursive: true);
    });
  });
  setUp(() {
    copied.clear();
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied.add(call.arguments['text']);
      }
      return null;
    });
  });
  tearDown(() {
    messenger.setMockMethodCallHandler(SystemChannels.platform, null);
    Get.reset();
  });
  Widget app(Widget body) => GetMaterialApp(
    builder: FlutterSmartDialog.init(),
    home: Scaffold(body: body),
  );
  Future<void> finish(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  }

  testWidgets('番剧可复制干净链接或精确进度，零进度隐藏时钟', (tester) async {
    final pgc = _Pgc()..epId = data['ep'];
    await tester.pumpWidget(
      app(
        Builder(
          builder: (ctx) => TextButton(
            onPressed: () => pgc.actionShareVideo(ctx),
            child: const Text('分享'),
          ),
        ),
      ),
    );
    for (final kind in ['plain', 'progress', 'zero']) {
      pgc.videoDetailCtr.playedTime = Duration(
        milliseconds: kind == 'zero' ? 0 : data['ms'],
      );
      await tester.tap(find.text('分享'));
      await tester.pumpAndSettle();
      expect(
        find.byTooltip('精确分享'),
        kind == 'zero' ? findsNothing : findsOneWidget,
      );
      await tester.tap(
        kind == 'progress' ? find.byTooltip('精确分享') : find.text('复制链接'),
      );
      await finish(tester);
      expect(copied.last, ref[kind == 'zero' ? 'plain' : kind]);
    }
  });
  for (final sc in [false, true]) {
    for (final blank in [false, true]) {
      testWidgets('${sc ? '醒目留言' : '直播弹幕'}仅复制正文，保留信息菜单 空白=$blank', (
        tester,
      ) async {
        final key = sc ? 'sc' : 'danmaku';
        final message = data[blank ? 'blank' : key];
        const author = '发言者';
        final room = _Room();
        addTearDown(room.scrollController.dispose);
        if (sc) {
          final item = SuperChatItem.fromJson({
            'id': 1,
            'uid': 2,
            'price': 30,
            'start_time': 1,
            'end_time': 2,
            'message': message,
            'ts': 1,
            'token': '',
            'user_info': {'face': '', 'uname': author},
          });
          await tester.pumpWidget(
            app(SuperChatCard(item: item, persistentSC: true)),
          );
          await tester.tap(find.text(author));
        } else {
          room.messages.add(
            DanmakuMsg(
              name: author,
              text: message,
              extra: const LiveDanmaku(id: 1, mid: 2, dmType: 0, ts: 0, ct: 0),
            ),
          );
          await tester.pumpWidget(
            app(LiveRoomChatPanel(liveRoomController: room, isPP: false)),
          );
          final text = find.byWidgetPredicate(
            (w) => w is RichText && w.text.toPlainText().startsWith(author),
          );
          await tester.tapAt(tester.getTopLeft(text) + const Offset(4, 8));
        }
        await tester.pumpAndSettle();
        final action = find.text(sc ? '复制 SC 文本' : '复制弹幕文本');
        expect(find.text(sc ? '复制 SC 信息' : '复制弹幕信息'), findsOneWidget);
        expect(action, blank ? findsNothing : findsOneWidget);
        if (!blank) {
          await tester.tap(action);
          await finish(tester);
          expect(copied, [ref[key]]);
        }
        await tester.pumpWidget(const SizedBox());
      });
    }
  }
}
