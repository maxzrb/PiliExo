import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/plugin/pl_player/utils/mpv_rate_recovery.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('长按复速仅在音频持续领先且视频无法及时追平时校正一次', () {
    final rows = jsonDecode(
      File('test/fixtures/mpv_frame_drop_policy/rate-recovery.json')
          .readAsStringSync(),
    ) as List;
    final actual = <String>[];
    for (final row in rows.cast<List>()) {
      final recovery = MpvRateRecovery();
      var sample = 0;
      final corrections = <int>[];
      for (final event in row.skip(1)) {
        switch (event) {
          case [num from, num to]:
            recovery.changeRate(from.toDouble(), to.toDouble());
          case 'reset':
            recovery.reset();
          default:
            sample++;
            if (recovery.shouldRealign((event as num?)?.toDouble())) {
              corrections.add(sample);
            }
        }
      }
      actual.add(
        '${row.first} ${corrections.isEmpty ? '-' : corrections.join(',')}',
      );
    }
    expect(actual, File('test/ref/fate/mpv-rate-recovery').readAsLinesSync());
  });
}
