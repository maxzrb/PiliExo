import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';

/// 双指双击在两次抬手后确认，移动超过阈值时交给缩放或拖动。
class TwoFingerDoubleTapGestureRecognizer extends GestureRecognizer {
  TwoFingerDoubleTapGestureRecognizer({
    super.debugOwner,
    super.supportedDevices = const <PointerDeviceKind>{PointerDeviceKind.touch},
    this.onTwoFingerDoubleTap,
    this.maxTapDuration = const Duration(milliseconds: 300),
    this.doubleTapTimeout = const Duration(milliseconds: 400),
    this.touchSlop = kTouchSlop,
  });

  VoidCallback? onTwoFingerDoubleTap;

  final Duration maxTapDuration;

  final Duration doubleTapTimeout;

  final double touchSlop;

  final Map<int, Offset> _initialPositions = <int, Offset>{};
  final Set<int> _downPointers = <int>{};
  final Set<int> _trackedPointers = <int>{};
  final Map<int, GestureArenaEntry> _entries = <int, GestureArenaEntry>{};
  final Set<int> _heldPointers = <int>{};

  int _maxConcurrentPointers = 0;
  int _totalPointerCount = 0;
  Duration? _tapStartTimestamp;
  bool _currentTapInvalid = false;

  bool _firstTapCompleted = false;
  Timer? _doubleTapTimer;

  @override
  void addAllowedPointer(PointerDownEvent event) {
    final pointer = event.pointer;
    if (_trackedPointers.contains(pointer)) return;

    if (_currentTapInvalid) {
      _downPointers.add(pointer);
      _trackedPointers.add(pointer);
      GestureBinding.instance.pointerRouter.addRoute(pointer, _handleEvent);
      return;
    }

    if (_downPointers.isEmpty) {
      _tapStartTimestamp = event.timeStamp;
      _maxConcurrentPointers = 0;
      _totalPointerCount = 0;
      if (_firstTapCompleted) {
        _doubleTapTimer?.cancel();
        _doubleTapTimer = null;
      }
    }

    _downPointers.add(pointer);
    _trackedPointers.add(pointer);
    _initialPositions[pointer] = event.position;
    _totalPointerCount++;
    if (_downPointers.length > _maxConcurrentPointers) {
      _maxConcurrentPointers = _downPointers.length;
    }

    GestureBinding.instance.pointerRouter.addRoute(pointer, _handleEvent);
    _entries[pointer] = GestureBinding.instance.gestureArena.add(pointer, this);

    if (_maxConcurrentPointers > 2 || _totalPointerCount > 2) {
      _invalidateCurrentTap(resetDoubleTap: true);
    }
  }

  void _handleEvent(PointerEvent event) {
    final pointer = event.pointer;
    if (!_trackedPointers.contains(pointer)) return;

    if (event is PointerMoveEvent) {
      if (_currentTapInvalid) return;
      final initial = _initialPositions[pointer];
      if (initial != null &&
          (event.position - initial).distanceSquared > touchSlop * touchSlop) {
        _invalidateCurrentTap(resetDoubleTap: true);
      }
    } else if (event is PointerUpEvent) {
      _downPointers.remove(pointer);
      _stopTrackingPointer(pointer);

      if (_currentTapInvalid) {
        if (_downPointers.isEmpty) {
          _resetCurrentTapState();
        }
        return;
      }

      if (_downPointers.isNotEmpty) {
        if (_entries.containsKey(pointer) && _heldPointers.add(pointer)) {
          // 等待另一指抬起，避免先抬起的指针被手势竞争提前判定。
          GestureBinding.instance.gestureArena.hold(pointer);
        }
        return;
      }

      final start = _tapStartTimestamp;
      final elapsed = start != null ? event.timeStamp - start : Duration.zero;
      final isValidTwoFingerTap =
          _maxConcurrentPointers == 2 &&
          _totalPointerCount == 2 &&
          elapsed <= maxTapDuration;

      if (isValidTwoFingerTap) {
        _resolveAll(GestureDisposition.accepted);
        _releaseHeldPointers();
        _onValidTwoFingerTap();
      } else {
        _resolveAll(GestureDisposition.rejected);
        _releaseHeldPointers();
        _resetDoubleTapState();
      }
      _resetCurrentTapState();
    } else if (event is PointerCancelEvent) {
      _downPointers.remove(pointer);
      _stopTrackingPointer(pointer);
      _invalidateCurrentTap(resetDoubleTap: true);
    }
  }

  void _onValidTwoFingerTap() {
    if (_firstTapCompleted) {
      _resetDoubleTapState();
      if (onTwoFingerDoubleTap != null) {
        invokeCallback<void>('onTwoFingerDoubleTap', onTwoFingerDoubleTap!);
      }
    } else {
      _firstTapCompleted = true;
      _doubleTapTimer?.cancel();
      _doubleTapTimer = Timer(doubleTapTimeout, _resetDoubleTapState);
    }
  }

  void _invalidateCurrentTap({required bool resetDoubleTap}) {
    _currentTapInvalid = true;
    _resolveAll(GestureDisposition.rejected);
    _releaseHeldPointers();
    if (resetDoubleTap) {
      _resetDoubleTapState();
    }
    if (_downPointers.isEmpty) {
      _resetCurrentTapState();
    }
  }

  void _resolveAll(GestureDisposition disposition) {
    if (_entries.isEmpty) return;
    final entries = List<GestureArenaEntry>.from(_entries.values);
    _entries.clear();
    for (final entry in entries) {
      entry.resolve(disposition);
    }
  }

  void _releaseHeldPointers() {
    if (_heldPointers.isEmpty) return;
    final held = List<int>.from(_heldPointers);
    _heldPointers.clear();
    for (final pointer in held) {
      GestureBinding.instance.gestureArena.release(pointer);
    }
  }

  void _stopTrackingPointer(int pointer) {
    if (_trackedPointers.remove(pointer)) {
      GestureBinding.instance.pointerRouter.removeRoute(pointer, _handleEvent);
    }
    _initialPositions.remove(pointer);
  }

  void _stopTrackingAll() {
    for (final pointer in List<int>.from(_trackedPointers)) {
      GestureBinding.instance.pointerRouter.removeRoute(pointer, _handleEvent);
    }
    _trackedPointers.clear();
    _initialPositions.clear();
  }

  void _resetCurrentTapState() {
    _downPointers.clear();
    _stopTrackingAll();
    _entries.clear();
    _releaseHeldPointers();
    _maxConcurrentPointers = 0;
    _totalPointerCount = 0;
    _tapStartTimestamp = null;
    _currentTapInvalid = false;
  }

  void _resetDoubleTapState() {
    _firstTapCompleted = false;
    _doubleTapTimer?.cancel();
    _doubleTapTimer = null;
  }

  @override
  void acceptGesture(int pointer) {
    _entries.remove(pointer);
    _heldPointers.remove(pointer);
  }

  @override
  void rejectGesture(int pointer) {
    final wasInArena = _entries.remove(pointer) != null;
    if (!wasInArena) return;

    _heldPointers.remove(pointer);
    _invalidateCurrentTap(resetDoubleTap: true);
  }

  @override
  void dispose() {
    _resetDoubleTapState();
    _resolveAll(GestureDisposition.rejected);
    _releaseHeldPointers();
    _resetCurrentTapState();
    super.dispose();
  }

  @override
  String get debugDescription => 'two finger double tap';
}
