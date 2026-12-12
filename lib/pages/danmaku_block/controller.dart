import 'dart:convert';

import 'package:PiliPlus/http/danmaku_block.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/dm_block_type.dart';
import 'package:PiliPlus/models/user/danmaku_block.dart';
import 'package:archive/archive.dart' show getCrc32;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class DanmakuBlockController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final List<RxList<SimpleRule>> rules = List.generate(
    DmBlockType.values.length,
    (_) => <SimpleRule>[].obs,
  );

  late TabController tabController;
  final Rx<LoadingState<void>> syncState = LoadingState<void>.loading().obs;
  bool _querying = false;
  bool get hasLoadedRules => syncState.value.isSuccess;

  bool ensureRulesLoaded() {
    if (isClosed) return false;
    if (hasLoadedRules) return true;
    SmartDialog.showToast('请先完成屏蔽规则同步后再编辑');
    return false;
  }

  @override
  void onInit() {
    super.onInit();
    queryDanmakuFilter();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future<void> queryDanmakuFilter() async {
    if (_querying || hasLoadedRules || isClosed) return;
    _querying = true;
    syncState.value = LoadingState.loading();
    try {
      final result = await DanmakuFilterHttp.danmakuFilter();
      if (isClosed) return;
      if (result case Success(:final response)) {
        rules[0].assignAll(response.rule);
        rules[1].assignAll(response.rule1);
        rules[2].assignAll(response.rule2);
        syncState.value = const Success(null);
        if (response.toast case final toast?) {
          SmartDialog.showToast(toast);
        }
      } else {
        syncState.value = Error(result.toString());
        result.toast();
      }
    } catch (error) {
      if (!isClosed) {
        syncState.value = Error(error.toString());
        syncState.value.toast();
      }
    } finally {
      _querying = false;
    }
  }

  Future<void> danmakuFilterDel(int tabIndex, int itemIndex, int id) async {
    if (!ensureRulesLoaded()) return;
    SmartDialog.showLoading(msg: '正在删除弹幕屏蔽规则……');
    final res = await DanmakuFilterHttp.danmakuFilterDel(ids: id);
    SmartDialog.dismiss();
    if (res.isSuccess) {
      rules[tabIndex].removeAt(itemIndex);
      SmartDialog.showToast('删除成功');
    } else {
      res.toast();
    }
  }

  Future<void> danmakuFilterAdd({
    required String filter,
    required int type,
  }) async {
    if (!ensureRulesLoaded()) return;
    if (type == 2) {
      filter = getCrc32(ascii.encode(filter), 0).toRadixString(16);
    }
    SmartDialog.showLoading(msg: '正在添加弹幕屏蔽规则……');
    final res = await DanmakuFilterHttp.danmakuFilterAdd(
      filter: filter,
      type: type,
    );
    SmartDialog.dismiss();
    if (res case Success(:final response)) {
      rules[type].add(response);
      SmartDialog.showToast('添加成功');
    } else {
      res.toast();
    }
  }
}
