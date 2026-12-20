import 'package:PiliPlus/utils/offline_audio_index.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('OfflineAudioIndex.resolve', () {
    test('指定 index 时按 index 定位', () {
      expect(
        OfflineAudioIndex.resolve(const [11, 22, 33], index: 1),
        1,
      );
    });

    test('index 越界时裁剪到合法范围', () {
      expect(
        OfflineAudioIndex.resolve(const [11, 22, 33], index: -5),
        0,
      );
      expect(
        OfflineAudioIndex.resolve(const [11, 22, 33], index: 99),
        2,
      );
    });

    test('未指定 index 时按 cid 定位', () {
      expect(
        OfflineAudioIndex.resolve(const [11, 22, 33], cid: 22),
        1,
      );
    });

    test('cid 不存在时回到 0', () {
      expect(
        OfflineAudioIndex.resolve(const [11, 22, 33], cid: 44),
        0,
      );
    });

    test('同时存在时 index 优先于 cid', () {
      expect(
        OfflineAudioIndex.resolve(const [11, 22, 33], cid: 11, index: 2),
        2,
      );
    });

    test('列表为空时返回 0 且不因越界 index 报错', () {
      expect(
        OfflineAudioIndex.resolve(const <int>[], cid: 1, index: 5),
        0,
      );
    });

    test('既无 index 也无 cid 时回到 0', () {
      expect(
        OfflineAudioIndex.resolve(const [11, 22, 33]),
        0,
      );
    });
  });
}
