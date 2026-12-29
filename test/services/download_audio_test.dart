import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/http/download.dart';
import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models/common/video/cdn_type.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models_new/download/bili_download_media_file_info.dart';
import 'package:PiliPlus/models_new/pgc/pgc_info_model/episode.dart' as pgc;
import 'package:PiliPlus/models_new/pgc/pgc_info_model/result.dart';
import 'package:PiliPlus/models_new/video/video_detail/data.dart';
import 'package:PiliPlus/models_new/video/video_detail/page.dart';
import 'package:PiliPlus/services/download/download_service.dart';
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/video_utils.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:path/path.dart' as path;

import '../fixtures/upstream_features/samples.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final sample = samples['audio'];
  final ref = expected['audio'];
  final mediaRequests = <String>[];
  final body = utf8.encode(sample['bytes']);
  late Directory dir;
  late Map<String, dynamic> response;
  final unavailable = <int>{};
  setUpAll(() async {
    dir = await Directory.systemTemp.createTemp('audio-cache-');
    Hive.init(dir.path);
    GStorage.setting = await Hive.openBox('setting');
    GStorage.localCache = await Hive.openBox('localCache');
    await GStorage.setting.put(SettingBoxKey.enableHttp2, false);
    await GStorage.localCache.putAll({
      LocalCacheKey.timeStamp: DateTime.now().millisecondsSinceEpoch,
      LocalCacheKey.mixinKey: 'local-fixture',
    });
    VideoUtils.cdnService = CDNService.baseUrl;
    VideoUtils.disableAudioCDN = true;
    VideoUtils.customCdnHost = null;
    Request();
    Request.dio.interceptors
      ..clear()
      ..add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            if (options.uri.host == 'example.org') {
              final range = options.headers['range'] as String;
              mediaRequests.add('${options.uri.path} $range');
              final start = int.parse(range.substring(6, range.length - 1));
              final headers = Headers.fromMap({
                'content-length': ['${body.length - start}'],
                'content-range': [
                  'bytes $start-${body.length - 1}/${body.length}',
                ],
              });
              handler.resolve(
                Response<ResponseBody>(
                  requestOptions: options,
                  statusCode: 206,
                  headers: headers,
                  data: ResponseBody.fromBytes(
                    body.sublist(start),
                    206,
                    headers: headers.map,
                  ),
                ),
              );
            } else {
              handler.resolve(
                Response(
                  requestOptions: options,
                  statusCode: 200,
                  data: {
                    'code': 0,
                    'data': unavailable.contains(options.queryParameters['cid'])
                        ? {
                            'dash': {'audio': []},
                          }
                        : response,
                  },
                ),
              );
            }
          },
        ),
      );
  });
  tearDownAll(() async {
    Request.dio.close(force: true);
    await Hive.close();
    await dir.delete(recursive: true);
  });
  setUp(() async {
    downloadPath = (await dir.createTemp('tasks-')).path;
    mediaRequests.clear();
    unavailable.clear();
    response = {
      'dash': sample['dash'],
      'accept_quality': [80],
      'support_formats': [
        {'quality': 80, 'format': 'hdflv2', 'new_description': '1080P'},
      ],
    };
  });
  Future<BiliDownloadEntryInfo> create({bool audioOnly = true}) async {
    final entry = BiliDownloadEntryInfo(
      mediaType: 2,
      audioOnly: audioOnly,
      isCompleted: false,
      totalBytes: 0,
      downloadedBytes: 0,
      title: '样例',
      cover: '',
      preferedVideoQuality: 80,
      preferedAudioQuality: sample['preferred'],
      guessedTotalBytes: 0,
      totalTimeMilli: 8000,
      danmakuCount: 0,
      avid: 1,
      bvid: 'BV12gYjzxEix',
      pageData: PageInfo(cid: sample['cid'], page: 1, hasAlias: false, tid: 1),
    );
    final folder = await Directory(path.join(downloadPath, '1', 'c_73'))
        .create(recursive: true);
    await File(path.join(folder.path, PathUtils.coverName)).writeAsBytes([0]);
    return entry
      ..entryDirPath = folder.path
      ..pageDirPath = folder.parent.path;
  }

  for (final resume in [false, true]) {
    test('独立音轨缓存、读回及删除，续传=$resume', () async {
      final entry = await create();
      final target = File(path.join(entry.entryDirPath, ref['path']));
      if (resume) {
        entry
          ..audioQuality = ref['format']
          ..audioFileName = '192.m4s'
          ..typeTag = 'audio-30280';
        await target.create(recursive: true);
        await target.writeAsBytes(body.sublist(0, sample['cut']));
      }
      final service = DownloadService();
      service.waitDownloadQueue.add(entry);
      final ready = Completer<void>();
      service.flagNotifier.add(ready.complete);
      await service.queueDownload(entry);
      expect(
        entry.status,
        anyOf(DownloadStatus.audioDownloading, DownloadStatus.completed),
      );
      await ready.future.timeout(const Duration(seconds: 5));
      expect(mediaRequests, [
        '${ref['track']} ${resume ? ref['range'] : 'bytes=0-'}',
      ]);
      expect(entry.downloadedBytes, ref['total']);
      expect(entry.totalBytes, ref['total']);
      expect(await target.readAsString(), ref['body']);
      expect(
        File(path.join(target.parent.path, PathUtils.videoNameType2))
            .existsSync(),
        isFalse,
      );
      expect(
        File(path.join(entry.entryDirPath, PathUtils.danmakuName)).existsSync(),
        isFalse,
      );
      final index = Type2.fromJson(
        jsonDecode(
          await File(path.join(target.parent.path, 'index.json'))
              .readAsString(),
        ),
      );
      expect(index.video, isEmpty);
      expect(index.audio!.single.id, ref['format']);
      final reload = DownloadService()..initDownloadList();
      await reload.waitForInitialization;
      final stored = reload.downloadList.single;
      expect(stored.audioOnly, isTrue);
      expect(stored.audioQuality, ref['format']);
      expect(stored.audioFileName, '192.m4s');
      expect(stored.isCompleted, isTrue);
      expect(stored.totalBytes, ref['total']);
      expect(
        await reload.downloadDanmaku(entry: stored, isUpdate: true),
        isTrue,
      );
      expect(await reload.updatePlayInfo(stored), isTrue);
      expect(
        File(path.join(stored.entryDirPath, PathUtils.danmakuName))
            .existsSync(),
        isFalse,
      );
      await reload.deleteDownload(entry: stored, removeList: true);
      expect(reload.downloadList, isEmpty);
      expect(target.existsSync(), isFalse);
    });
  }

  test('旧缓存缺少音频标志仍按双轨下载', () async {
    final entry = await create(audioOnly: false);
    final json = entry.toJson();
    expect(json.containsKey('audio_only'), isFalse);
    final old = BiliDownloadEntryInfo.fromJson(json, entry.entryDirPath);
    expect(old.audioOnly, isFalse);
    final data = await DownloadHttp.getVideoUrl(entry: old) as Type2;
    expect(data.video.single.id, 80);
    expect(data.audio!.single.id, ref['format']);
    expect(old.typeTag, '80');
  });

  test('没有独立音轨时不下载视频，也不混接不同音质', () async {
    for (final data in [
      {
        'durl': [
          {'url': 'https://example.org/muxed.mp4'},
        ],
      },
      {
        'dash': {'video': sample['dash']['video']},
      },
      {
        'dash': {
          'audio': [sample['dash']['audio'][0]],
        },
      },
    ]) {
      response = data;
      final entry = await create()
        ..audioQuality = ref['format'];
      final service = DownloadService();
      service.waitDownloadQueue.add(entry);
      await service.queueDownload(entry);
      expect(entry.status.message, ref['error']);
      expect(entry.isCompleted, isFalse);
    }
    expect(mediaRequests, isEmpty);
  });

  test('同档音质对应的音频资源改变时不向旧分片追加', () async {
    final entry = await create()
      ..audioQuality = 30280
      ..audioFileName = 'other-192.m4s';
    final service = DownloadService();
    service.waitDownloadQueue.add(entry);
    await service.queueDownload(entry);
    expect(entry.status, DownloadStatus.noAudioFile);
    expect(mediaRequests, isEmpty);
  });

  test('独立音轨不可用时后续任务仍可完成，且不会恢复暂停项', () async {
    final service = DownloadService();
    final next = await create();
    Future<BiliDownloadEntryInfo> other(int id) async {
      final json = next.toJson();
      json['page_data']['cid'] = id;
      final folder = await Directory(path.join(downloadPath, '1', 'c_$id'))
          .create(recursive: true);
      return BiliDownloadEntryInfo.fromJson(json, folder.path)
        ..entryDirPath = folder.path
        ..pageDirPath = folder.parent.path;
    }

    final missing = await other(71);
    final paused = await other(72)
      ..status = DownloadStatus.pause;
    unavailable.add(missing.cid);
    final ready = Completer<void>();
    service.flagNotifier.add(ready.complete);
    service.waitDownloadQueue.addAll([missing, paused, next]);
    await service.queueDownload(missing);
    await ready.future.timeout(const Duration(seconds: 5));
    expect(service.downloadList.single.cid, next.cid);
    expect(missing.status, DownloadStatus.noAudioFile);
    expect(paused.status, DownloadStatus.pause);
    expect(mediaRequests, hasLength(1));
  });

  test('番剧只缓存音轨，保留剧集身份和音质', () async {
    final service = DownloadService();
    final folder = await Directory(path.join(downloadPath, 's_8', '9'))
        .create(recursive: true);
    await File(path.join(folder.path, PathUtils.coverName)).writeAsBytes([0]);
    final ready = Completer<void>();
    service.flagNotifier.add(ready.complete);
    service.downloadBangumi(
      index: 1,
      pgcItem: PgcInfoModel(title: '番剧', seasonId: 8),
      episode: pgc.EpisodeItem(
        id: 9,
        cid: 73,
        aid: 1,
        bvid: 'BV12gYjzxEix',
        duration: 8000,
        title: '第一集',
        cover: '',
      ),
      quality: VideoQuality.fromCode(80),
      audioQuality: AudioQuality.k64,
      audioOnly: true,
    );
    await ready.future.timeout(const Duration(seconds: 5));
    final stored = service.downloadList.single;
    expect(stored.ep?.episodeId, 9);
    expect(stored.audioQuality, 30216);
    expect(mediaRequests, ['/64.m4s bytes=0-']);
    expect(stored.entryDirPath, folder.path);
  });

  test('同一分P在写入索引期间重复点击只创建一个任务', () async {
    final service = DownloadService();
    final entry = await create();
    final ready = Completer<void>();
    service.flagNotifier.add(ready.complete);
    for (var i = 0; i < 2; i++) {
      service.downloadVideo(
        page: Part(cid: entry.cid, page: 1, duration: 8, part: '样例'),
        videoDetail: VideoDetailData(
          aid: 1,
          bvid: entry.bvid,
          pic: '',
          title: '样例',
        ),
        videoQuality: VideoQuality.fromCode(80),
        audioQuality: AudioQuality.k192,
        audioOnly: true,
      );
    }
    await ready.future.timeout(const Duration(seconds: 5));
    expect(service.downloadList.single.audioOnly, isTrue);
    expect(mediaRequests, hasLength(1));
  });
}
