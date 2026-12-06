import 'dart:io';

import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:path/path.dart' as path;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('启动后旧空降助手默认地址切换到新地址', () async {
    final directory = await Directory.systemTemp.createTemp('piliexo-block-');
    addTearDown(() async {
      await Hive.close();
      await directory.delete(recursive: true);
    });
    appSupportDirPath = directory.path;
    Hive.init(path.join(directory.path, 'hive'));
    final setting = await Hive.openBox('setting');
    await setting.put(SettingBoxKey.blockServer, 'https://www.bsbsb.top');
    await setting.close();

    await GStorage.init();

    expect(GStorage.setting.containsKey(SettingBoxKey.blockServer), isFalse);
    expect(Pref.blockServer, 'https://bsb.PRTS.CC');
    await GStorage.setting.put(
      SettingBoxKey.blockServer,
      'https://example.org',
    );
    expect(Pref.blockServer, 'https://example.org');
  });
}
