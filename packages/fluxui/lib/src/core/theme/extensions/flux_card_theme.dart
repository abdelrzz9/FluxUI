import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxCard` surface, padding, and elevation
/// tokens.
@immutable
final class FluxCardTheme extends ThemeExtension<FluxCardTheme> {
  const FluxCardTheme({
    required this.borderRadius,
    required this.borderWidth,
    required this.padding,
    required this.elevation,
    this.backgroundColor,
    this.borderColor,
    this.tonalColor,
  });

  factory FluxCardTheme.regular() => const FluxCardTheme(
        borderRadius: 12,
        borderWidth: 1,
        padding: EdgeInsets.all(16),
        elevation: 2,
      );

  final double borderRadius;
  final double borderWidth;
  final EdgeInsetsGeometry padding;
  final double elevation;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? tonalColor;

  @override
  FluxCardTheme copyWith({
    double? borderRadius,
    double? borderWidth,
    EdgeInsetsGeometry? padding,
    double? elevation,
    Color? backgroundColor,
    Color? borderColor,
    Color? tonalColor,
  }) {
    return FluxCardTheme(
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      padding: padding ?? this.padding,
      elevation: elevation ?? this.elevation,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      tonalColor: tonalColor ?? this.tonalColor,
    );
  }

  FluxCardTheme merge(FluxCardTheme? other) => other ?? this;

  @override
  FluxCardTheme lerp(ThemeExtension<FluxCardTheme>? other, double t) {
    if (other is! FluxCardTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);

    return FluxCardTheme(
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      borderWidth:
          lerpDouble(borderWidth, other.borderWidth, clamped) ?? borderWidth,
      padding:
          EdgeInsetsGeometry.lerp(padding, other.padding, clamped) ?? padding,
      elevation: lerpDouble(elevation, other.elevation, clamped) ?? elevation,
      backgroundColor:
          Color.lerp(backgroundColor, other.backgroundColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
      tonalColor: Color.lerp(tonalColor, other.tonalColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxCardTheme &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.padding == padding &&
        other.elevation == elevation &&
        other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.tonalColor == tonalColor;
  }

  @override
  int get hashCode => Object.hash(
        borderRadius,
        borderWidth,
        padding,
        elevation,
        backgroundColor,
        borderColor,
        tonalColor,
      );
}
