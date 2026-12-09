import 'dart:io';

import 'package:PiliPlus/pages/setting/pages/bluetooth_latency_set.dart';
import 'package:PiliPlus/pages/setting/widgets/bluetooth_latency_test_dialog.dart';
import 'package:PiliPlus/plugin/pl_player/models/audio_output_type.dart';
import 'package:PiliPlus/plugin/pl_player/models/bluetooth_latency.dart';
import 'package:PiliPlus/plugin/pl_player/utils/bluetooth_latency_service.dart';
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
    directory = await Directory.systemTemp.createTemp('piliexo-calibration-');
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
  });
  tearDownAll(() async {
    await GStorage.setting.close();
    await directory.delete(recursive: true);
  });

  testWidgets('补偿开关使用右侧布局，断开时变灰、重连时恢复', (tester) async {
    final info = BluetoothLatencyService.instance.info;
    addTearDown(() => info.value = null);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          listTileTheme: const ListTileThemeData(
            controlAffinity: ListTileControlAffinity.leading,
          ),
        ),
        home: const BluetoothLatencySettingPage(),
      ),
    );
    await tester.pumpAndSettle();

    final control = find.byType(Switch);
    final icon = find.byIcon(Icons.bluetooth_rounded);
    expect(
      tester.getCenter(control).dx,
      greaterThan(tester.getCenter(icon).dx),
    );
    expect(tester.widget<Switch>(control).value, isTrue);
    expect(tester.widget<Switch>(control).onChanged, isNull);
    expect(find.text('额外补偿'), findsNothing);

    info.value = connected;
    await tester.pump();
    expect(tester.widget<Switch>(control).value, isTrue);
    expect(tester.widget<Switch>(control).onChanged, isNotNull);
    expect(find.text('额外补偿'), findsOneWidget);

    info.value = BluetoothAudioInfo.none;
    await tester.pump();
    expect(tester.widget<Switch>(control).value, isTrue);
    expect(tester.widget<Switch>(control).onChanged, isNull);
    expect(find.text('额外补偿'), findsNothing);
    expect(
      GStorage.setting.get(SettingBoxKey.bluetoothLatencyCompensation),
      isTrue,
    );
  });

  testWidgets('滑块按当前音频输出保存', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 720));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final info = BluetoothLatencyService.instance.info..value = connected;
    addTearDown(() => info.value = null);

    int? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              saved = await showDialog<int>(
                context: context,
                builder: (_) => const BluetoothLatencyTestDialog(
                  initialTrimMs: 100,
                ),
              );
            },
            child: const Text('打开'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('打开'));
    await tester.pumpAndSettle();
    final slider = find.byType(Slider);
    expect(tester.widget<Slider>(slider).value, 100);
    expect(find.textContaining('OpenSL ES'), findsOneWidget);
    for (final label in ['声音先到', '声音后到']) {
      expect(find.text(label), findsOneWidget);
    }

    final sliderBounds = tester.getRect(slider);
    await tester.tapAt(Offset(sliderBounds.left + 1, sliderBounds.center.dy));
    await tester.pump();
    expect(tester.widget<Slider>(slider).value, -250);

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(saved, -250);
  });

  test('额外补偿按音频输出分别保存，旧值先继承再分别覆盖', () async {
    expect(
      Pref.bluetoothLatencyTrimMsFor(AudioOutput.opensles),
      100,
    );
    expect(Pref.bluetoothLatencyTrimMsFor(AudioOutput.aaudio), 50);
    expect(Pref.bluetoothLatencyTrimMsFor(AudioOutput.audiotrack), 20);

    await BluetoothLatencyService.instance.setTrimMs(-35);
    expect(Pref.bluetoothLatencyTrimMsFor(AudioOutput.opensles), -35);
    expect(Pref.bluetoothLatencyTrimMsFor(AudioOutput.aaudio), 50);

    await GStorage.setting.put(
      SettingBoxKey.bluetoothLatencyTrimByOutput,
      <String, int>{'opensles': 100},
    );
    expect(Pref.bluetoothLatencyTrimMsFor(AudioOutput.aaudio), 20);
  });

  test('实时预览只改目标输出，松手前不写持久设置', () async {
    final info = BluetoothLatencyService.instance.info..value = connected;
    addTearDown(() => info.value = null);
    final service = BluetoothLatencyService.instance
      ..previewTrimMs(-35, output: AudioOutput.opensles);
    expect(service.trimMsFor(AudioOutput.opensles), -35);
    expect(Pref.bluetoothLatencyTrimMsFor(AudioOutput.opensles), 100);
    expect(
      service.signedDelayMs.value,
      service.computeDelayMs(trimMs: -35),
    );

    await service.setTrimMs(100, output: AudioOutput.opensles);
    expect(service.trimMsFor(AudioOutput.opensles), 100);
  });

  test('音频输出取回退顺序中的第一个后端', () {
    expect(AudioOutput.fromValue('aaudio,opensles'), AudioOutput.aaudio);
    expect(AudioOutput.fromValue('audiotrack'), AudioOutput.audiotrack);
    expect(AudioOutput.fromValue('unknown'), AudioOutput.opensles);
    expect(AudioOutput.opensles.bluetoothVideoDelayOffsetMs, -30);
    expect(AudioOutput.aaudio.bluetoothVideoDelayOffsetMs, 0);
    expect(AudioOutput.audiotrack.bluetoothVideoDelayOffsetMs, 50);
  });
}
