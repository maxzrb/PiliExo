import 'package:PiliPlus/plugin/pl_player/utils/mpv_audio_options.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('点播 OpenSL 预开音频设备并保留回退顺序和原音调', () {
    const output = 'opensles,aaudio,audiotrack';
    final options = MpvAudioOptions.forOutput(
      isAndroid: true,
      output: output,
    );
    expect(options['ao'], output);
    expect(options['audio-buffer'], '0.02');
    expect(options['opensles-buffer-size-in-ms'], '20');
    expect(options['audio-stream-silence'], 'yes');
    expect(options['audio-wait-open'], '0.10');
    expect(options['audio-pitch-correction'], 'yes');
    expect(options, isNot(contains('af')));
  });

  test('点播 AAudio 使用已对照的低延迟模式，不强制更小的驱动容量', () {
    final options = MpvAudioOptions.forOutput(
      isAndroid: true,
      output: 'aaudio,opensles,audiotrack',
    );
    expect(options['audio-buffer'], '0.05');
    expect(options['aaudio-performance-mode'], 'low-latency');
    expect(options['audio-stream-silence'], 'yes');
    expect(options['audio-wait-open'], '0.10');
    expect(options, isNot(contains('aaudio-buffer-capacity')));
    expect(options, isNot(contains('aaudio-session-id')));
    expect(options, isNot(contains('aaudio-adaptive-session')));
    expect(options, isNot(contains('af')));
    expect(options['audio-pitch-correction'], 'yes');
  });

  test('AudioTrack 缩短软件队列，保留设备容量和驱动回退顺序', () {
    const output = 'audiotrack,aaudio,opensles';
    expect(MpvAudioOptions.forOutput(isAndroid: true, output: output), {
      'audio-pitch-correction': 'yes',
      'ao': output,
      'audio-buffer': '0.10',
      'audio-stream-silence': 'yes',
      'audio-wait-open': '0.10',
    });
  });

  test('AAudio回退顺序与已通过手测包一致，不附加AudioTrack候选参数', () {
    const output = 'aaudio,opensles,audiotrack';
    expect(MpvAudioOptions.forOutput(isAndroid: true, output: output), {
      'audio-pitch-correction': 'yes',
      'ao': output,
      'audio-buffer': '0.05',
      'aaudio-performance-mode': 'low-latency',
      'audio-stream-silence': 'yes',
      'audio-wait-open': '0.10',
    });
  });

  test('直播保留原有低缓冲，不做点播音频设备预热', () {
    final opensles = MpvAudioOptions.forOutput(
      isAndroid: true,
      output: 'opensles,aaudio,audiotrack',
      isLive: true,
    );
    expect(opensles['audio-buffer'], '0.02');
    expect(opensles['opensles-buffer-size-in-ms'], '20');
    expect(opensles, isNot(contains('audio-stream-silence')));
    expect(opensles, isNot(contains('audio-wait-open')));

    final aaudio = MpvAudioOptions.forOutput(
      isAndroid: true,
      output: 'aaudio,opensles,audiotrack',
      isLive: true,
    );
    expect(aaudio['audio-buffer'], '0.05');
    expect(aaudio['aaudio-performance-mode'], 'low-latency');
    expect(aaudio, isNot(contains('audio-stream-silence')));
    expect(aaudio, isNot(contains('audio-wait-open')));
  });

  test('其他平台不接收 Android 音频驱动参数，倍速仍保持原音调', () {
    expect(
      MpvAudioOptions.forOutput(isAndroid: false, output: 'opensles'),
      {'audio-pitch-correction': 'yes'},
    );
  });
}
