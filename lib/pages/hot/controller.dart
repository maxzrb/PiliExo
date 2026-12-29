import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/video.dart';
import 'package:PiliPlus/models/model_hot_video_item.dart';
import 'package:PiliPlus/pages/common/common_controller.dart'
    show RefreshImplMixin;
import 'package:PiliPlus/pages/common/common_list_controller.dart';

class HotController
    extends CommonListController<HotVideoListData, HotVideoItemModel>
    with RefreshImplMixin {
  @override
  void onInit() {
    super.onInit();
    queryData();
  }

  @override
  Future<LoadingState<HotVideoListData>> customGetData() =>
      VideoHttp.hotVideoList(
        pn: page,
        ps: 20,
      );

  // 同一轮最多自动补到第 3 页，避免过滤后只剩少量卡片时列表反复触底。
  static const _pageLimit = 3;
  static const _cooldown = Duration(milliseconds: 1200);
  int _generation = 0;
  int _filteredPages = 0;
  DateTime? _lastReply;
  bool needsContinue = false;

  @override
  Future<void> queryData([bool isRefresh = true]) async {
    if (isClosed || (!isRefresh && (isLoading || isEnd || needsContinue))) {
      return;
    }
    if (isRefresh) {
      _generation++;
      page = 1;
      isEnd = needsContinue = false;
      _filteredPages = 0;
    }
    final generation = _generation;
    isLoading = true;
    try {
      while (true) {
        final last = _lastReply;
        if (last != null &&
            (_filteredPages >= 2 || (!isRefresh && _filteredPages == 0))) {
          final wait = _cooldown - DateTime.now().difference(last);
          if (wait > Duration.zero) await Future<void>.delayed(wait);
          if (isClosed || generation != _generation) return;
        }

        final result = await customGetData();
        if (isClosed || generation != _generation) return;
        if (result case Error(:final errMsg)) {
          if (isRefresh && !handleError(errMsg)) {
            loadingState.value = result;
          } else if (!isRefresh) {
            needsContinue = true;
            loadingState.refresh();
          }
          return;
        }
        final data = result.data;
        isEnd = data.noMore || data.rawCount == 0;
        page++;
        if (data.rawCount > data.list.length) {
          _filteredPages++;
          _lastReply = DateTime.now();
        } else {
          _filteredPages = 0;
          _lastReply = null;
        }
        needsContinue = !isEnd && _filteredPages >= _pageLimit;
        if (data.list.isEmpty && !isEnd && !needsContinue) continue;

        final list = isRefresh ? null : loadingState.value.dataOrNull;
        if (list != null) {
          list.addAll(data.list);
          loadingState.refresh();
        } else {
          loadingState.value = Success(List.of(data.list));
        }
        return;
      }
    } finally {
      if (generation == _generation) isLoading = false;
    }
  }

  void continueLoading() {
    if (isLoading || isEnd || !needsContinue) return;
    _filteredPages = 0;
    needsContinue = false;
    onLoadMore();
  }
}
