import 'dart:async' show StreamSubscription, Timer;
import 'dart:math' as math;

import 'package:PiliPlus/common/widgets/dialog/simple_dialog_option.dart';
import 'package:PiliPlus/common/widgets/progress_bar/segment_progress_bar.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/sponsor_block.dart';
import 'package:PiliPlus/models/common/sponsor_block/action_type.dart';
import 'package:PiliPlus/models/common/sponsor_block/segment_model.dart';
import 'package:PiliPlus/models/common/sponsor_block/segment_type.dart';
import 'package:PiliPlus/models/common/sponsor_block/skip_type.dart';
import 'package:PiliPlus/models_new/sponsor_block/segment_item.dart';
import 'package:PiliPlus/utils/duration_utils.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:easy_debounce/easy_throttle.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_kit/media_kit.dart';

mixin BlockConfigMixin {
  late final pgcSkipType = Pref.pgcSkipType;
  late final enablePgcSkip = pgcSkipType != SkipType.disable;
  late final enableSponsorBlock = Pref.enableSponsorBlock;
  late final enableBlock = enableSponsorBlock || enablePgcSkip;
  late final blockColor = Pref.blockColor;
  late final blockLimit = Pref.blockLimit * 1000;
  late final blockSettings = Pref.blockSettings;
  late final enableList = blockSettings
      .where((item) => item.second != SkipType.disable)
      .map((item) => item.first.name)
      .toSet();

  Color _getColor(SegmentType segment) => blockColor[segment.index];
}

