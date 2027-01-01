import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxAvatar`.
@immutable
final class FluxAvatarTheme extends ThemeExtension<FluxAvatarTheme> {
  const FluxAvatarTheme({
    required this.sizeSm,
    required this.sizeMd,
    required this.sizeLg,
    required this.sizeXl,
    required this.borderWidth,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
  });

  factory FluxAvatarTheme.regular() => const FluxAvatarTheme(
        sizeSm: 32,
        sizeMd: 40,
        sizeLg: 52,
        sizeXl: 68,
        borderWidth: 2,
      );

  final double sizeSm;
  final double sizeMd;
  final double sizeLg;
  final double sizeXl;
  final double borderWidth;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;

  @override
  FluxAvatarTheme copyWith({
    double? sizeSm,
    double? sizeMd,
    double? sizeLg,
    double? sizeXl,
    double? borderWidth,
    Color? backgroundColor,
    Color? foregroundColor,
    Color? borderColor,
  }) {
    return FluxAvatarTheme(
      sizeSm: sizeSm ?? this.sizeSm,
      sizeMd: sizeMd ?? this.sizeMd,
      sizeLg: sizeLg ?? this.sizeLg,
      sizeXl: sizeXl ?? this.sizeXl,
      borderWidth: borderWidth ?? this.borderWidth,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      borderColor: borderColor ?? this.borderColor,
    );
  }

  FluxAvatarTheme merge(FluxAvatarTheme? other) => other ?? this;

  @override
  FluxAvatarTheme lerp(ThemeExtension<FluxAvatarTheme>? other, double t) {
    if (other is! FluxAvatarTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxAvatarTheme(
      sizeSm: lerpDouble(sizeSm, other.sizeSm, clamped) ?? sizeSm,
      sizeMd: lerpDouble(sizeMd, other.sizeMd, clamped) ?? sizeMd,
      sizeLg: lerpDouble(sizeLg, other.sizeLg, clamped) ?? sizeLg,
      sizeXl: lerpDouble(sizeXl, other.sizeXl, clamped) ?? sizeXl,
      borderWidth:
          lerpDouble(borderWidth, other.borderWidth, clamped) ?? borderWidth,
      backgroundColor:
          Color.lerp(backgroundColor, other.backgroundColor, clamped),
      foregroundColor:
          Color.lerp(foregroundColor, other.foregroundColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxAvatarTheme &&
        other.sizeSm == sizeSm &&
        other.sizeMd == sizeMd &&
        other.sizeLg == sizeLg &&
        other.sizeXl == sizeXl &&
        other.borderWidth == borderWidth &&
        other.backgroundColor == backgroundColor &&
        other.foregroundColor == foregroundColor &&
        other.borderColor == borderColor;
  }

  @override
  int get hashCode => Object.hash(
        sizeSm,
        sizeMd,
        sizeLg,
        sizeXl,
        borderWidth,
        backgroundColor,
        foregroundColor,
        borderColor,
      );
}
