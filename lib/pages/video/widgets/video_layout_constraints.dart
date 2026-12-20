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

// ignore_for_file: constant_identifier_names

import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/plugin/pl_player/models/fullscreen_mode.dart';
import 'package:flutter/painting.dart' show EdgeInsets;
import 'package:flutter/rendering.dart' show BoxConstraints;

enum VideoLayoutType { portrait, landscape, square }

VideoLayoutType defineVideoLayoutType(
  BoxConstraints constraints, {
  required bool horizontalScreen,
}) {
  if (!horizontalScreen) return .portrait;
  final width = constraints.maxWidth;
  final height = constraints.maxHeight;
  if (width / height >= kScreenRatio) return .landscape;
  if (width / Style.aspectRatio16x9 < 0.4 * height) return .portrait;
  return .square;
}

class VideoLayoutConstraints extends BoxConstraints {
  const VideoLayoutConstraints.tightFor({
    super.width,
    super.height,
    required this.theme,
    required this.isVertical,
    required this.padding,
    required this.layoutType,
  }) : super.tightFor();

  final int theme;
  final bool isVertical;
  final EdgeInsets padding;
  final VideoLayoutType layoutType;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is VideoLayoutConstraints &&
        other.theme == theme &&
        other.layoutType == layoutType &&
        other.isVertical == isVertical &&
        other.padding == padding &&
        other.minWidth == minWidth &&
        other.maxWidth == maxWidth &&
        other.minHeight == minHeight &&
        other.maxHeight == maxHeight;
  }

  @override
  int get hashCode => Object.hash(
    theme,
    layoutType,
    isVertical,
    padding,
    minWidth,
    maxWidth,
    minHeight,
    maxHeight,
  );

  @override
  String toString() {
    return 'VideoLayoutConstraints(theme=$theme, layoutType=$layoutType, isVertical=$isVertical, padding=$padding), ${super.toString()}';
  }
}
