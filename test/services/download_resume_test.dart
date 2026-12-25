import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/services/download/download_manager.dart';
import 'package:PiliPlus/services/download/download_progress.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

class _Track extends DownloadTrack {
  final firstChunk = Completer<void>();
  @override
  void add(int bytes) {
    super.add(bytes);
    if (!firstChunk.isCompleted) firstChunk.complete();
  }
}

class _Adapter implements HttpClientAdapter {
  Stream<Uint8List>? chunks;
  late List sample;
  String? range;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    range = options.headers['range'];
    if (chunks case final stream?) {
      return ResponseBody(
        stream,
        200,
        headers: {
          'content-length': ['4'],
        },
      );
    }
    final body = sample[4] as String;
    return ResponseBody.fromString(
      body,
      sample[2],
      headers: {
        'content-length': ['${body.length}'],
        if (sample[3] != null) 'content-range': [sample[3]],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  final samples = jsonDecode(
    File('test/fixtures/download-resume.json').readAsStringSync(),
  ) as List;
  final ref = jsonDecode(
    File('test/ref/fate/download-resume').readAsStringSync(),
  );
  final adapter = _Adapter();
  late Directory directory;
  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('download-resume-');
    Hive.init(directory.path);
    GStorage.setting = await Hive.openBox('setting');
    await GStorage.setting.put(SettingBoxKey.enableHttp2, false);
    Request.dio = Dio()..httpClientAdapter = adapter;
  });
  tearDownAll(() async {
    Request.dio.close();
    await Hive.close();
    await directory.delete(recursive: true);
  });
  test('下载中暂停后保留已写片段，继续下载不重复拼接', () async {
    final file = File('${directory.path}/partial.m4s');
    final track = _Track();
    final chunks = StreamController<Uint8List>();
    adapter.chunks = chunks.stream;
    final sample = samples.first;
    final task = DownloadManager(
      url: 'https://example.invalid/partial',
      path: file.path,
      track: track,
      onDone: ([_]) => fail('暂停时不能回调完成'),
    );
    chunks.add(utf8.encode(sample[1]));
    await track.firstChunk.future;
    final paused = task.cancel(isDelete: false);
    await chunks.close();
    await paused;
    expect(task.status.name, 'pause');
    expect(await file.readAsString(), sample[1]);
    adapter
      ..chunks = null
      ..sample = sample;
    final resumed = DownloadManager(
      url: 'https://example.invalid/partial',
      path: file.path,
      track: DownloadTrack(),
      onDone: ([_]) {},
    );
    await resumed.task;
    expect([resumed.status.name, await file.readAsString()], ref.first);
  });
  for (final (i, sample) in samples.indexed) {
    test(sample[0], () async {
      final file = File('${directory.path}/$i.m4s');
      await file.writeAsString(sample[1]);
      adapter.sample = sample;
      final task = DownloadManager(
        url: 'https://example.invalid/$i',
        path: file.path,
        track: DownloadTrack(),
        onDone: ([_]) {},
      );
      await task.task;
      expect(adapter.range, 'bytes=${sample[1].length}-');
      expect([
        task.status.name,
        file.existsSync() ? await file.readAsString() : null,
      ], ref[i]);
    });
  }
}