mixin BlockMixin on GetxController {
  int? _lastPositionMs;
  (int, int)? _pendingSkip;

  int get blockDurationMs {
    final duration = player?.state.duration.inMilliseconds ?? 0;
    return duration > 0 ? duration : timeLength ?? 0;
  }

  double get blockPlaybackRate => player?.state.rate ?? 1.0;

  BlockConfigMixin get blockConfig;
  StreamSubscription<Duration>? _blockListener;
  StreamSubscription<Duration>? get blockListener => _blockListener;
  Object? _blockRequest;
  VoidCallback? _restoreBlockAudio;
  late final List<SegmentModel> _segmentList = <SegmentModel>[];
  late final RxList<Segment> segmentProgressList = <Segment>[].obs;

  Timer? _skipTimer;
  late final listKey = GlobalKey<AnimatedListState>();
  late final List<Object> listData = [];

  RxString? get videoLabel => null;
  Player? get player;
  bool get autoPlay;
  int? get timeLength;
  bool get preInitPlayer;
  int get currPosInMilliseconds;
  bool get isFullScreen => false;
  bool get canAutoSkip => true;
  Stream<Duration>? get positionStream => player?.stream.position;
  Stream<bool>? get playingStream => player?.stream.playing;
  bool get isPlaying => player?.state.playing ?? false;

  bool get isUgc;
  bool get isFileSource => false;
  bool get blockPlaybackReady => true;
  late final isBlock = isUgc || !blockConfig.enablePgcSkip;

  Future<void> querySponsorBlock({
    required String bvid,
    required int cid,
  }) async {
    resetBlock();

    final request = _blockRequest = Object();
    final result = await SponsorBlock.getSkipSegments(bvid: bvid, cid: cid);
    if (isClosed || !identical(request, _blockRequest)) return;
    switch (result) {
      case Success<List<SegmentItemModel>>(:final response):
        handleSBData(response);
      case Error(:final code) when code != 404:
        if (kDebugMode) {
          result.toast();
        }
      default:
    }
  }

  Future<void> initSkip() async {
    if (isClosed || !blockPlaybackReady || _segmentList.isEmpty) return;
    cancelBlockListener();
    _blockListener = positionStream?.listen(_onPosChanged);
  }

  VoidCallback? muteBlockOutput() {
    if (player case final NativePlayer output when !output.disposed) {
      final previous = output.getProperty('mute');
      output.setProperty('mute', 'yes');
      return () {
        if (!output.disposed) output.setProperty('mute', previous);
      };
    }
    return null;
  }

  void _updateBlockMute() {
    if (_segmentList.any((item) => item.muting)) {
      _restoreBlockAudio ??= muteBlockOutput();
    } else {
      _restoreBlockAudio?.call();
      _restoreBlockAudio = null;
    }
  }

  void _onPosChanged(Duration position) {
    final msPos = position.inMilliseconds;
    final allowSkip = canAutoSkip;
    for (final item in _segmentList) {
      if (item.action != ActionType.mute) continue;
      if (!item.segment.contains(msPos)) {
        item.muting = false;
        if (item.skipType == SkipType.skipManually) item.hasSkipped = false;
        continue;
      }
      if (!allowSkip || item.muting || item.hasSkipped) continue;
      switch (item.skipType) {
        case SkipType.alwaysSkip:
        case SkipType.skipOnce:
          item.muting = true;
          item.hasSkipped = item.skipType == SkipType.skipOnce;
        case SkipType.skipManually when offersManualBlockActions:
          item.hasSkipped = true;
          onAddItem(item);
        default:
          break;
      }
    }
    _updateBlockMute();

    // 静音按原始区间独立处理，不能被合并跳过或重复的进度事件挡住。
    var previous = _lastPositionMs;
    if (!allowSkip) {
      _lastPositionMs = msPos;
      return;
    }
    if (previous == msPos) return;
    // 回拖到片段内时记住落点，下一帧不能再按首次播放处理。
    final rewound = previous != null && msPos < previous;
    _lastPositionMs =
        rewound &&
            !_segmentList.any(
              (item) => _isAutomatic(item) && item.segment.contains(msPos),
            )
        ? null
        : msPos;
    if (_pendingSkip case final pending?) {
      if (pending.contains(msPos)) return;
      if (msPos >= pending.$2) previous = pending.$2;
      _pendingSkip = null;
    }

    final duration = blockDurationMs;
    if (duration > 0 && msPos >= duration) return;
    final step = (1000 * math.max(1.0, blockPlaybackRate)).round();
    List<SegmentModel>? prompts;
    for (final item in _segmentList) {
      if (!item.canSkip) continue;
      if (!item.segment.contains(msPos)) {
        if (item.skipType == SkipType.skipManually) item.hasSkipped = false;
        continue;
      }
      if (item.skipType == SkipType.skipManually) {
        if (offersManualBlockActions && !item.hasSkipped) {
          (prompts ??= []).add(item);
        }
        continue;
      }
      if (!_isAutomatic(item)) continue;
      // 首次收到位置时允许片头小幅过冲。大跨度拖动进片段中间不抢走用户目标。
      final start = item.segment.$1;
      final crossed = previous == null
          ? msPos - start < 1000
          : previous < start && msPos - previous <= step;
      if (!crossed) continue;
      final group = _groupFrom(item, duration);
      _pendingSkip = (start, group.end);
      for (final segment in group.items) {
        if (segment.skipType == SkipType.skipOnce) segment.hasSkipped = true;
      }
      _seekSegment(
        item,
        group.end,
        isSkip: true,
        userInitiated: false,
        merged: group.items,
      );
      return;
    }
    for (final item in prompts ?? const <SegmentModel>[]) {
      item.hasSkipped = true;
      onAddItem(item);
    }
  }

  bool _isAutomatic(SegmentModel item) =>
      item.canSkip &&
      !item.segment.isEq &&
      (item.skipType == SkipType.alwaysSkip ||
          (item.skipType == SkipType.skipOnce && !item.hasSkipped));

  // 列表按起点排序，重叠和首尾相接的自动片段只执行一次 seek。
  ({int end, List<SegmentModel> items}) _groupFrom(
    SegmentModel first,
    int duration, {
    bool initial = false,
  }) {
    var end = first.segment.$2;
    final items = <SegmentModel>[];
    for (final item in _segmentList) {
      final start = item.segment.$1;
      // 起播沿用原来不足 100ms 的片头衔接容差，正常播放只合并相接或重叠的段。
      if ((initial ? start - end >= 100 : start > end) ||
          (duration > 0 && start >= duration)) {
        break;
      }
      if (start < first.segment.$1 || !_isAutomatic(item)) continue;
      items.add(item);
      end = math.max(end, item.segment.$2);
    }
    return (end: duration > 0 ? math.min(end, duration) : end, items: items);
  }

  bool get offersManualBlockActions => false;

  void onBlockPrompt(SegmentModel item) {
    if (!_segmentList.contains(item)) return;
    if (item.action == ActionType.mute) {
      if (item.segment.contains(currPosInMilliseconds)) {
        item.muting = true;
        _updateBlockMute();
      }
    } else {
      onSkip(item);
    }
  }

  void handleSBData(List<SegmentItemModel> list) {
    if (isClosed) return;

    if (list.isNotEmpty) {
      try {
        final duration = list.first.videoDuration ?? timeLength;
        final added = list
            .where(
              (item) =>
                  blockConfig.enableList.contains(item.category) &&
                  (item.actionType == null ||
                      ActionType.values.any(
                        (e) => e.name == item.actionType,
                      )) &&
                  item.segment.length == 2 &&
                  item.segment[1] >= item.segment[0],
            )
            .map(
              (item) => SegmentModel.fromItemModel(
                item,
                isBlock ? blockConfig : null,
              ),
            )
            .toList();
        _segmentList
          ..addAll(added)
          ..sort();

        if (videoLabel case final label?) {
          label.value = _segmentList
              .where((item) => item.action == ActionType.full)
              .map((item) => item.segmentType.title)
              .toSet()
              .join('/');
        }

        if (duration != null && duration > 0) {
          segmentProgressList.addAll(
            added.where((item) => item.action != ActionType.full).map((item) {
              return Segment(
                start: (item.segment.$1 / duration).clamp(0.0, 1.0),
                end: (item.segment.$2 / duration).clamp(0.0, 1.0),
                color: blockConfig._getColor(item.segmentType),
              );
            }),
          );
        }

        if (_blockListener == null && (autoPlay || preInitPlayer)) {
          initSkip();
        }
      } catch (e) {
        if (kDebugMode) debugPrint('failed to parse sponsorblock: $e');
      }
    }
  }

  void onAddItem(Object item) {
    if (listData.contains(item)) return;
    listData.insert(0, item);
    listKey.currentState?.insertItem(0);
    _skipTimer ??= Timer.periodic(const Duration(seconds: 4), (_) {
      if (listData.isNotEmpty) {
        onRemoveItem(listData.length - 1, listData.last);
      }
    });
  }

  void onRemoveItem(int index, Object item) {
    EasyThrottle.throttle(
      'onRemoveItem',
      const Duration(milliseconds: 500),
      () {
        try {
          listData.removeAt(index);
          if (listData.isEmpty) {
            _stopSkipTimer();
          }
          listKey.currentState?.removeItem(
            index,
            (context, animation) => buildItem(item, animation),
          );
        } catch (_) {}
      },
    );
  }

  Widget buildItem(Object item, Animation<double> animation) =>
      throw UnimplementedError();

  void _stopSkipTimer() {
    if (_skipTimer != null) {
      _skipTimer!.cancel();
      _skipTimer = null;
    }
  }

  Future<void>? seekTo(Duration duration, {bool userInitiated = true});

  void _skipToast(SegmentModel item, List<SegmentModel> merged) {
    if (autoPlay && Pref.blockToast) {
      _showBlockToast('已跳过${item.segmentType.shortTitle}片段');
    }
    if (isBlock && Pref.blockTrack) {
      for (final segment in merged) {
        if (segment.uuid.isNotEmpty) {
          SponsorBlock.viewedVideoSponsorTime(segment.uuid);
        }
      }
    }
  }

  Future<void> onSkip(
    SegmentModel item, {
    bool isSkip = true,
    bool userInitiated = true,
  }) async {
    if (isSkip && !item.canSkip) return;
    final duration = blockDurationMs;
    final raw = isSkip ? item.segment.$2 : item.segment.$1;
    await _seekSegment(
      item,
      duration > 0 ? math.min(raw, duration) : raw,
      isSkip: isSkip,
      userInitiated: userInitiated,
      merged: [item],
    );
  }

  Future<void> _seekSegment(
    SegmentModel item,
    int target, {
    required bool isSkip,
    required bool userInitiated,
    required List<SegmentModel> merged,
  }) async {
    try {
      await seekTo(
        Duration(milliseconds: math.max(0, target)),
        userInitiated: userInitiated,
      );
      if (!_segmentList.contains(item) || isClosed) return;
      if (isSkip) {
        _skipToast(item, merged);
      } else {
        _showBlockToast('已跳至${item.segmentType.shortTitle}');
      }
    } catch (e) {
      if (!_segmentList.contains(item) || isClosed) return;
      if (!userInitiated && _pendingSkip == (item.segment.$1, target)) {
        _pendingSkip = null;
        for (final segment in merged) {
          if (segment.skipType == SkipType.skipOnce) segment.hasSkipped = false;
        }
      }
      if (kDebugMode) debugPrint('failed to skip: $e');
      _showBlockToast(
        '${item.segmentType.shortTitle}片段${isSkip ? '跳过' : '跳转'}失败',
      );
    }
  }

  void _showBlockToast(String msg) {
    SmartDialog.showToast(
      msg,
      alignment: isFullScreen ? const Alignment(0, 0.7) : null,
    );
  }

  void _showVoteDialog(SegmentModel segment) {
    showDialog(
      context: Get.context!,
      builder: (context) => SimpleDialog(
        clipBehavior: .hardEdge,
        contentPadding: const .symmetric(vertical: 10),
        children: [
          DialogOption(
            child: const Text('赞成票', style: TextStyle(fontSize: 14)),
            onPressed: () {
              Get.back();
              _doVote(segment.uuid, 1);
            },
          ),
          DialogOption(
            child: const Text('反对票', style: TextStyle(fontSize: 14)),
            onPressed: () {
              Get.back();
              _doVote(segment.uuid, 0);
            },
          ),
          DialogOption(
            child: const Text('更改类别', style: TextStyle(fontSize: 14)),
            onPressed: () {
              Get.back();
              _showCategoryDialog(segment);
            },
          ),
        ],
      ),
    );
  }

  void _doVote(String uuid, int type) => SponsorBlock.voteOnSponsorTime(
    uuid: uuid,
    type: type,
  ).then((i) => SmartDialog.showToast(i.isSuccess ? '投票成功' : '投票失败: $i'));

  void _showCategoryDialog(SegmentModel segment) {
    showDialog(
      context: Get.context!,
      builder: (context) => SimpleDialog(
        clipBehavior: .hardEdge,
        contentPadding: const .symmetric(vertical: 10),
        children: SegmentType.values
            .where(
              (item) =>
                  item != segment.segmentType &&
                  item.toActionType.contains(segment.action),
            )
            .map(
              (item) => ListTile(
                dense: true,
                onTap: () {
                  Get.back();
                  SponsorBlock.voteOnSponsorTime(
                    uuid: segment.uuid,
                    category: item,
                  ).then((i) {
                    SmartDialog.showToast(
                      '类别更改${i.isSuccess ? '成功' : '失败: $i'}',
                    );
                  });
                },
                title: Text.rich(
                  TextSpan(
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: blockConfig._getColor(item),
                          ),
                        ),
                        style: const TextStyle(fontSize: 14, height: 1),
                      ),
                      TextSpan(
                        text: ' ${item.title}',
                        style: const TextStyle(fontSize: 14, height: 1),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  void showSBDetail() {
    showDialog(
      context: Get.context!,
      builder: (context) => SimpleDialog(
        clipBehavior: .hardEdge,
        contentPadding: const .symmetric(vertical: 10),
        children: _segmentList
            .map(
              (item) => ListTile(
                onTap: () {
                  Get.back();
                  if (isBlock) {
                    _showVoteDialog(item);
                  }
                },
                dense: true,
                title: Text.rich(
                  TextSpan(
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: blockConfig._getColor(item.segmentType),
                          ),
                        ),
                        style: const TextStyle(fontSize: 14, height: 1),
                      ),
                      TextSpan(
                        text: ' ${item.segmentType.title}',
                        style: const TextStyle(fontSize: 14, height: 1),
                      ),
                    ],
                  ),
                ),
                contentPadding: const EdgeInsets.only(left: 16, right: 8),
                subtitle: Text(
                  '${DurationUtils.formatDuration(item.segment.$1 / 1000)} 至 ${DurationUtils.formatDuration(item.segment.$2 / 1000)}',
                  style: const TextStyle(fontSize: 13),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.canSkip ? item.skipType.label : item.action.title,
                      style: const TextStyle(fontSize: 13),
                    ),
                    if (item.action != ActionType.full)
                      SizedBox(
                        width: 36,
                        height: 36,
                        child: IconButton(
                          tooltip:
                              item.canSkip && item.skipType != SkipType.showOnly
                              ? '跳过此片段'
                              : '跳至此片段',
                          onPressed: () {
                            Get.back();
                            onSkip(
                              item,
                              isSkip:
                                  item.canSkip &&
                                  item.skipType != SkipType.showOnly,
                            );
                          },
                          style: IconButton.styleFrom(
                            padding: EdgeInsets.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: Icon(
                            item.canSkip && item.skipType != SkipType.showOnly
                                ? MdiIcons.debugStepOver
                                : Icons.my_location,
                            size: 18,
                            color: ColorScheme.of(
                              context,
                            ).onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                      )
                    else
                      const SizedBox(width: 10),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  void cancelBlockListener() {
    _lastPositionMs = null;
    _pendingSkip = null;
    if (_blockListener != null) {
      _blockListener!.cancel();
      _blockListener = null;
    }
    _restoreBlockAudio?.call();
    _restoreBlockAudio = null;
  }

  void resetBlock() {
    cancelBlockListener();
    _blockRequest = null;

    videoLabel?.value = '';
    _segmentList.clear();
    segmentProgressList.clear();
  }

  Duration? getFirstSegment([int pos = 0]) {
    for (final item in _segmentList) {
      if (item.segment.$1 - pos >= 100) break;
      if (!_isAutomatic(item) || item.segment.$2 <= pos) continue;
      // 尚未打开新媒体，旧播放器的时长可能属于上一集。
      final group = _groupFrom(item, timeLength ?? 0, initial: true);
      if (group.end <= pos) break;
      for (final segment in group.items) {
        if (segment.skipType == SkipType.skipOnce) segment.hasSkipped = true;
      }
      _skipToast(item, group.items);
      return Duration(milliseconds: group.end);
    }
    return pos == 0 ? null : Duration(milliseconds: pos);
  }

  @override
  void onClose() {
    _stopSkipTimer();
    if (blockConfig.enableBlock) {
      resetBlock();
    }
    super.onClose();
  }
}
