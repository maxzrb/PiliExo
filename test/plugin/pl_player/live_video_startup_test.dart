import 'dart:async';

import 'package:PiliPlus/plugin/pl_player/utils/live_video_startup.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('直播音频等到纹理到帧并合成后才放开', () async {
    final textureFrame = Completer<void>();
    final presentStarted = Completer<void>();
    final compositedFrame = Completer<void>();
    final events = <String>[];
    final pending = LiveVideoStartup().waitForFrame(
      firstTextureFrame: textureFrame.future,
      presentFrame: () {
        events.add('合成');
        presentStarted.complete();
        return compositedFrame.future;
      },
      enableAudio: () async => events.add('放声'),
    );

    expect(events, isEmpty);
    textureFrame.complete();
    await presentStarted.future;
    expect(events, ['合成']);
    compositedFrame.complete();
    await pending;
    expect(events, ['合成', '放声']);
  });

  test('启动遮罩消失并合成完成后才恢复音频', () async {
    final textureFrame = Completer<void>();
    final loadingHidden = Completer<void>();
    final compositedFrame = Completer<void>();
    final events = <String>[];
    final pending = LiveVideoStartup().waitForFrame(
      firstTextureFrame: textureFrame.future,
      presentFrame: () async {
        events.add('隐藏遮罩');
        loadingHidden.complete();
        await compositedFrame.future;
        events.add('合成');
      },
      enableAudio: () async {
        expect(loadingHidden.isCompleted, isTrue);
        events.add('放声');
      },
    );

    textureFrame.complete();
    await loadingHidden.future;
    expect(events, ['隐藏遮罩']);
    compositedFrame.complete();
    await pending;
    expect(events, ['隐藏遮罩', '合成', '放声']);
  });

  test('直播换源或关闭后，旧首帧不能打开音频', () async {
    final startup = LiveVideoStartup();
    final compositedFrame = Completer<void>();
    final pending = startup.waitForFrame(
      firstTextureFrame: Future<void>.value(),
      presentFrame: () => compositedFrame.future,
      enableAudio: () async => fail('旧直播不应解除静音'),
    );

    await Future<void>.value();
    startup.cancel();
    compositedFrame.complete();
    await pending;
  });
}
