import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/plugin/pl_player/models/playback_insight.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_insight_publisher.dart';
import 'package:PiliPlus/plugin/pl_player/utils/playback_drop_accounting.dart';
import 'package:flutter_test/flutter_test.dart';

PlaybackDropAccounting stable() => PlaybackDropAccounting()
  ..firstFrame(0)
  ..sample(0, nowMs: 4000, finishInterval: true);

void main() {
  final input = jsonDecode(
    File('test/fixtures/insight-windows.json').readAsStringSync(),
  );
  final ref = jsonDecode(
    File('test/ref/fate/insight-windows').readAsStringSync(),
  );

  testWidgets('起播和松手各结算一次，切源取消未到期窗口', (tester) async {
    var now = 0;
    var raw = 0;
    var polls = 0;
    late PlaybackInsightSnapshot reading;
    final publisher = PlaybackInsightPublisher(
      read: () => reading = PlaybackInsightSnapshot(
        droppedFramesAvailable: true,
        droppedFrames: raw,
        isPlaying: true,
        firstFrame: true,
        positionMs: now,
      ),
      poll: () => polls++,
      elapsedMs: () => now,
    );
    final actual = <Object>[];
    for (final row in input) {
      final delta = row[0] - now;
      now = row[0];
      raw = row[1];
      await tester.pump(Duration(milliseconds: delta));
      switch (row[2]) {
        case 'sample':
          publisher.publish();
        case 'release':
          publisher.beginLongPressDropRecovery();
        case 'reset':
          publisher.reset();
      }
      final snapshot = publisher.snapshot.value;
      actual.add([
        snapshot.droppedFrames,
        snapshot.excludedDroppedFrames,
        polls,
      ]);
      if (now == 0) expect(identical(snapshot, reading), isTrue);
    }
    expect(actual, ref);
  });

  test('首帧前的起播丢帧只排除五帧，首帧后 500ms 内整段排除', () {
    final c = PlaybackDropAccounting()
      ..sample(2, nowMs: 100)
      ..firstFrame(500)
      ..sample(5, nowMs: 1000, finishInterval: true);
    expect(c.droppedFrames, 0);
    c.sample(7, nowMs: 2000, finishInterval: true);
    expect(c.droppedFrames, 2);
    expect(c.recentDroppedFrames, 2);
    expect(c.excludedDroppedFrames, 5);
  });

  test('首帧前的起播额度结束后，首帧后的 500ms 仍能整段排除', () {
    final c = PlaybackDropAccounting()
      ..sample(8, nowMs: 100, finishInterval: true);
    expect(c.droppedFrames, 3);
    expect(c.excludedDroppedFrames, 5);
    c
      ..firstFrame(500)
      ..sample(20, nowMs: 900, finishInterval: true);
    expect(c.droppedFrames, 3);
    expect(c.recentDroppedFrames, 0);
    expect(c.excludedDroppedFrames, 17);
  });

  test('首帧后 500ms 边界内全排除，越界后的下一次采样开始计数', () {
    final c = PlaybackDropAccounting()
      ..firstFrame(500)
      ..sample(12, nowMs: 1000, finishInterval: true);
    expect(c.droppedFrames, 0);
    expect(c.recentDroppedFrames, 0);
    expect(c.excludedDroppedFrames, 12);
    c.sample(15, nowMs: 1001, finishInterval: true);
    expect(c.droppedFrames, 3);
    expect(c.recentDroppedFrames, 3);
  });

  test('重复首帧快照不会重新开启起播屏蔽', () {
    final c = PlaybackDropAccounting()
      ..firstFrame(0)
      ..sample(0, nowMs: 500, finishInterval: true)
      ..firstFrame(400)
      ..sample(1, nowMs: 600, finishInterval: true);
    expect(c.droppedFrames, 1);
    expect(c.recentDroppedFrames, 1);
  });

  test('普通切速各允许五帧，倍速期间持续计数', () {
    final c = stable()
      ..speedTransition(5000)
      ..sample(5, nowMs: 5500, finishInterval: true);
    expect(c.droppedFrames, 0);
    c.sample(9, nowMs: 6000, finishInterval: true);
    expect(c.droppedFrames, 4);
    expect(c.recentDroppedFrames, 4);
    c
      ..sample(11, nowMs: 7500, finishInterval: true)
      ..sample(14, nowMs: 8500, finishInterval: true);
    expect(c.droppedFrames, 9);
    c
      ..speedTransition(9000)
      ..sample(19, nowMs: 9500, finishInterval: true);
    expect(c.droppedFrames, 9);
    c.sample(22, nowMs: 10000, finishInterval: true);
    expect(c.droppedFrames, 12);
    expect(c.recentDroppedFrames, 3);
    expect(c.excludedDroppedFrames, 10);
  });

  test('连续普通切速的窗口重叠时仍各有五帧', () {
    final c = stable()
      ..speedTransition(5000)
      ..sample(5, nowMs: 5100)
      ..speedTransition(5200)
      ..sample(10, nowMs: 5300, finishInterval: true)
      ..sample(11, nowMs: 5500, finishInterval: true);
    expect(c.droppedFrames, 1);
    expect(c.excludedDroppedFrames, 10);
  });

  test('单次切速的五帧额度跨采样累计，不能每秒重新排除', () {
    final c = stable()
      ..speedTransition(5000)
      ..sample(3, nowMs: 5500, finishInterval: true)
      ..sample(7, nowMs: 6500, finishInterval: true);
    expect(c.droppedFrames, 2);
    expect(c.excludedDroppedFrames, 5);
  });

  test('大幅丢帧只减去五帧，不再整段屏蔽或等待连续异常', () {
    final c = stable()
      ..speedTransition(5000)
      ..sample(60, nowMs: 5500, finishInterval: true);
    expect(c.droppedFrames, 55);
    expect(c.recentDroppedFrames, 55);
    expect(c.excludedDroppedFrames, 5);
  });

  test('稳定播放孤立一帧也正常计入，不被持续性过滤吞掉', () {
    final c = stable()..sample(1, nowMs: 5000, finishInterval: true);
    expect(c.droppedFrames, 1);
    expect(c.recentDroppedFrames, 1);
    c.sample(1, nowMs: 6000, finishInterval: true);
    expect(c.droppedFrames, 1);
    expect(c.recentDroppedFrames, 0);
  });

  test('过渡结束后未用完的额度失效，不抵扣后续稳定丢帧', () {
    final c = stable()
      ..speedTransition(5000)
      ..sample(2, nowMs: 5500, finishInterval: true)
      ..sample(2, nowMs: 7500, finishInterval: true)
      ..sample(5, nowMs: 8500, finishInterval: true);
    expect(c.droppedFrames, 3);
    expect(c.excludedDroppedFrames, 2);
  });

  test('跨边界延迟上报也只能排除五帧，不能整次采样丢弃', () {
    final c = stable()
      ..speedTransition(5000)
      ..sample(8, nowMs: 7500, finishInterval: true)
      ..sample(9, nowMs: 8500, finishInterval: true);
    expect(c.droppedFrames, 4);
    expect(c.excludedDroppedFrames, 5);
  });

  test('连续切速不叠加未使用的额度', () {
    final c = stable()
      ..speedTransition(5000)
      ..speedTransition(5100)
      ..speedTransition(5200)
      ..sample(12, nowMs: 5500, finishInterval: true);
    expect(c.droppedFrames, 7);
    expect(c.excludedDroppedFrames, 5);
  });

  for (final buffering in [false, true]) {
    test('暂停或缓冲不计播放丢帧，恢复后不额外屏蔽：$buffering', () {
      final c = stable()
        ..sample(2, nowMs: 5000, finishInterval: true)
        ..sample(
          20,
          nowMs: 6000,
          finishInterval: true,
          isPlaying: buffering,
          isBuffering: buffering,
        );
      expect(c.droppedFrames, 2);
      expect(c.recentDroppedFrames, 0);
      c.sample(21, nowMs: 7000, finishInterval: true);
      expect(c.droppedFrames, 3);
      expect(c.recentDroppedFrames, 1);
      expect(c.rawDroppedFrames, c.droppedFrames + c.excludedDroppedFrames);
    });
  }

  test('后端清零后保留历史总数，不重新发放起播容差', () {
    final c = stable()
      ..sample(15, nowMs: 5000, finishInterval: true)
      ..sample(0, nowMs: 6000, finishInterval: true);
    expect(c.droppedFrames, 15);
    expect(c.recentDroppedFrames, 0);
    c.sample(6, nowMs: 7000, finishInterval: true);
    expect(c.droppedFrames, 21);
    expect(c.rawDroppedFrames, 21);
    expect(c.excludedDroppedFrames, 0);
  });

  test('只有显式新会话重置会清除累计并恢复起播容差', () {
    final c = stable()
      ..sample(15, nowMs: 5000, finishInterval: true)
      ..reset()
      ..firstFrame(8000)
      ..sample(5, nowMs: 9000, finishInterval: true);
    expect(c.droppedFrames, 0);
    expect(c.rawDroppedFrames, 5);
    expect(c.excludedDroppedFrames, 5);
    expect(c.recentDroppedFrames, 0);
  });

  test('预先开启普通切速容差：后端清零与被排除的帧均不清历史或先计入再扣回', () {
    final c = stable()..sample(12, nowMs: 4500, finishInterval: true);
    final totals = [c.droppedFrames];
    c.speedTransition(5000);
    for (final (total, time) in [(0, 5100), (3, 5200), (5, 5300)]) {
      c.sample(total, nowMs: time, finishInterval: true);
      totals.add(c.droppedFrames);
      expect(c.recentDroppedFrames, 0);
    }
    expect(totals, [12, 12, 12, 12]);
    c.sample(7, nowMs: 5400, finishInterval: true);
    expect(c.droppedFrames, 14);
    expect(c.recentDroppedFrames, 2);
    expect(c.rawDroppedFrames, 19);
    expect(c.excludedDroppedFrames, 5);
  });

  test('普通切速后重定位复用已消耗的额度，不能多排除五帧', () {
    final c = stable()
      ..sample(12, nowMs: 4500, finishInterval: true)
      ..speedTransition(5000)
      ..sample(15, nowMs: 5050, finishInterval: true)
      ..speedTransition(5080, reuseAllowance: true)
      ..sample(0, nowMs: 5100)
      ..sample(4, nowMs: 5500, finishInterval: true);
    expect(c.droppedFrames, 14);
    expect(c.recentDroppedFrames, 2);
    expect(c.excludedDroppedFrames, 5);
    expect(c.rawDroppedFrames, 19);
  });

  test('负数或重复计数不重置基线，也不重复累计历史', () {
    final c = stable()
      ..sample(12, nowMs: 5000, finishInterval: true)
      ..sample(-1, nowMs: 5500)
      ..sample(12, nowMs: 5600)
      ..sample(13, nowMs: 6000, finishInterval: true);
    expect(c.droppedFrames, 13);
    expect(c.recentDroppedFrames, 1);
  });

  test('重复界面快照不重复计数或消耗近期告警，下一秒正常归零', () {
    final c = stable()
      ..sample(3, nowMs: 4500)
      ..sample(3, nowMs: 4600)
      ..sample(4, nowMs: 5000, finishInterval: true);
    expect(c.droppedFrames, 4);
    expect(c.recentDroppedFrames, 4);
    c.sample(4, nowMs: 5100);
    expect(c.recentDroppedFrames, 4);
    c.sample(4, nowMs: 6000, finishInterval: true);
    expect(c.recentDroppedFrames, 0);
    expect(c.droppedFrames, 4);
  });
}
