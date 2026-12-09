import 'dart:async';

import 'package:PiliPlus/common/widgets/route_aware_mixin.dart';
import 'package:PiliPlus/plugin/pl_player/models/audio_output_type.dart';
import 'package:PiliPlus/plugin/pl_player/models/bluetooth_latency.dart';
import 'package:PiliPlus/plugin/pl_player/utils/bluetooth_latency_service.dart';
import 'package:get/get_navigation/src/routes/default_route.dart'
    show GetPageRoute;
import 'package:material_ui/material_ui.dart';

class _BluetoothLatencyOverlayHandle {
  OverlayEntry? _entry;
  bool _closed = false;

  void attach(OverlayEntry entry) {
    _entry = entry;
  }

  void close() {
    if (_closed) return;
    _closed = true;
    _entry?.remove();
    _entry = null;
    if (identical(_activeHandle, this)) {
      _activeHandle = null;
    }
  }
}

_BluetoothLatencyOverlayHandle? _activeHandle;

void showBluetoothLatencyOverlay(
  BuildContext context, {
  AudioOutput? output,
}) {
  if (!BluetoothLatencyService.instance.isCompensationActive) {
    return;
  }
  final overlay = Overlay.of(context, rootOverlay: true);
  final ownerRoute = ModalRoute.of(context);
  _activeHandle?.close();
  final handle = _BluetoothLatencyOverlayHandle();
  final entry = OverlayEntry(
    builder: (_) => _BluetoothLatencyOverlay(
      handle: handle,
      ownerRoute: ownerRoute,
      output: output,
    ),
  );
  handle.attach(entry);
  _activeHandle = handle;
  overlay.insert(entry);
}

void hideBluetoothLatencyOverlay() {
  _activeHandle?.close();
}

class _BluetoothLatencyOverlay extends StatefulWidget {
  const _BluetoothLatencyOverlay({
    required this.handle,
    required this.ownerRoute,
    this.output,
  });

  final _BluetoothLatencyOverlayHandle handle;
  final ModalRoute<dynamic>? ownerRoute;
  final AudioOutput? output;

  @override
  State<_BluetoothLatencyOverlay> createState() =>
      _BluetoothLatencyOverlayState();
}

class _BluetoothLatencyOverlayState extends State<_BluetoothLatencyOverlay>
    with RouteAware {
  static const _trimStepMs = 5;

  final _service = BluetoothLatencyService.instance;
  late final AudioOutput _output;
  late int _trimMs;
  int? _persistedTrimMs;

  @override
  void initState() {
    super.initState();
    _output = widget.output ?? _service.audioOutput;
    _trimMs = _service
        .trimMsFor(_output)
        .clamp(
          BluetoothLatencyPolicy.minTrimMs,
          BluetoothLatencyPolicy.maxTrimMs,
        );
    if (widget.ownerRoute case final GetPageRoute route) {
      routeObserver.subscribe(this, route);
    }
  }

  void _setTrim(double value) {
    final trim = value.round();
    setState(() => _trimMs = trim);
    _service.previewTrimMs(trim, output: _output);
  }

  void _persistTrim(double value) {
    final trim = value.round();
    _persistedTrimMs = trim;
    unawaited(_service.setTrimMs(trim, output: _output));
  }

  @override
  void didPushNext() => widget.handle.close();

  @override
  void didPop() => widget.handle.close();

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    if (_persistedTrimMs != _trimMs) {
      unawaited(_service.setTrimMs(_trimMs, output: _output));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trimLabel = BluetoothLatencyPolicy.formatSignedMs(_trimMs);
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.12),
            ),
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: IconButton(
              onPressed: widget.handle.close,
              tooltip: '完成',
              style: IconButton.styleFrom(
                backgroundColor: Colors.black.withValues(alpha: 0.32),
                foregroundColor: Colors.white,
                side: BorderSide(
                  color: Colors.white.withValues(alpha: 0.24),
                ),
                minimumSize: const Size(48, 48),
              ),
              icon: const Icon(Icons.close_rounded, size: 28),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text(
                            '蓝牙延迟补偿',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.72),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${_output.label} · $trimLabel',
                              textAlign: TextAlign.end,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.72),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 5,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 10,
                          ),
                          overlayShape: const RoundSliderOverlayShape(
                            overlayRadius: 20,
                          ),
                          activeTrackColor: Colors.white,
                          inactiveTrackColor: Colors.white.withValues(
                            alpha: 0.35,
                          ),
                          thumbColor: Colors.white,
                          overlayColor: Colors.white.withValues(alpha: 0.15),
                        ),
                        child: Slider(
                          value: _trimMs.toDouble(),
                          min: BluetoothLatencyPolicy.minTrimMs.toDouble(),
                          max: BluetoothLatencyPolicy.maxTrimMs.toDouble(),
                          divisions:
                              (BluetoothLatencyPolicy.maxTrimMs -
                                  BluetoothLatencyPolicy.minTrimMs) ~/
                              _trimStepMs,
                          label: trimLabel,
                          onChanged: _setTrim,
                          onChangeEnd: _persistTrim,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '声音先到',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.72),
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            trimLabel,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                          Text(
                            '声音后到',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.72),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
