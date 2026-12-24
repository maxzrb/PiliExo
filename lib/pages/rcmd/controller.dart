import 'dart:async';

import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/video.dart';
import 'package:PiliPlus/pages/common/common_controller.dart'
    show RefreshImplMixin;
import 'package:PiliPlus/utils/global_data.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/models/model_rec_video_item.dart';
import 'package:PiliPlus/pages/common/common_list_controller.dart';
import 'package:PiliPlus/services/logger.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/accounts/account.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:get/get.dart' show BoolExtension;

typedef _RcmdBatchContext = ({
  Account account,
  int ratio,
  List<Object?> filters,
});

class RcmdController
    extends
        CommonListController<
          List<BaseRcmdVideoItemModel>,
          BaseRcmdVideoItemModel
        >
    with RefreshImplMixin {
  late bool enableSaveLastData = Pref.enableSaveLastData;
  int get appRcmdRatio => Pref.appRcmdRatio;
  int? lastRefreshAt;
  late bool savedRcmdTip = Pref.savedRcmdTip;

  int _networkPage = 0;
  final _pendingVideos = <BaseRcmdVideoItemModel>[];
  DateTime? _pendingFetchedAt;
  _RcmdBatchContext? _batchContext;
  static const _pendingMaxAge = Duration(minutes: 30);
  double _lastScrollOffset = 0;
  final manualLoad = false.obs;
  bool _replaceOnNextBatch = false;
  bool _refreshRequested = false;
  Future<void>? _loadingFuture;
  int _generation = 0;

  @override
  bool get isEnd => false;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_loadMoreOnScroll);
    page = 0;
  }

  @override
  void onReady() {
    super.onReady();
    if (!isClosed && loadingState.value is Loading) unawaited(queryData());
  }

  void _loadMoreOnScroll() {
    if (scrollController.positions.length != 1) return;
    final position = scrollController.position;
    final movingDown = position.pixels > _lastScrollOffset;
    _lastScrollOffset = position.pixels;
    if (!manualLoad.value &&
        !isLoading &&
        movingDown &&
        position.extentBefore > 0 &&
        position.extentAfter < 200) {
      onLoadMore();
    }
  }

  // 首屏太短时没有滚动事件，只在成功追加内容后按布局结果继续补页。
  void _fillViewport() {
    if (Pref.rcmdLoadLimit != 0) return;
    final generation = _generation;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (generation != _generation) return;
      if (isClosed ||
          isLoading ||
          manualLoad.value ||
          scrollController.positions.length != 1) {
        return;
      }
      final position = scrollController.position;
      if (position.hasContentDimensions && position.extentAfter < 200) {
        onLoadMore();
      }
    });
  }

  @override
  Future<LoadingState<List<BaseRcmdVideoItemModel>>> customGetData() async {
    try {
      return await switch (appRcmdRatio) {
        0 => VideoHttp.rcmdVideoList(freshIdx: _networkPage, ps: 20),
        100 => VideoHttp.rcmdVideoListApp(freshIdx: _networkPage),
        _ => VideoHttp.rcmdVideoListMixed(
          freshIdx: _networkPage,
          appRatio: appRcmdRatio,
        ),
      };
    } on Exception catch (error) {
      logger.w('推荐获取失败: $error');
      return Error(error.toString());
    }
  }

  _RcmdBatchContext _readBatchContext() => (
    account: Accounts.get(.recommend),
    ratio: appRcmdRatio,
    filters: <Object?>[
      Pref.banWordForRecommend,
      Pref.banWordForRecommendUpName,
      Pref.banWordForZone,
      Pref.minDurationForRcmd,
      Pref.minPlayForRcmd,
      Pref.minLikeRatioForRecommend,
      Pref.exemptFilterForFollowed,
      Pref.filterUnplayableAppRecommend,
      Set<int>.of(GlobalData().blackMids),
      Pref.recommendAllowedMids.toSet(),
      Pref.recommendBlockedMids.toSet(),
    ],
  );

  bool _hasBatchContextChanged(_RcmdBatchContext context) {
    final previous = _batchContext;
    const equality = DeepCollectionEquality();
    return previous == null ||
        previous.account != context.account ||
        previous.ratio != context.ratio ||
        !equality.equals(previous.filters, context.filters);
  }

  void _invalidateBatchContext(_RcmdBatchContext context) {
    final changed = _batchContext != null;
    _batchContext = context;
    _generation++;
    _pendingVideos.clear();
    _pendingFetchedAt = null;
    _networkPage = 0;
    page = 0;
    isLoading = false;
    _loadingFuture = null;
    _refreshRequested = false;
    if (changed) _replaceOnNextBatch = true;
  }

  @override
  Future<void> queryData([bool isRefresh = true]) {
    if (isClosed) return Future.value();
    final context = _readBatchContext();
    if (_hasBatchContextChanged(context)) _invalidateBatchContext(context);
    if (_loadingFuture != null) {
      _refreshRequested |= isRefresh;
      return _loadingFuture!;
    }
    return _loadingFuture = _loadBatch(isRefresh);
  }

  Future<void> _loadBatch(bool isRefresh) async {
    if (_replaceOnNextBatch ||
        loadingState.value is! Success<List<BaseRcmdVideoItemModel>?>) {
      isRefresh = true;
    }
    final generation = _generation;
    isLoading = true;
    try {
      if (_pendingFetchedAt != null &&
          DateTime.now().difference(_pendingFetchedAt!) >= _pendingMaxAge) {
        _pendingVideos.clear();
        _pendingFetchedAt = null;
      }
      final usePending = _pendingVideos.isNotEmpty;
      if (isRefresh) {
        if (!usePending) _networkPage = 0;
      }
      // 缓存也异步交付，避免列表构建时触发加载更多并立即修改响应式列表。
      final res = await (usePending
          ? Future.value(Success(_pendingVideos))
          : customGetData());
      if (isClosed || generation != _generation) return;
      isRefresh |= _refreshRequested;
      final context = _readBatchContext();
      if (_hasBatchContextChanged(context)) {
        _invalidateBatchContext(context);
        return await queryData(isRefresh);
      }
      _refreshRequested = false;
      if (res case Success(:final response)) {
        if (!usePending) {
          _networkPage++;
          if (Pref.appRcmdRatioPending) {
            unawaited(
              GStorage.setting.delete(SettingBoxKey.appRcmdRatioPending),
            );
          }
          _pendingVideos.addAll(response);
          _pendingFetchedAt = DateTime.now();
        }
        final limit = Pref.rcmdLoadLimit;
        final count = limit > 0 && limit < _pendingVideos.length
            ? limit
            : _pendingVideos.length;
        final items = _pendingVideos.sublist(0, count);
        _pendingVideos.removeRange(0, count);
        if (_pendingVideos.isEmpty) _pendingFetchedAt = null;
        // 空批次保留原列表和下一页游标。只有用户明确重试才能继续请求。
        manualLoad.value = items.isEmpty;
        if (!isRefresh && items.isEmpty) return;
        if (isRefresh) {
          int? nextRefreshAt;
          if (enableSaveLastData && !_replaceOnNextBatch) {
            if (loadingState.value case Success(:final response)) {
              if (response != null && response.isNotEmpty) {
                nextRefreshAt = savedRcmdTip ? items.length : null;
                items.addAll(
                  response.length > 200 ? response.take(50) : response,
                );
              }
            }
          }
          page = 0;
          lastRefreshAt = nextRefreshAt;
          loadingState.value = Success(items);
        } else if (loadingState.value case Success(:final response)) {
          response?.addAll(items);
          loadingState.refresh();
        }
        _replaceOnNextBatch = false;
        page++;
        if (items.isNotEmpty) _fillViewport();
      } else if (res case Error failure) {
        if (!isRefresh) manualLoad.value = true;
        if (isRefresh &&
            (_replaceOnNextBatch ||
                !enableSaveLastData ||
                loadingState.value
                    is! Success<List<BaseRcmdVideoItemModel>?>)) {
          lastRefreshAt = null;
          loadingState.value = failure;
        } else {
          failure.toast();
        }
      }
    } finally {
      if (generation == _generation) {
        isLoading = false;
        _loadingFuture = null;
      }
    }
  }

  @override
  Future<void> onRefresh() {
    return queryData();
  }
}
