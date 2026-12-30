import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for overlay components (dialogs, popovers,
/// dropdown menus, tooltips, sheets).
@immutable
final class FluxOverlayTheme extends ThemeExtension<FluxOverlayTheme> {
  const FluxOverlayTheme({
    required this.borderRadius,
    required this.borderWidth,
    required this.elevation,
    required this.padding,
    required this.backdropBlur,
    this.surfaceColor,
    this.scrimColor,
    this.borderColor,
  });

  factory FluxOverlayTheme.regular() => const FluxOverlayTheme(
        borderRadius: 12,
        borderWidth: 1,
        elevation: 8,
        padding: EdgeInsets.all(8),
        backdropBlur: 4,
      );

  final double borderRadius;
  final double borderWidth;
  final double elevation;
  final EdgeInsetsGeometry padding;
  final double backdropBlur;
  final Color? surfaceColor;
  final Color? scrimColor;
  final Color? borderColor;

  @override
  FluxOverlayTheme copyWith({
    double? borderRadius,
    double? borderWidth,
    double? elevation,
    EdgeInsetsGeometry? padding,
    double? backdropBlur,
    Color? surfaceColor,
    Color? scrimColor,
    Color? borderColor,
  }) {
    return FluxOverlayTheme(
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      elevation: elevation ?? this.elevation,
      padding: padding ?? this.padding,
      backdropBlur: backdropBlur ?? this.backdropBlur,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      scrimColor: scrimColor ?? this.scrimColor,
      borderColor: borderColor ?? this.borderColor,
    );
  }

  FluxOverlayTheme merge(FluxOverlayTheme? other) => other ?? this;

  @override
  FluxOverlayTheme lerp(ThemeExtension<FluxOverlayTheme>? other, double t) {
    if (other is! FluxOverlayTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);

    return FluxOverlayTheme(
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      borderWidth:
          lerpDouble(borderWidth, other.borderWidth, clamped) ?? borderWidth,
      elevation: lerpDouble(elevation, other.elevation, clamped) ?? elevation,
      padding:
          EdgeInsetsGeometry.lerp(padding, other.padding, clamped) ?? padding,
      backdropBlur:
          lerpDouble(backdropBlur, other.backdropBlur, clamped) ?? backdropBlur,
      surfaceColor: Color.lerp(surfaceColor, other.surfaceColor, clamped),
      scrimColor: Color.lerp(scrimColor, other.scrimColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxOverlayTheme &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.elevation == elevation &&
        other.padding == padding &&
        other.backdropBlur == backdropBlur &&
        other.surfaceColor == surfaceColor &&
        other.scrimColor == scrimColor &&
        other.borderColor == borderColor;
  }

  @override
  int get hashCode => Object.hash(
        borderRadius,
        borderWidth,
        elevation,
        padding,
        backdropBlur,
        surfaceColor,
        scrimColor,
        borderColor,
      );
}
