import 'package:synchronized/synchronized.dart';

/// 选源可以并发，但同一播放器的打开操作必须串行。即使先后选中同一项，
/// 两次请求也有不同的身份，旧响应不能更新新一轮的状态。
class PlaybackRequests {
  final _lock = Lock();
  PlaybackRequest? _current;
  bool _closed = false;

  bool get isClosed => _closed;

  PlaybackRequest begin() => _current = PlaybackRequest._(this);

  void invalidate() => _current = null;

  void close() {
    _closed = true;
    invalidate();
  }
}

class PlaybackRequest {
  PlaybackRequest._(this._owner);

  final PlaybackRequests _owner;

  bool get isCurrent => !_owner.isClosed && identical(_owner._current, this);

  Future<void> open(Future<void> Function() action) =>
      _owner._lock.synchronized(() async {
        if (isCurrent) await action();
      });
}
