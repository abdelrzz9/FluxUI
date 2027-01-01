import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxSlider`.
@immutable
final class FluxSliderTheme extends ThemeExtension<FluxSliderTheme> {
  const FluxSliderTheme({
    required this.trackHeight,
    required this.thumbSize,
    required this.borderRadius,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.thumbColor,
    this.thumbBorderColor,
    this.tooltipBackgroundColor,
    this.tooltipTextColor,
  });

  factory FluxSliderTheme.regular() => const FluxSliderTheme(
        trackHeight: 6,
        thumbSize: 20,
        borderRadius: 999,
      );

  final double trackHeight;
  final double thumbSize;
  final double borderRadius;
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;
  final Color? thumbColor;
  final Color? thumbBorderColor;
  final Color? tooltipBackgroundColor;
  final Color? tooltipTextColor;

  @override
  FluxSliderTheme copyWith({
    double? trackHeight,
    double? thumbSize,
    double? borderRadius,
    Color? activeTrackColor,
    Color? inactiveTrackColor,
    Color? thumbColor,
    Color? thumbBorderColor,
    Color? tooltipBackgroundColor,
    Color? tooltipTextColor,
  }) {
    return FluxSliderTheme(
      trackHeight: trackHeight ?? this.trackHeight,
      thumbSize: thumbSize ?? this.thumbSize,
      borderRadius: borderRadius ?? this.borderRadius,
      activeTrackColor: activeTrackColor ?? this.activeTrackColor,
      inactiveTrackColor: inactiveTrackColor ?? this.inactiveTrackColor,
      thumbColor: thumbColor ?? this.thumbColor,
      thumbBorderColor: thumbBorderColor ?? this.thumbBorderColor,
      tooltipBackgroundColor:
          tooltipBackgroundColor ?? this.tooltipBackgroundColor,
      tooltipTextColor: tooltipTextColor ?? this.tooltipTextColor,
    );
  }

  FluxSliderTheme merge(FluxSliderTheme? other) => other ?? this;

  @override
  FluxSliderTheme lerp(ThemeExtension<FluxSliderTheme>? other, double t) {
    if (other is! FluxSliderTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxSliderTheme(
      trackHeight:
          lerpDouble(trackHeight, other.trackHeight, clamped) ?? trackHeight,
      thumbSize: lerpDouble(thumbSize, other.thumbSize, clamped) ?? thumbSize,
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      activeTrackColor:
          Color.lerp(activeTrackColor, other.activeTrackColor, clamped),
      inactiveTrackColor:
          Color.lerp(inactiveTrackColor, other.inactiveTrackColor, clamped),
      thumbColor: Color.lerp(thumbColor, other.thumbColor, clamped),
      thumbBorderColor:
          Color.lerp(thumbBorderColor, other.thumbBorderColor, clamped),
      tooltipBackgroundColor: Color.lerp(
        tooltipBackgroundColor,
        other.tooltipBackgroundColor,
        clamped,
      ),
      tooltipTextColor:
          Color.lerp(tooltipTextColor, other.tooltipTextColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxSliderTheme &&
        other.trackHeight == trackHeight &&
        other.thumbSize == thumbSize &&
        other.borderRadius == borderRadius &&
        other.activeTrackColor == activeTrackColor &&
        other.inactiveTrackColor == inactiveTrackColor &&
        other.thumbColor == thumbColor &&
        other.thumbBorderColor == thumbBorderColor &&
        other.tooltipBackgroundColor == tooltipBackgroundColor &&
        other.tooltipTextColor == tooltipTextColor;
  }

  @override
  int get hashCode => Object.hash(
        trackHeight,
        thumbSize,
        borderRadius,
        activeTrackColor,
        inactiveTrackColor,
        thumbColor,
        thumbBorderColor,
        tooltipBackgroundColor,
        tooltipTextColor,
      );
}
