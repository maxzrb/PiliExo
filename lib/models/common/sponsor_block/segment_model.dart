import 'package:PiliPlus/models/common/sponsor_block/action_type.dart';
import 'package:PiliPlus/models/common/sponsor_block/segment_type.dart';
import 'package:PiliPlus/models/common/sponsor_block/skip_type.dart';
import 'package:PiliPlus/models_new/sponsor_block/segment_item.dart';
import 'package:PiliPlus/pages/sponsor_block/block_mixin.dart';
import 'package:PiliPlus/utils/storage_pref.dart';

class SegmentModel implements Comparable<SegmentModel> {
  SegmentModel({
    required this.uuid,
    required this.segmentType,
    required this.segment,
    required this.skipType,
    required this.action,
  });
  final String uuid;
  final SegmentType segmentType;
  final (int, int) segment;
  final SkipType skipType;
  final ActionType action;
  bool hasSkipped = false;
  bool muting = false;

  bool get canSkip => action == ActionType.skip;

  factory SegmentModel.fromItemModel(
    SegmentItemModel model,
    BlockConfigMixin? config,
  ) {
    final segmentType = SegmentType.values.byName(model.category);
    final start = model.segment[0];
    final end = model.segment[1];
    // 旧缓存与官方片头片尾可能没有 actionType。
    final action = model.actionType == null
        ? (start == 0 && end == 0
              ? ActionType.full
              : segmentType.toActionType.first)
        : ActionType.values.byName(model.actionType!);
    final segment = switch (action) {
      ActionType.full => (0, 0),
      ActionType.poi => (start, start),
      _ => (start, end),
    };
    final mode =
        config?.blockSettings[segmentType.index].second ?? Pref.pgcSkipType;
    final skipType = switch (action) {
      ActionType.full || ActionType.poi => SkipType.showOnly,
      ActionType.skip || ActionType.mute =>
        segment.isEq ||
                (action == ActionType.skip &&
                    config != null &&
                    segment.length < config.blockLimit)
            ? SkipType.showOnly
            : mode,
    };

    return SegmentModel(
      uuid: model.uuid,
      segmentType: segmentType,
      segment: segment,
      skipType: skipType,
      action: action,
    );
  }

  @override
  int compareTo(SegmentModel other) => segment.$1.compareTo(other.segment.$1);
}

extension IntRecordExt on (int, int) {
  bool get isEq => $1 == $2;
  int get length => $2 - $1;
  bool contains(num other) => $1 <= other && other < $2;
}
