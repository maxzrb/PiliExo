import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/pages/home/view.dart' show userAvatar;
import 'package:PiliPlus/pages/main/controller.dart';
import 'package:PiliPlus/pages/mine/controller.dart';
import 'package:PiliPlus/services/account_service.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/rendering.dart'
    show RenderRepaintBoundary, debugDisableClipLayers;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart' show RxBool;
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart' show ColorScheme, MaterialApp;

class _Main extends Fake implements MainController {
  @override
  final accountService = AccountService()..isLogin.value = true;
  int taps = 0;

  @override
  void toMinePage() => taps++;
}

void main() {
  final input = jsonDecode(
    File('test/fixtures/home-avatar.json').readAsStringSync(),
  );
  final expected = jsonDecode(
    File('test/ref/fate/home-avatar').readAsStringSync(),
  );
  setUpAll(() async {
    GStorage.setting = await Hive.openBox('setting', bytes: Uint8List(0));
    GStorage.localCache = await Hive.openBox(
      'localCache',
      bytes: Uint8List(0),
    );
    await GStorage.setting.putAll({
      SettingBoxKey.horizontalScreen: false,
      SettingBoxKey.defaultPicQa: 100,
    });
    MineController.anonymity = RxBool(false);
  });
  tearDownAll(Hive.close);

  testWidgets('推荐顶栏在占位、头像加载、收起和展开时保持圆形，中心仍可点击', (tester) async {
    final main = _Main();
    final cache = _ImageFiles()..files[input['url']] = File(input['image']);
    CachedNetworkImageProvider.defaultCacheManager = cache;
    final key = GlobalKey();
    final rows = <List<int>>[];
    for (final row in input['rows']) {
      main.accountService.face.value = row[0] ? input['url'] : '';
      await _mountAvatar(tester, main, key, (row[1] as int).toDouble());
      await tester.pumpAndSettle();
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      // 沿横纵中线测实际不透明直径，并检查四角没有漏出底图。
      await tester.runAsync(() async {
        final image = await boundary.toImage();
        final bytes = (await image.toByteData())!;
        final w = image.width;
        final h = image.height;
        int opaque(int x, int y) =>
            bytes.getUint8(4 * (y * w + x) + 3) >= 128 ? 1 : 0;
        var dx = 0;
        var dy = 0;
        for (var x = 0; x < w; x++) {
          dx += opaque(x, h ~/ 2);
        }
        for (var y = 0; y < h; y++) {
          dy += opaque(w ~/ 2, y);
        }
        rows.add([
          dx,
          dy,
          opaque(0, 0) +
              opaque(w - 1, 0) +
              opaque(0, h - 1) +
              opaque(w - 1, h - 1),
        ]);
        image.dispose();
      });
    }
    expect(cache.accesses, [input['url']]);
    await tester.tap(find.byKey(key));
    await tester.pumpAndSettle();
    expect([rows, main.taps], expected['shapeAndTaps']);
  });

  testWidgets('顶栏真实头像从首帧到缓存重挂都不露出四角', (tester) async {
    final directory = Directory.systemTemp.createTempSync('avatar-frames-');
    final file = File('${directory.path}/avatar.png');
    addTearDown(() {
      PaintingBinding.instance.imageCache.clear();
      directory.deleteSync(recursive: true);
    });
    await tester.runAsync(
      () => _writePng(file, 128, 128, const Color(0xFF00FF00)),
    );
    final cache = _ImageFiles();
    CachedNetworkImageProvider.defaultCacheManager = cache;
    final main = _Main();
    final key = GlobalKey();
    final result = <String, List<int>>{};
    final times = (input['framesMs'] as List).cast<int>();
    for (final skip in [false, true]) {
      // 故障注入只跳过独立的裁剪图层，仍执行图片自身的画布裁剪。
      final mode = skip ? 'skipClipLayers' : 'normal';
      final url = 'https://example.test/$mode.png';
      cache.files[url] = file;
      main.accountService.face.value = url;
      debugDisableClipLayers = skip;
      try {
        for (final source in ['disk', 'memory']) {
          await _mountAvatar(tester, main, key, 34);
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final leaks = <int>[];
          var previous = 0;
          for (final ms in times) {
            await tester.pump(Duration(milliseconds: ms - previous));
            previous = ms;
            await tester.runAsync(() async {
              final image = await boundary.toImage();
              final data = (await image.toByteData())!;
              image.dispose();
              int green(int x, int y) {
                final pixel = (y * 34 + x) * 4;
                return data.getUint8(pixel + 1) - data.getUint8(pixel);
              }

              if (green(0, 0) > 0 ||
                  green(33, 0) > 0 ||
                  green(0, 33) > 0 ||
                  green(33, 33) > 0) {
                leaks.add(ms);
              }
              if (ms == times.last) expect(green(17, 17), 255);
            });
          }
          result['$mode/$source'] = leaks;
          await tester.pumpWidget(const SizedBox.shrink());
        }
      } finally {
        debugDisableClipLayers = false;
      }
      expect(cache.accesses.where((a) => a == url), hasLength(1));
    }
    expect(result, expected['exposedAtMs']);
  });

  testWidgets('按铺满卡片所需像素解码并复用图像', (tester) async {
    final cache = _ImageFiles();
    CachedNetworkImageProvider.defaultCacheManager = cache;

    final directory = Directory.systemTemp.createTempSync('cover-decode-');
    addTearDown(() {
      PaintingBinding.instance.imageCache.clear();
      directory.deleteSync(recursive: true);
    });

    const sourceSizes = [(240, 120), (120, 240), (40, 20)];
    const decodedSizes = [(200, 100), (100, 200), (40, 20)];
    for (final (index, (width, height)) in sourceSizes.indexed) {
      final url = 'https://example.test/thumbnail-$index.png';
      final file = File('${directory.path}/$index.png');
      await tester.runAsync(() async {
        await _writePng(file, width, height, const Color(0xFFFFFFFF));
      });
      cache.files[url] = file;

      Widget tree() => MediaQuery(
        data: const MediaQueryData(devicePixelRatio: 2),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: NetworkImgLayer(
              src: url,
              width: 50,
              height: 50,
              quality: 100,
              getPlaceHolder: () => const SizedBox.shrink(),
            ),
          ),
        ),
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(tree());
        await _waitForImage(tester.widget<Image>(find.byType(Image)).image);
      });
      await tester.pumpAndSettle();

      final image = tester.widget<RawImage>(find.byType(RawImage)).image;
      expect((image?.width, image?.height), decodedSizes[index]);
      expect(cache.accesses.where((access) => access == url), hasLength(1));

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(tree());
      await tester.pumpAndSettle();
      expect(cache.accesses.where((access) => access == url), hasLength(1));
    }
  });
}

