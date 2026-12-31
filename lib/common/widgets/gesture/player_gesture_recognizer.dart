import 'dart:ui' show Offset, Size;

import 'package:flutter/gestures.dart'
    show ScaleGestureRecognizer, RecognizerCallback, GestureRecognizer;

mixin PlayerGestureMixin on GestureRecognizer {
  bool isPosAllowed = true;

  @override
  T? invokeCallback<T>(
    String name,
    RecognizerCallback<T> callback, {
    String Function()? debugReport,
  }) {
    if (!isPosAllowed) return null;
    return super.invokeCallback(name, callback, debugReport: debugReport);
  }
}

class PlayerScaleGestureRecognizer extends ScaleGestureRecognizer
    with PlayerGestureMixin {
  static bool allowsStart(
    Offset position,
    Size size, {
    required bool fullScreen,
  }) {
    final margin = fullScreen ? 25.0 : 14.0;
    if (position.dx < margin || position.dx > size.width - margin) return false;
    return !fullScreen ||
        (position.dy >= margin && position.dy <= size.height - margin);
  }

  PlayerScaleGestureRecognizer({
    super.debugOwner,
    super.supportedDevices,
    super.allowedButtonsFilter,
    super.dragStartBehavior,
    super.trackpadScrollCausesScale,
    super.trackpadScrollToScaleFactor,
  });
}
