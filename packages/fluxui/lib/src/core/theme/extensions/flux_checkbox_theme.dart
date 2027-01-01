import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxCheckbox`.
@immutable
final class FluxCheckboxTheme extends ThemeExtension<FluxCheckboxTheme> {
  const FluxCheckboxTheme({
    required this.sizeSm,
    required this.sizeMd,
    required this.sizeLg,
    required this.borderRadius,
    required this.borderWidth,
    required this.labelGap,
    this.activeColor,
    this.checkColor,
    this.borderColor,
  });

  factory FluxCheckboxTheme.regular() => const FluxCheckboxTheme(
        sizeSm: 16,
        sizeMd: 20,
        sizeLg: 24,
        borderRadius: 5,
        borderWidth: 1.5,
        labelGap: 10,
      );

  final double sizeSm;
  final double sizeMd;
  final double sizeLg;
  final double borderRadius;
  final double borderWidth;
  final double labelGap;
  final Color? activeColor;
  final Color? checkColor;
  final Color? borderColor;

  @override
  FluxCheckboxTheme copyWith({
    double? sizeSm,
    double? sizeMd,
    double? sizeLg,
    double? borderRadius,
    double? borderWidth,
    double? labelGap,
    Color? activeColor,
    Color? checkColor,
    Color? borderColor,
  }) {
    return FluxCheckboxTheme(
      sizeSm: sizeSm ?? this.sizeSm,
      sizeMd: sizeMd ?? this.sizeMd,
      sizeLg: sizeLg ?? this.sizeLg,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      labelGap: labelGap ?? this.labelGap,
      activeColor: activeColor ?? this.activeColor,
      checkColor: checkColor ?? this.checkColor,
      borderColor: borderColor ?? this.borderColor,
    );
  }

  FluxCheckboxTheme merge(FluxCheckboxTheme? other) => other ?? this;

  @override
  FluxCheckboxTheme lerp(ThemeExtension<FluxCheckboxTheme>? other, double t) {
    if (other is! FluxCheckboxTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxCheckboxTheme(
      sizeSm: lerpDouble(sizeSm, other.sizeSm, clamped) ?? sizeSm,
      sizeMd: lerpDouble(sizeMd, other.sizeMd, clamped) ?? sizeMd,
      sizeLg: lerpDouble(sizeLg, other.sizeLg, clamped) ?? sizeLg,
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      borderWidth:
          lerpDouble(borderWidth, other.borderWidth, clamped) ?? borderWidth,
      labelGap: lerpDouble(labelGap, other.labelGap, clamped) ?? labelGap,
      activeColor: Color.lerp(activeColor, other.activeColor, clamped),
      checkColor: Color.lerp(checkColor, other.checkColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxCheckboxTheme &&
        other.sizeSm == sizeSm &&
        other.sizeMd == sizeMd &&
        other.sizeLg == sizeLg &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.labelGap == labelGap &&
        other.activeColor == activeColor &&
        other.checkColor == checkColor &&
        other.borderColor == borderColor;
  }

  @override
  int get hashCode => Object.hash(
        sizeSm,
        sizeMd,
        sizeLg,
        borderRadius,
        borderWidth,
        labelGap,
        activeColor,
        checkColor,
        borderColor,
      );
}
