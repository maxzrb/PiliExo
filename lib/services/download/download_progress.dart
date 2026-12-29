class DownloadTrack {
  int received = 0;
  int total = 0;
  int _transferred = 0;

  // 断点前已有的字节只参与进度计算。
  void start(int offset, int length) {
    received = offset;
    total = length;
    _transferred = 0;
  }

  void add(int bytes) {
    received += bytes;
    _transferred += bytes;
  }
}

class DownloadProgress {
  DownloadProgress({required bool hasAudio, this.audioOnly = false})
    : audio = hasAudio || audioOnly ? DownloadTrack() : null;

  final bool audioOnly;

  final video = DownloadTrack();
  final DownloadTrack? audio;

  int get received => video.received + (audio?.received ?? 0);

  // 两轨长度都已知后再显示百分比，避免视频先完成时误报 100%。
  int get total => (!audioOnly && video.total <= 0) || audio?.total == 0
      ? 0
      : video.total + (audio?.total ?? 0);

  int? bytesPerSecond;

  void sample(Duration elapsed) {
    if (elapsed.inMicroseconds <= 0) return;
    final bytes = video._transferred + (audio?._transferred ?? 0);
    bytesPerSecond =
        (bytes * Duration.microsecondsPerSecond / elapsed.inMicroseconds)
            .round();
    video._transferred = 0;
    audio?._transferred = 0;
  }

  String? get speed {
    final rate = bytesPerSecond;
    if (rate == null) return null;
    if (rate < 1024) return '$rate B/s';
    if (rate < 1024 * 1024) return '${(rate / 1024).toStringAsFixed(2)} KB/s';
    return '${(rate / (1024 * 1024)).toStringAsFixed(2)} MB/s';
  }
}
