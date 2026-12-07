class LiveVideoStartup {
  LiveVideoStartup({this.trace});

  final void Function(String event)? trace;
  bool _cancelled = false;

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    trace?.call('cancelled');
  }

  Future<void> waitForFrame({
    required Future<void> firstTextureFrame,
    required Future<void> Function() presentFrame,
    required Future<void> Function() enableAudio,
  }) async {
    trace?.call('texture.wait');
    await firstTextureFrame;
    if (_cancelled) return;
    trace?.call('texture.firstFrame');
    // 纹理到帧后，等 Flutter 合成画面再放出声音。
    await presentFrame();
    if (_cancelled) return;
    trace?.call('flutter.presented');
    await enableAudio();
    trace?.call('audio.restored');
  }
}
