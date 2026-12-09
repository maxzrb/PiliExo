import 'dart:io';

import 'package:PiliPlus/plugin/pl_player/models/audio_output_type.dart';
import 'package:PiliPlus/plugin/pl_player/models/bluetooth_latency.dart';
import 'package:PiliPlus/plugin/pl_player/utils/bluetooth_latency_service.dart';
import 'package:PiliPlus/plugin/pl_player/widgets/bluetooth_latency_overlay.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  const connected = BluetoothAudioInfo(
    isBluetooth: true,
    connected: true,
    active: true,
    protocol: BluetoothAudioProtocol.a2dp,
    refreshRate: 60,
  );

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('piliexo-overlay-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
  });
  setUp(() async {
    await GStorage.setting.putAll({
      SettingBoxKey.audioOutput: 'opensles,aaudio,audiotrack',
      SettingBoxKey.bluetoothLatencyCompensation: true,
      SettingBoxKey.bluetoothLatencyTrimMs: 20,
      SettingBoxKey.bluetoothLatencyTrimByOutput: <String, int>{
        'opensles': 100,
        'aaudio': 50,
      },
    });
    BluetoothLatencyService.instance.info.value = null;
  });
  tearDown(() {
    hideBluetoothLatencyOverlay();
    BluetoothLatencyService.instance.info.value = null;
  });
  tearDownAll(() async {
    await GStorage.setting.close();
    await directory.delete(recursive: true);
  });

  testWidgets('滑块浮层只拦截自己，点视频不关闭', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 720));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    BluetoothLatencyService.instance.info.value = connected;
    var backgroundTaps = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => backgroundTaps++,
            child: const SizedBox.expand(),
          ),
          floatingActionButton: Builder(
            builder: (context) => FloatingActionButton(
              onPressed: () => showBluetoothLatencyOverlay(
                context,
                output: AudioOutput.opensles,
              ),
              child: const Icon(Icons.tune),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text('蓝牙延迟补偿'), findsOneWidget);
    final slider = find.byType(Slider);
    expect(slider, findsOneWidget);
    final close = find.byTooltip('完成');
    expect(close, findsOneWidget);
    expect(tester.getCenter(close).dx, closeTo(180, 1));
    expect(tester.getCenter(close).dy, closeTo(360, 1));

    await tester.tapAt(const Offset(180, 120));
    await tester.pump();
    expect(backgroundTaps, 1);
    expect(find.text('蓝牙延迟补偿'), findsOneWidget);

    await tester.runAsync(() async {
      final rect = tester.getRect(slider);
      await tester.tapAt(Offset(rect.left + 1, rect.center.dy));
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await GStorage.setting.flush();
    });
    await tester.pumpAndSettle();
    expect(backgroundTaps, 1);
    expect(
      Pref.bluetoothLatencyTrimMsFor(AudioOutput.opensles),
      BluetoothLatencyPolicy.minTrimMs,
    );
    expect(find.text('蓝牙延迟补偿'), findsOneWidget);

    await tester.tap(close);
    await tester.pumpAndSettle();
    expect(find.text('蓝牙延迟补偿'), findsNothing);
  });
}
