import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models_new/msg/msg_like/data.dart';
import 'package:PiliPlus/pages/common/common_data_controller.dart';
import 'package:PiliPlus/pages/common/common_list_controller.dart';
import 'package:PiliPlus/pages/msg_feed_top/like_me/controller.dart';
import 'package:flutter_test/flutter_test.dart';

class _List extends CommonListController<List<int>, int> {
  _List(this.value);
  final int value;
  int attempts = 0;

  @override
  Future<LoadingState<List<int>>> customGetData() async {
    if (++attempts == 1) throw const FormatException();
    return Success([value]);
  }
}

class _Page extends CommonDataController<int, int> {
  _Page(this.value);
  final int value;
  int attempts = 0;

  @override
  Future<LoadingState<int>> customGetData() async => Success(value);

  @override
  bool customHandleResponse(bool isRefresh, Success<int> response) {
    if (++attempts == 1) throw const FormatException();
    return false;
  }
}

class _Likes extends LikeMeController {
  _Likes(this.pages);
  final List pages;
  int request = 0;

  @override
  Future<LoadingState<MsgLikeData>> customGetData() async =>
      Success(MsgLikeData.fromJson({'total': pages[request++]}));
}

void main() {
  final input = jsonDecode(
    File('test/fixtures/upstream_20270102/refresh.json').readAsStringSync(),
  );
  final ref = jsonDecode(
    File('test/ref/fate/upstream-refresh').readAsStringSync(),
  );

  test('列表请求异常后可以重新刷新', () async {
    final controller = _List(input['retry']);
    addTearDown(controller.onClose);
    await expectLater(controller.onRefresh(), throwsFormatException);
    await controller.onRefresh();
    expect(controller.loadingState.value.dataOrNull, ref['list']);
  });

  test('单页处理响应异常后可以重新刷新', () async {
    final controller = _Page(input['retry']);
    addTearDown(controller.onClose);
    await expectLater(controller.onRefresh(), throwsFormatException);
    await controller.onRefresh();
    expect(controller.loadingState.value.dataOrNull, ref['data']);
  });

  test('收到的赞到达末页后刷新，能继续翻页且末页不再追加', () async {
    final controller = _Likes(input['likes']);
    addTearDown(controller.onClose);
    final rows = <List<int?>>[];
    for (final refresh in [true, true, false]) {
      await (refresh ? controller.onRefresh() : controller.onLoadMore());
      rows.add(
        controller.loadingState.value.data.second.map((e) => e.id).toList(),
      );
    }
    await controller.onLoadMore();
    expect(rows, ref['likes']);
  });
}
