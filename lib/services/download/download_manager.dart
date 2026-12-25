import 'dart:async';
import 'dart:io';

import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/services/download/download_progress.dart';
import 'package:PiliPlus/utils/extension/string_ext.dart';
import 'package:dio/dio.dart';

class DownloadManager {
  final String url;
  final String path;
  final DownloadTrack track;
  final void Function([Object? error]) onDone;

  DownloadStatus _status = DownloadStatus.downloading;

  DownloadStatus get status => _status;
  final _cancelToken = CancelToken();
  late Future<void> task;

  DownloadManager({
    required this.url,
    required this.path,
    required this.track,
    required this.onDone,
  }) {
    task = _start();
  }

  Future<void> _start() async {
    try {
      await _receive();
    } catch (error) {
      if (!_cancelToken.isCancelled) {
        _status = DownloadStatus.failDownload;
        onDone(error);
      }
      return;
    }
    if (!_cancelToken.isCancelled) {
      _status = DownloadStatus.completed;
      onDone();
    }
  }

  Future<void> _receive() async {
    final file = File(path);
    final offset = file.existsSync() ? await file.length() : 0;
    final response = await Request.http11Dio.get<ResponseBody>(
      url.http2https,
      options: Options(
        headers: {'range': 'bytes=$offset-'},
        responseType: ResponseType.stream,
        validateStatus: (status) =>
            status == 200 || status == 206 || status == 416,
      ),
      cancelToken: _cancelToken,
    );
    final data = response.data!;
    final range = response.headers.value('content-range');
    // 分轨暂停时可能只有一条轨道已经完整，416 的错误正文不能写进媒体文件。
    if (response.statusCode == 416) {
      await data.stream.listen(null).cancel();
      if (offset > 0 && range == 'bytes */$offset') {
        track.start(offset, offset);
        return;
      }
      throw const FormatException('续传范围与本地文件不符');
    }

    // 服务器忽略 Range 时返回整份文件，必须从头写入。
    final partial = response.statusCode == 206;
    final start = partial ? offset : 0;
    var length = data.contentLength;
    if (partial) {
      final match = RegExp(r'^bytes (\d+)-(\d+)/(\d+)$')
          .firstMatch(range ?? '');
      if (match == null ||
          int.parse(match[1]!) != start ||
          int.parse(match[2]!) + 1 != int.parse(match[3]!) ||
          int.parse(match[3]!) <= start) {
        await data.stream.listen(null).cancel();
        throw const FormatException('续传响应缺少正确的文件范围');
      }
      length = int.parse(match[3]!);
    }
    track.start(start, length > 0 ? length : 0);
    if (_cancelToken.isCancelled) return;
    final sink = file.openWrite(
      mode: start == 0 ? FileMode.writeOnly : FileMode.writeOnlyAppend,
    );
    try {
      await for (final chunk in data.stream) {
        if (_cancelToken.isCancelled) return;
        sink.add(chunk);
        track.add(chunk.length);
      }
    } finally {
      await sink.close();
    }
    if (track.received == 0 || (length > 0 && track.received != length)) {
      throw const FormatException('下载长度不完整');
    }
    track.total = track.received;
  }

  Future<void> cancel({required bool isDelete}) {
    if (!isDelete && _status == DownloadStatus.downloading) {
      _status = DownloadStatus.pause;
    }
    if (!_cancelToken.isCancelled) {
      _cancelToken.cancel();
    }
    return task;
  }
}
