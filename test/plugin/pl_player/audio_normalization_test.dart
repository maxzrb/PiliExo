import 'package:PiliPlus/models/common/audio_normalization.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:media_kit/media_kit.dart';

import '../../fixtures/upstream_20261229/samples.dart';

class _Player extends Fake implements NativePlayer {
  final levels = <double>[];
  @override
  Future<void> setVolume(double volume, {bool synchronized = true}) async =>
      levels.add(volume);
}

class _Boost with AudioNormalizationMixin {
  final commands = <List<String>>[];
  int result = 0;
  @override
  int runFilterCommand(Player player, List<String> args) {
    commands.add(args);
    return result;
  }
}

void main() {
  final ref = expected['boost'];
  test('原有三次方增益与半分贝步进，普通音量不发滤镜命令', () async {
    final player = _Player();
    final boost = _Boost();
    for (final volume in samples['boost']) {
      await boost.setVolumeCapped(player, volume);
    }
    boost.onAudioReconfigured(player);
    expect(player.levels, ref['volumes']);
    expect(boost.commands, [ref['install'], ref['change'], ref['remove']]);
  });
  test('重建音频图后重放最新增益，忽略旧播放器事件', () async {
    final player = _Player();
    final boost = _Boost();
    await boost.setVolumeCapped(player, 1.5);
    boost.onAudioReconfigured(player);
    await boost.setVolumeCapped(player, 2);
    boost.onAudioReconfigured(player);
    await boost.setVolumeCapped(_Player(), 1);
    boost.onAudioReconfigured(player);
    expect(boost.commands, [ref['install'], ref['change'], ref['change']]);
  });
  test('负回执不缓存为成功，重试只替换指定标签', () async {
    final player = _Player();
    final boost = _Boost()..result = -12;
    await boost.setVolumeCapped(player, 1.5);
    boost
      ..result = 0
      ..onAudioReconfigured(player)
      ..result = -12;
    await boost.setVolumeCapped(player, 2);
    boost.result = 0;
    await boost.setVolumeCapped(player, 2);
    expect(boost.commands, [
      ref['install'],
      ref['install'],
      ref['change'],
      [
        'af',
        'add',
        '@piliexoVol:alimiter=level_in=7.943:level_out=1:limit=1:level=0',
      ],
      ref['remove'],
      ref['change'],
    ]);
  });
}
