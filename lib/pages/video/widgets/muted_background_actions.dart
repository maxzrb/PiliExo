import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_volume_controller/flutter_volume_controller.dart';
import 'package:material_ui/material_ui.dart';

/// 系统媒体音量为零时，由用户决定是否出声或使用亮屏小窗。
class MutedBackgroundActions extends StatefulWidget {
  const MutedBackgroundActions({super.key, this.onPictureInPicture});

  final VoidCallback? onPictureInPicture;

  @override
  State<MutedBackgroundActions> createState() => _MutedBackgroundActionsState();
}

class _MutedBackgroundActionsState extends State<MutedBackgroundActions> {
  bool _pending = false;

  Future<void> _raiseVolume() async {
    if (_pending) return;
    _pending = true;
    try {
      // 面板打开后，音量键或音频输出切换可能已改变实际音量。
      final volume = await FlutterVolumeController.getVolume();
      if (!mounted ||
          volume != 0 ||
          ModalRoute.of(context)?.isCurrent != true ||
          WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
        return;
      }
      await FlutterVolumeController.raiseVolume(null);
    } on PlatformException {
      if (mounted) SmartDialog.showToast('请用手机音量键调高媒体音量');
    } finally {
      _pending = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pip = widget.onPictureInPicture;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '系统媒体音量为零，部分手机会暂停后台播放。',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Wrap(
            spacing: 8,
            children: [
              if (pip != null)
                TextButton(onPressed: pip, child: const Text('亮屏用画中画')),
              TextButton(
                onPressed: _raiseVolume,
                child: const Text('媒体音量加一格'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
