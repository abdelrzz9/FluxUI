import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxButton` sizing, spacing, and shape tokens.
@immutable
final class FluxButtonTheme extends ThemeExtension<FluxButtonTheme> {
  const FluxButtonTheme({
    required this.borderRadius,
    required this.borderWidth,
    required this.heightSm,
    required this.heightMd,
    required this.heightLg,
    required this.paddingSm,
    required this.paddingMd,
    required this.paddingLg,
    required this.iconGap,
    required this.pressedScale,
    this.elevation = 0,
  });

  factory FluxButtonTheme.regular() => const FluxButtonTheme(
        borderRadius: 8,
        borderWidth: 1,
        heightSm: 36,
        heightMd: 44,
        heightLg: 52,
        paddingSm: EdgeInsets.symmetric(horizontal: 12),
        paddingMd: EdgeInsets.symmetric(horizontal: 16),
        paddingLg: EdgeInsets.symmetric(horizontal: 20),
        iconGap: 8,
        pressedScale: 0.98,
      );

  final double borderRadius;
  final double borderWidth;
  final double heightSm;
  final double heightMd;
  final double heightLg;
  final EdgeInsetsGeometry paddingSm;
  final EdgeInsetsGeometry paddingMd;
  final EdgeInsetsGeometry paddingLg;
  final double iconGap;
  final double pressedScale;
  final double elevation;

  @override
  FluxButtonTheme copyWith({
    double? borderRadius,
    double? borderWidth,
    double? heightSm,
    double? heightMd,
    double? heightLg,
    EdgeInsetsGeometry? paddingSm,
    EdgeInsetsGeometry? paddingMd,
    EdgeInsetsGeometry? paddingLg,
    double? iconGap,
    double? pressedScale,
    double? elevation,
  }) {
    return FluxButtonTheme(
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      heightSm: heightSm ?? this.heightSm,
      heightMd: heightMd ?? this.heightMd,
      heightLg: heightLg ?? this.heightLg,
      paddingSm: paddingSm ?? this.paddingSm,
      paddingMd: paddingMd ?? this.paddingMd,
      paddingLg: paddingLg ?? this.paddingLg,
      iconGap: iconGap ?? this.iconGap,
      pressedScale: pressedScale ?? this.pressedScale,
      elevation: elevation ?? this.elevation,
    );
  }

  FluxButtonTheme merge(FluxButtonTheme? other) => other ?? this;

  @override
  FluxButtonTheme lerp(ThemeExtension<FluxButtonTheme>? other, double t) {
    if (other is! FluxButtonTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    double lerpVal(double a, double b) => lerpDouble(a, b, clamped) ?? a;

    return FluxButtonTheme(
      borderRadius: lerpVal(borderRadius, other.borderRadius),
      borderWidth: lerpVal(borderWidth, other.borderWidth),
      heightSm: lerpVal(heightSm, other.heightSm),
      heightMd: lerpVal(heightMd, other.heightMd),
      heightLg: lerpVal(heightLg, other.heightLg),
      paddingSm: EdgeInsetsGeometry.lerp(paddingSm, other.paddingSm, clamped) ??
          paddingSm,
      paddingMd: EdgeInsetsGeometry.lerp(paddingMd, other.paddingMd, clamped) ??
          paddingMd,
      paddingLg: EdgeInsetsGeometry.lerp(paddingLg, other.paddingLg, clamped) ??
          paddingLg,
      iconGap: lerpVal(iconGap, other.iconGap),
      pressedScale: lerpVal(pressedScale, other.pressedScale),
      elevation: lerpVal(elevation, other.elevation),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxButtonTheme &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.heightSm == heightSm &&
        other.heightMd == heightMd &&
        other.heightLg == heightLg &&
        other.paddingSm == paddingSm &&
        other.paddingMd == paddingMd &&
        other.paddingLg == paddingLg &&
        other.iconGap == iconGap &&
        other.pressedScale == pressedScale &&
        other.elevation == elevation;
  }

  @override
  int get hashCode => Object.hash(
        borderRadius,
        borderWidth,
        heightSm,
        heightMd,
        heightLg,
        paddingSm,
        paddingMd,
        paddingLg,
        iconGap,
        pressedScale,
        elevation,
      );
}
