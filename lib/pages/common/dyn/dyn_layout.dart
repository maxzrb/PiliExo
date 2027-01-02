/*
 * This file is part of PiliPlus
 *
 * PiliPlus is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * PiliPlus is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with PiliPlus.  If not, see <https://www.gnu.org/licenses/>.
 */

// ignore_for_file: library_private_types_in_public_api

import 'dart:math' as math;

import 'package:PiliPlus/common/widgets/slotted_helper.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:flutter/gestures.dart'
    show DoubleTapGestureRecognizer, HorizontalDragGestureRecognizer;
import 'package:flutter/rendering.dart'
    show BoxHitTestEntry, BoxHitTestResult, RenderProxyBox;
import 'package:flutter/widgets.dart';

enum _DynLayoutType { left, right }

class DynLayout
    extends SlottedMultiChildRenderObjectWidget<_DynLayoutType, RenderBox> {
  const DynLayout({
    super.key,
    required this.left,
    this.right,
    this.ratio,
    this.dividerColor,
    this.onRatioChanged,
  }) : assert(
         right == null ||
             (ratio != null && dividerColor != null && onRatioChanged != null),
       );

  final Widget left;
  final Widget? right;
  final double? ratio;
  final Color? dividerColor;
  final ValueChanged<double>? onRatioChanged;

  @override
  Iterable<_DynLayoutType> get slots => _DynLayoutType.values;

  @override
  Widget? childForSlot(slot) => switch (slot) {
    .left => left,
    .right => right,
  };

  @override
  _RenderDynLayout createRenderObject(BuildContext context) {
    final layout = _RenderDynLayout();
    updateRenderObject(context, layout);
    return layout;
  }

  @override
  void updateRenderObject(BuildContext context, _RenderDynLayout renderObject) {
    renderObject
      ..ratio = ratio
      ..dividerColor = dividerColor
      ..onRatioChanged = onRatioChanged;
  }
}

class _RenderDynLayout extends RenderBox
    with SlottedContainerRenderObjectMixin<_DynLayoutType, RenderBox> {
  RenderBox get left => childForSlot(.left)!;
  RenderBox? get right => childForSlot(.right);

  static const _gap = 12.0;
  double _contentWidth = 0;
  double _dividerX = 0;
  Color? _dividerColor;
  set dividerColor(Color? color) {
    if (color == _dividerColor) return;
    _dividerColor = color;
    markNeedsPaint();
  }

  ValueChanged<double>? onRatioChanged;
  HorizontalDragGestureRecognizer? _drag;
  DoubleTapGestureRecognizer? _doubleTap;
  double? _draft;

  @override
  bool hitTestSelf(Offset position) =>
      right != null &&
      _contentWidth > 0 &&
      position.dx >= _dividerX &&
      position.dx < _dividerX + _gap;

  @override
  void handleEvent(PointerEvent event, BoxHitTestEntry entry) {
    // 拖动已胜出时，指针取消也可能触发 onEnd，先丢弃尚未保存的预览。
    if (event is PointerCancelEvent) {
      _cancelDrag();
      return;
    }
    if (event is! PointerDownEvent || !hitTestSelf(entry.localPosition)) return;
    _drag ??= HorizontalDragGestureRecognizer()
      ..onUpdate = (details) {
        if (_ratio == null || _contentWidth <= 0) return;
        _draft = ((_draft ?? _ratio!) + details.delta.dx / _contentWidth).clamp(
          0.1,
          0.9,
        );
        markNeedsLayout();
      }
      ..onEnd = (_) {
        if (_draft case final value?) _saveRatio(value);
      }
      ..onCancel = _cancelDrag;
    _doubleTap ??= DoubleTapGestureRecognizer()
      ..onDoubleTap = () => _saveRatio(0.6);
    _drag!.addPointer(event);
    _doubleTap!.addPointer(event);
  }

  void _cancelDrag() {
    if (_draft == null) return;
    _draft = null;
    markNeedsLayout();
  }

  // 拖动时只重新布局，手势结束后再写入一次，和顶栏滑杆共用比例。
  void _saveRatio(double value) {
    _draft = null;
    if (onRatioChanged == null) return;
    _ratio = value;
    onRatioChanged!(value);
    markNeedsLayout();
  }

  @override
  void dispose() {
    _drag?.dispose();
    _doubleTap?.dispose();
    super.dispose();
  }

  double? _ratio;
  set ratio(double? value) {
    if (_ratio == value) return;
    _ratio = value;
    _draft = null;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    final constraints = this.constraints;
    size = constraints.biggest;

    final maxWidth = constraints.maxWidth;
    double padding = math.max(maxWidth / 2 - Grid.smallCardWidth, 0);

    final right = this.right;
    if (right == null) {
      final left = this.left
        ..layout(
          BoxConstraints(
            maxWidth: maxWidth - 2 * padding,
            maxHeight: constraints.maxHeight,
          ),
        );
      setOffset(left, Offset(padding, 0.0));
    } else {
      padding /= 4;
      final width = _contentWidth = math.max(
        0.0,
        maxWidth - 2 * padding - _gap,
      );
      final leftWidth = width * (_draft ?? _ratio!);
      _dividerX = padding + leftWidth;

      final left = this.left
        ..layout(
          BoxConstraints(
            maxWidth: leftWidth,
            maxHeight: constraints.maxHeight,
          ),
        );
      setOffset(left, Offset(padding, 0.0));

      right.layout(
        BoxConstraints(
          maxWidth: width - leftWidth,
          maxHeight: constraints.maxHeight,
        ),
      );
      setOffset(right, Offset(_dividerX + _gap, 0.0));
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    void doPaint(RenderBox? child) {
      if (child != null) {
        context.paintChild(child, getOffset(child) + offset);
      }
    }

    doPaint(left);
    doPaint(right);
    if (right != null && _contentWidth > 0) {
      final handle = Rect.fromCenter(
        center: offset + Offset(_dividerX + _gap / 2, size.height / 2),
        width: 4,
        height: math.min(44, size.height),
      );
      context.canvas.drawRRect(
        RRect.fromRectAndRadius(handle, const Radius.circular(2)),
        Paint()..color = _dividerColor!,
      );
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    for (final type in _DynLayoutType.values) {
      final child = childForSlot(type);
      if (child == null) continue;
      final isHit = onHitTest(child, result, position: position);
      if (isHit) return true;
    }
    return false;
  }
}

class DynRatioLayout extends SingleChildRenderObjectWidget {
  const DynRatioLayout({
    super.key,
    required Widget super.child,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderDynRatioLayout();
  }
}

class _RenderDynRatioLayout extends RenderProxyBox {
  Offset _offset = .zero;

  @override
  void performLayout() {
    final constraints = this.constraints;
    size = constraints.biggest;
    final childWidth = size.width / 4;
    child!.layout(
      BoxConstraints.tightFor(width: childWidth, height: 32),
    );
    _offset = Offset(size.width - childWidth - 16, 56);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    context.paintChild(child!, offset + _offset);
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    return result.addWithPaintOffset(
      offset: _offset,
      position: position,
      hitTest: (BoxHitTestResult result, Offset transformed) {
        assert(transformed == position - _offset);
        return child!.hitTest(result, position: transformed);
      },
    );
  }

  @override
  void applyPaintTransform(covariant RenderObject child, Matrix4 transform) {
    transform.translateByDouble(_offset.dx, _offset.dy, 0.0, 1.0);
  }
}
