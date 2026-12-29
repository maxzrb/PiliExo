import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/services/download/download_service.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class DownloadTaskBar extends StatelessWidget {
  const DownloadTaskBar({super.key, required this.service});

  final DownloadService service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // 只有任务栏订阅秒级进度，列表封面和选集不随传输刷新。
    return Obx(() {
      final entry =
          service.curDownload.value ?? service.waitDownloadQueue.firstOrNull;
      if (entry == null || entry.isCompleted) return const SizedBox.shrink();
      final status = entry.status;
      final (action, icon) = switch (status) {
        DownloadStatus.pause => ('继续下载', Icons.play_arrow_rounded),
        DownloadStatus.wait => ('开始下载', Icons.download_rounded),
        DownloadStatus.failDanmaku ||
        DownloadStatus.noAudioFile ||
        DownloadStatus.failPlayUrl ||
        DownloadStatus.failDownload ||
        DownloadStatus.failDownloadAudio => ('重试下载', Icons.refresh_rounded),
        _ => ('暂停下载', Icons.pause_rounded),
      };
      final speed = status.isDownloading ? service.downloadSpeed : null;
      final received = entry.downloadedBytes;
      final total = entry.totalBytes;
      final fraction = total > 0 ? (received / total).clamp(0.0, 1.0) : null;
      final size = total > 0
          ? '${received.formatSize} / ${total.formatSize}'
          : received.formatSize;
      return RepaintBoundary(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 8, 8),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      '${status.message} · ${entry.showTitle}',
                      style: theme.textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    LinearProgressIndicator(
                      value: fraction ?? 0,
                      minHeight: 3,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    DefaultTextStyle(
                      style: theme.textTheme.bodySmall!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      child: Row(
                        spacing: 6,
                        children: [
                          if (fraction != null)
                            Text('${(fraction * 100).floor()}%'),
                          Expanded(child: Text(size)),
                          if (speed != null)
                            Text(
                              speed,
                              style: TextStyle(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: () => service.toggleDownload(entry),
                icon: Icon(icon, size: 18),
                label: Text(action),
              ),
            ],
          ),
        ),
      );
    });
  }
}
