class LiveVideoStartup {
  bool _cancelled = false;

  void cancel() => _cancelled = true;

  Future<void> waitForFrame({
    required Future<void> firstTextureFrame,
    required Future<void> Function() presentFrame,
    required void Function() enableAudio,
  }) async {
    await firstTextureFrame;
    if (_cancelled) return;
    // 纹理到帧后，等 Flutter 合成画面再放出声音。
    await presentFrame();
    if (!_cancelled) enableAudio();
  }
}
