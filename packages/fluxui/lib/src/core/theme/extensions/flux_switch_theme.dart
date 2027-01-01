import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxSwitch`.
@immutable
final class FluxSwitchTheme extends ThemeExtension<FluxSwitchTheme> {
  const FluxSwitchTheme({
    required this.trackWidthSm,
    required this.trackHeightSm,
    required this.trackWidthMd,
    required this.trackHeightMd,
    required this.trackWidthLg,
    required this.trackHeightLg,
    required this.thumbPadding,
    required this.labelGap,
    this.trackColor,
    this.thumbColor,
  });

  factory FluxSwitchTheme.regular() => const FluxSwitchTheme(
        trackWidthSm: 32,
        trackHeightSm: 18,
        trackWidthMd: 42,
        trackHeightMd: 24,
        trackWidthLg: 52,
        trackHeightLg: 30,
        thumbPadding: 2,
        labelGap: 10,
      );

  final double trackWidthSm;
  final double trackHeightSm;
  final double trackWidthMd;
  final double trackHeightMd;
  final double trackWidthLg;
  final double trackHeightLg;
  final double thumbPadding;
  final double labelGap;
  final WidgetStateProperty<Color?>? trackColor;
  final WidgetStateProperty<Color?>? thumbColor;

  @override
  FluxSwitchTheme copyWith({
    double? trackWidthSm,
    double? trackHeightSm,
    double? trackWidthMd,
    double? trackHeightMd,
    double? trackWidthLg,
    double? trackHeightLg,
    double? thumbPadding,
    double? labelGap,
    WidgetStateProperty<Color?>? trackColor,
    WidgetStateProperty<Color?>? thumbColor,
  }) {
    return FluxSwitchTheme(
      trackWidthSm: trackWidthSm ?? this.trackWidthSm,
      trackHeightSm: trackHeightSm ?? this.trackHeightSm,
      trackWidthMd: trackWidthMd ?? this.trackWidthMd,
      trackHeightMd: trackHeightMd ?? this.trackHeightMd,
      trackWidthLg: trackWidthLg ?? this.trackWidthLg,
      trackHeightLg: trackHeightLg ?? this.trackHeightLg,
      thumbPadding: thumbPadding ?? this.thumbPadding,
      labelGap: labelGap ?? this.labelGap,
      trackColor: trackColor ?? this.trackColor,
      thumbColor: thumbColor ?? this.thumbColor,
    );
  }

  FluxSwitchTheme merge(FluxSwitchTheme? other) => other ?? this;

  @override
  FluxSwitchTheme lerp(ThemeExtension<FluxSwitchTheme>? other, double t) {
    if (other is! FluxSwitchTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxSwitchTheme(
      trackWidthSm:
          lerpDouble(trackWidthSm, other.trackWidthSm, clamped) ?? trackWidthSm,
      trackHeightSm: lerpDouble(trackHeightSm, other.trackHeightSm, clamped) ??
          trackHeightSm,
      trackWidthMd:
          lerpDouble(trackWidthMd, other.trackWidthMd, clamped) ?? trackWidthMd,
      trackHeightMd: lerpDouble(trackHeightMd, other.trackHeightMd, clamped) ??
          trackHeightMd,
      trackWidthLg:
          lerpDouble(trackWidthLg, other.trackWidthLg, clamped) ?? trackWidthLg,
      trackHeightLg: lerpDouble(trackHeightLg, other.trackHeightLg, clamped) ??
          trackHeightLg,
      thumbPadding:
          lerpDouble(thumbPadding, other.thumbPadding, clamped) ?? thumbPadding,
      labelGap: lerpDouble(labelGap, other.labelGap, clamped) ?? labelGap,
      trackColor: clamped < 0.5 ? trackColor : other.trackColor,
      thumbColor: clamped < 0.5 ? thumbColor : other.thumbColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxSwitchTheme &&
        other.trackWidthSm == trackWidthSm &&
        other.trackHeightSm == trackHeightSm &&
        other.trackWidthMd == trackWidthMd &&
        other.trackHeightMd == trackHeightMd &&
        other.trackWidthLg == trackWidthLg &&
        other.trackHeightLg == trackHeightLg &&
        other.thumbPadding == thumbPadding &&
        other.labelGap == labelGap &&
        other.trackColor == trackColor &&
        other.thumbColor == thumbColor;
  }

  @override
  int get hashCode => Object.hash(
        trackWidthSm,
        trackHeightSm,
        trackWidthMd,
        trackHeightMd,
        trackWidthLg,
        trackHeightLg,
        thumbPadding,
        labelGap,
        trackColor,
        thumbColor,
      );
}
