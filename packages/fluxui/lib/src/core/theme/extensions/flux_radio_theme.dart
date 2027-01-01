import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxRadio` and `FluxRadioGroup`.
@immutable
final class FluxRadioTheme extends ThemeExtension<FluxRadioTheme> {
  const FluxRadioTheme({
    required this.sizeSm,
    required this.sizeMd,
    required this.sizeLg,
    required this.borderWidth,
    required this.labelGap,
    required this.groupSpacing,
    this.activeColor,
    this.borderColor,
  });

  factory FluxRadioTheme.regular() => const FluxRadioTheme(
        sizeSm: 16,
        sizeMd: 20,
        sizeLg: 24,
        borderWidth: 1.75,
        labelGap: 10,
        groupSpacing: 10,
      );

  final double sizeSm;
  final double sizeMd;
  final double sizeLg;
  final double borderWidth;
  final double labelGap;
  final double groupSpacing;
  final Color? activeColor;
  final Color? borderColor;

  @override
  FluxRadioTheme copyWith({
    double? sizeSm,
    double? sizeMd,
    double? sizeLg,
    double? borderWidth,
    double? labelGap,
    double? groupSpacing,
    Color? activeColor,
    Color? borderColor,
  }) {
    return FluxRadioTheme(
      sizeSm: sizeSm ?? this.sizeSm,
      sizeMd: sizeMd ?? this.sizeMd,
      sizeLg: sizeLg ?? this.sizeLg,
      borderWidth: borderWidth ?? this.borderWidth,
      labelGap: labelGap ?? this.labelGap,
      groupSpacing: groupSpacing ?? this.groupSpacing,
      activeColor: activeColor ?? this.activeColor,
      borderColor: borderColor ?? this.borderColor,
    );
  }

  FluxRadioTheme merge(FluxRadioTheme? other) => other ?? this;

  @override
  FluxRadioTheme lerp(ThemeExtension<FluxRadioTheme>? other, double t) {
    if (other is! FluxRadioTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxRadioTheme(
      sizeSm: lerpDouble(sizeSm, other.sizeSm, clamped) ?? sizeSm,
      sizeMd: lerpDouble(sizeMd, other.sizeMd, clamped) ?? sizeMd,
      sizeLg: lerpDouble(sizeLg, other.sizeLg, clamped) ?? sizeLg,
      borderWidth:
          lerpDouble(borderWidth, other.borderWidth, clamped) ?? borderWidth,
      labelGap: lerpDouble(labelGap, other.labelGap, clamped) ?? labelGap,
      groupSpacing:
          lerpDouble(groupSpacing, other.groupSpacing, clamped) ?? groupSpacing,
      activeColor: Color.lerp(activeColor, other.activeColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxRadioTheme &&
        other.sizeSm == sizeSm &&
        other.sizeMd == sizeMd &&
        other.sizeLg == sizeLg &&
        other.borderWidth == borderWidth &&
        other.labelGap == labelGap &&
        other.groupSpacing == groupSpacing &&
        other.activeColor == activeColor &&
        other.borderColor == borderColor;
  }

  @override
  int get hashCode => Object.hash(
        sizeSm,
        sizeMd,
        sizeLg,
        borderWidth,
        labelGap,
        groupSpacing,
        activeColor,
        borderColor,
      );
}
