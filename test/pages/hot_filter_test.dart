import 'dart:async';

import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/video.dart';
import 'package:PiliPlus/models/model_hot_video_item.dart';
import 'package:PiliPlus/pages/hot/controller.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/upstream_20261229/samples.dart';

class _Hot extends HotController {
  _Hot(this.pages);
  final List pages;
  final requests = <int>[];
  Completer<LoadingState<HotVideoListData>>? pending;
  @override
  Future<LoadingState<HotVideoListData>> customGetData() async {
    requests.add(page);
    if (pending != null) return pending!.future;
    final row = pages[page - 1];
    if (row == null) return const Error('加载失败');
    return Success(
      HotVideoListData(
        rawCount: row[0],
        noMore: row[2],
        list: List.generate(
          row[1],
          (_) => HotVideoItemModel.fromJson(samples['cards']['item']),
        ),
      ),
    );
  }
}

void main() {
  final ref = expected['hot'];
  for (final kind in ['batches', 'sparse']) {
    testWidgets('热门 $kind 过滤后限次补页，用户继续后尊重服务器终点', (tester) async {
      final c = _Hot(samples['hot'][kind]);
      addTearDown(c.onClose);
      final first = c.queryData();
      await tester.pump();
      if (kind == 'sparse') {
        await first;
        c.onLoadMore();
        await tester.pump();
      }
      expect(c.requests, [1, 2]);
      c.continueLoading();
      await tester.pump(const Duration(milliseconds: 1250));
      await first;
      expect(c.needsContinue, isTrue);
      expect(c.isEnd, isFalse);
      await c.onLoadMore();
      expect(c.requests, ref['paused']);
      c
        ..continueLoading()
        ..continueLoading();
      await tester.pump(const Duration(milliseconds: 1250));
      expect(c.requests, ref['end']);
      expect(c.isEnd, isTrue);
      expect(c.needsContinue, isFalse);
      expect(c.loadingState.value.data, hasLength(kind == 'sparse' ? 2 : 1));
    });
  }
  testWidgets('冷却期间刷新使旧补页失效', (tester) async {
    final c = _Hot([
      [20, 0, false],
      [20, 0, false],
    ]);
    addTearDown(c.onClose);
    final old = c.queryData();
    await tester.pump();
    c.pages[0] = [20, 1, true];
    await c.onRefresh();
    await tester.pump(const Duration(milliseconds: 1300));
    await old;
    expect(c.requests, [1, 2, 1]);
    expect(c.loadingState.value.data, hasLength(1));
    expect(c.isEnd, isTrue);
  });
  test('旧响应不能覆盖刷新结果，未过滤时不限制翻页', () async {
    final c = _Hot(List.generate(4, (i) => [1, 1, i == 3]));
    addTearDown(c.onClose);
    final lateResult = Completer<LoadingState<HotVideoListData>>();
    c.pending = lateResult;
    final old = c.queryData();
    c.pending = null;
    await c.onRefresh();
    lateResult.complete(const Error('过期'));
    await old;
    for (var i = 0; i < 3; i++) {
      await c.onLoadMore();
    }
    expect(c.requests, [1, 1, 2, 3, 4]);
    expect(c.loadingState.value.data, hasLength(4));
    expect(c.isEnd, isTrue);
  });
  test('后续页失败可重试同页，保留之前的卡片', () async {
    final c = _Hot([
      [1, 1, false],
      null,
    ]);
    addTearDown(c.onClose);
    await c.queryData();
    await c.onLoadMore();
    expect(c.needsContinue, isTrue);
    expect(c.loadingState.value.data, hasLength(1));
    c.pages[1] = [1, 1, true];
    c.continueLoading();
    await Future<void>.delayed(Duration.zero);
    expect(c.requests, [1, 2, 2]);
    expect(c.loadingState.value.data, hasLength(2));
  });
}
