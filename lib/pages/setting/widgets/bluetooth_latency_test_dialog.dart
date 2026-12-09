import 'package:PiliPlus/plugin/pl_player/models/bluetooth_latency.dart';
import 'package:PiliPlus/plugin/pl_player/utils/bluetooth_latency_service.dart';
import 'package:material_ui/material_ui.dart';

class BluetoothLatencyTestDialog extends StatefulWidget {
  const BluetoothLatencyTestDialog({
    super.key,
    required this.initialTrimMs,
  });

  final int initialTrimMs;

  @override
  State<BluetoothLatencyTestDialog> createState() =>
      _BluetoothLatencyTestDialogState();
}

class _BluetoothLatencyTestDialogState
    extends State<BluetoothLatencyTestDialog> {
  static const _trimStepMs = 5;

  final _service = BluetoothLatencyService.instance;
  late int _trimMs;

  int get _signedDelayMs => _service.computeDelayMs(trimMs: _trimMs);
  int get _previewDelayMs => -_signedDelayMs;

  @override
  void initState() {
    super.initState();
    _trimMs = widget.initialTrimMs.clamp(
      BluetoothLatencyPolicy.minTrimMs,
      BluetoothLatencyPolicy.maxTrimMs,
    );
  }

  void _setTrim(int ms) {
    setState(() {
      _trimMs = ms.clamp(
        BluetoothLatencyPolicy.minTrimMs,
        BluetoothLatencyPolicy.maxTrimMs,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final trimLabel = BluetoothLatencyPolicy.formatSignedMs(_trimMs);
    return AlertDialog(
      title: const Text('额外补偿'),
      scrollable: true,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      contentPadding: const EdgeInsets.fromLTRB(24, 18, 24, 4),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_service.audioOutput.label} · '
              '预计画面延后 ${BluetoothLatencyPolicy.formatSignedMs(_previewDelayMs)}',
              style: theme.textTheme.bodySmall,
            ),
            Slider(
              value: _trimMs.toDouble(),
              min: BluetoothLatencyPolicy.minTrimMs.toDouble(),
              max: BluetoothLatencyPolicy.maxTrimMs.toDouble(),
              divisions:
                  (BluetoothLatencyPolicy.maxTrimMs -
                      BluetoothLatencyPolicy.minTrimMs) ~/
                  _trimStepMs,
              label: trimLabel,
              onChanged: (value) => _setTrim(value.round()),
            ),
            DefaultTextStyle(
              style: theme.textTheme.labelSmall!.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('声音先到'),
                  Text(
                    trimLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const Text('声音后到'),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _trimMs),
          child: const Text('保存'),
        ),
      ],
    );
  }
}