Future<void> _writePng(File file, int width, int height, Color color) async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawColor(color, BlendMode.src);
  final picture = recorder.endRecording();
  final image = picture.toImageSync(width, height);
  picture.dispose();
  final bytes = (await image.toByteData(format: ui.ImageByteFormat.png))!;
  image.dispose();
  await file.writeAsBytes(bytes.buffer.asUint8List());
}

Future<void> _mountAvatar(
  WidgetTester tester,
  _Main main,
  GlobalKey key,
  double height,
) async {
  await tester.runAsync(() async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: RepaintBoundary(
            key: key,
            child: SizedBox(
              width: 34,
              height: height,
              child: Center(
                child: userAvatar(
                  colorScheme: const ColorScheme.light(),
                  mainController: main,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await _waitForImage(
      tester.widget<Image>(find.byType(Image).first).image,
    );
  });
}

Future<void> _waitForImage(ImageProvider provider) async {
  final rendered = Completer<void>();
  final stream = provider.resolve(ImageConfiguration.empty);
  final listener = ImageStreamListener(
    (info, _) {
      info.dispose();
      rendered.complete();
    },
    onError: rendered.completeError,
  );
  stream.addListener(listener);
  try {
    await rendered.future.timeout(const Duration(seconds: 4));
  } finally {
    stream.removeListener(listener);
  }
}

class _ImageFiles extends Fake implements BaseCacheManager {
  final files = <String, File>{};
  final accesses = <String>[];

  @override
  Stream<FileResponse> getFileStream(
    String url, {
    String? key,
    Map<String, String>? headers,
    bool withProgress = false,
  }) {
    accesses.add(url);
    return Stream.value(
      FileInfo(files[url]!, FileSource.Cache, DateTime.now(), url),
    );
  }
}
