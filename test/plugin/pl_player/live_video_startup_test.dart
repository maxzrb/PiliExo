import 'dart:async';

import 'package:PiliPlus/plugin/pl_player/utils/live_video_startup.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('直播音频等到纹理到帧并合成后才放开', () async {
    final textureFrame = Completer<void>();
    final compositedFrame = Completer<void>();
    final events = <String>[];
    final pending = LiveVideoStartup().waitForFrame(
      firstTextureFrame: textureFrame.future,
      presentFrame: () {
        events.add('合成');
        return compositedFrame.future;
      },
      enableAudio: () => events.add('放声'),
    );

    expect(events, isEmpty);
    textureFrame.complete();
    await Future<void>.value();
    expect(events, ['合成']);
    compositedFrame.complete();
    await pending;
    expect(events, ['合成', '放声']);
  });

  test('直播换源或关闭后，旧首帧不能打开音频', () async {
    final startup = LiveVideoStartup();
    final compositedFrame = Completer<void>();
    final pending = startup.waitForFrame(
      firstTextureFrame: Future<void>.value(),
      presentFrame: () => compositedFrame.future,
      enableAudio: () => fail('旧直播不应解除静音'),
    );

    await Future<void>.value();
    startup.cancel();
    compositedFrame.complete();
    await pending;
  });
}
