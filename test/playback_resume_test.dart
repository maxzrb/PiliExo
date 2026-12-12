import 'package:PiliPlus/plugin/pl_player/models/playback_resume.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const history = Duration(seconds: 3347);

  test('failed startup keeps the history protected through exit', () {
    final resume = PlaybackResume(history);
    for (var seconds = 0; seconds <= 6; seconds++) {
      expect(resume.confirm(Duration(seconds: seconds)), isFalse);
      expect(resume.pendingTarget, history);
    }
  });

  test('real position near the target completes recovery exactly once', () {
    final resume = PlaybackResume(history);
    expect(resume.confirm(const Duration(milliseconds: 3346100)), isTrue);
    expect(resume.pendingTarget, isNull);
    expect(resume.confirm(history), isFalse);
  });

  test('manual seek during loading replaces the old target', () {
    final resume = PlaybackResume(history)
      ..selectByUser(const Duration(seconds: 53));
    expect(resume.takeUserSeek(), const Duration(seconds: 53));
    expect(resume.takeUserSeek(), isNull);
    expect(resume.confirm(const Duration(seconds: 53)), isTrue);
  });

  test('automatic intro skip cannot confirm unrelated history', () {
    final resume = PlaybackResume(history);
    expect(resume.confirm(const Duration(seconds: 90)), isFalse);
    expect(resume.pendingTarget, history);
  });

  test('cancel releases history and permits a new short progress', () {
    final resume = PlaybackResume(history);
    expect(resume.confirm(Duration.zero), isFalse);
    resume.cancel();
    expect(resume.pendingTarget, isNull);
    expect(resume.confirm(const Duration(seconds: 2)), isFalse);
  });
}
