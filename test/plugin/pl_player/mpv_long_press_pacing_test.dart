import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/plugin/pl_player/utils/mpv_long_press_pacing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('固定采样下按音画差调整临时倍率，保留用户目标和基础倍速', () {
    final rows = jsonDecode(
      File('test/fixtures/mpv_frame_drop_policy/hold-sync.json')
          .readAsStringSync(),
    ) as List;
    final actual = <String>[];
    for (final row in rows.cast<List>()) {
      final base = (row[1] as num).toDouble();
      final target = (row[2] as num).toDouble();
      final pacing = MpvLongPressPacing(base: base, target: target);
      final values = <Object>[row.first];
      var rate = pacing.initialRate;
      var ms = 0;
      var positionMs = 0;
      // 输入为每 200ms 的音频领先秒数，输出为这次采样后两轨共用的倍率。
      for (final (index, diff) in (row[3] as List).indexed) {
        ms += 200;
        positionMs = row.length > 4
            ? row[4][index]
            : positionMs + (200 * rate).round();
        rate =
            pacing.sample(
              nowMs: ms,
              positionMs: positionMs,
              lag: (diff as num?)?.toDouble(),
              rate: rate,
            ) ??
            rate;
        values.add(rate == rate.truncate() ? rate.truncate() : rate);
      }
      actual.add(values.join(' '));
      expect(pacing.base, base);
      expect(pacing.target, target);
    }
    expect(actual, File('test/ref/fate/mpv-hold-sync').readAsLinesSync());
  });
}
