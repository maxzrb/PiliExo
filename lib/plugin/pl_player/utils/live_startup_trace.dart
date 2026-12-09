import 'dart:io';

import 'package:PiliPlus/utils/path_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

/// 直播起播诊断只在带 `PILIEXO_LIVE_START_TRACE` 的试机包中开启。
/// 不记录签名媒体地址，只记录时间点、主机、缓存和解码状态。
const bool liveStartupTraceEnabled = bool.fromEnvironment(
  'PILIEXO_LIVE_START_TRACE',
);

void liveStartupTrace(String event) {
  if (!liveStartupTraceEnabled) return;
  final micros = DateTime.now().microsecondsSinceEpoch;
  debugPrint('PILIEXO_LIVE_START $micros $event');
  try {
    if (appSupportDirPath.isNotEmpty) {
      File(p.join(appSupportDirPath, 'live-startup-trace.log'))
          .writeAsStringSync(
            '$micros $event\n',
            mode: FileMode.append,
            flush: true,
          );
    }
  } catch (_) {
    // 诊断写入失败不能影响播放。
  }
}
