import 'dart:io';

import 'package:PiliPlus/grpc/bilibili/community/service/dm/v1.pb.dart';
import 'package:PiliPlus/utils/danmaku_density_trend.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory directory;
  late File file;
  const durationMs = 120000;

  setUp(() async {
    directory = await Directory('.dart_tool').createTemp('danmaku-density-');
    file = File('${directory.path}/danmaku.pb');
  });

  tearDown(() async {
    await directory.delete(recursive: true);
  });

  Future<List<double>?> load({
    int duration = durationMs,
    bool Function()? shouldCancel,
  }) => DanmakuDensityTrend.buildFromFile(
    filePath: file.path,
    cid: 1,
    durationMs: duration,
    shouldCancel: shouldCancel,
  );

  test('cached protobuf matches the in-memory density calculation', () async {
    final elements = [
      DanmakuElem(progress: 0, content: '开始', mode: 1, fontsize: 25),
      DanmakuElem(progress: 10000, content: '高能😀', mode: 5, fontsize: 36),
      DanmakuElem(progress: 10500, content: '高能😀', mode: 1, fontsize: 25),
      DanmakuElem(progress: 80000, content: '尾声', mode: 4, fontsize: 25),
      DanmakuElem(progress: durationMs, content: '结束', mode: 1, fontsize: 25),
    ];
    await file.writeAsBytes(DmSegMobileReply(elems: elements).writeToBuffer());
    final expected = DanmakuDensityTrend.build(elements, durationMs);

    expect(expected, isNotNull);
    expect(expected!.any((value) => value > 0), isTrue);
    expect(await load(), expected);
  });

  test('missing, empty and corrupt files have no chart', () async {
    expect(await load(), isNull);
    await file.writeAsBytes([]);
    expect(await load(), isNull);
    await file.writeAsBytes([0xff]);
    expect(await load(), isNull);
  });

  test('invalid duration and cancelled requests have no chart', () async {
    await file.writeAsBytes(
      DmSegMobileReply(
        elems: [
          DanmakuElem(progress: 1000, content: '弹幕', mode: 1, fontsize: 25),
        ],
      ).writeToBuffer(),
    );
    expect(await load(duration: 0), isNull);
    expect(await load(shouldCancel: () => true), isNull);

    var cancelled = false;
    final pending = load(shouldCancel: () => cancelled);
    cancelled = true;
    expect(await pending, isNull);
  });
}
