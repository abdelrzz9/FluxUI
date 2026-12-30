import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_ui_tokens/index.dart';

/// Focused [ThemeExtension] for FluxUI icon sizing, color, and scaling tokens.
@immutable
final class FluxIconTheme extends ThemeExtension<FluxIconTheme> {
  const FluxIconTheme({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.defaultColor,
    required this.mutedColor,
    this.applyTextScaleFactor = false,
    this.opticalSize,
    this.weight,
    this.grade,
    this.fill,
  });

  factory FluxIconTheme.light() => const FluxIconTheme(
        xs: 12,
        sm: 16,
        md: 20,
        lg: 24,
        xl: 32,
        defaultColor: Color(0xFF0F172A),
        mutedColor: Color(0xFF475569),
      );

  factory FluxIconTheme.dark() => const FluxIconTheme(
        xs: 12,
        sm: 16,
        md: 20,
        lg: 24,
        xl: 32,
        defaultColor: Color(0xFFF8FAFC),
        mutedColor: Color(0xFF94A3B8),
      );

  factory FluxIconTheme.fromTokens(
    AppSizeTokens sizes,
    AppColorTokens colors,
  ) =>
      FluxIconTheme(
        xs: sizes.iconXs,
        sm: sizes.iconSm,
        md: sizes.iconMd,
        lg: sizes.iconLg,
        xl: sizes.iconXl,
        defaultColor: colors.onSurface,
        mutedColor: colors.onSurfaceMuted,
      );

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final Color defaultColor;
  final Color mutedColor;
  final bool applyTextScaleFactor;
  final double? opticalSize;
  final double? weight;
  final double? grade;
  final double? fill;

  @override
  FluxIconTheme copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    Color? defaultColor,
    Color? mutedColor,
    bool? applyTextScaleFactor,
    double? opticalSize,
    double? weight,
    double? grade,
    double? fill,
  }) {
    return FluxIconTheme(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      defaultColor: defaultColor ?? this.defaultColor,
      mutedColor: mutedColor ?? this.mutedColor,
      applyTextScaleFactor: applyTextScaleFactor ?? this.applyTextScaleFactor,
      opticalSize: opticalSize ?? this.opticalSize,
      weight: weight ?? this.weight,
      grade: grade ?? this.grade,
      fill: fill ?? this.fill,
    );
  }

  FluxIconTheme merge(FluxIconTheme? other) => other ?? this;

  @override
  FluxIconTheme lerp(ThemeExtension<FluxIconTheme>? other, double t) {
    if (other is! FluxIconTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    double lerpVal(double a, double b) => lerpDouble(a, b, clamped) ?? a;

    return FluxIconTheme(
      xs: lerpVal(xs, other.xs),
      sm: lerpVal(sm, other.sm),
      md: lerpVal(md, other.md),
      lg: lerpVal(lg, other.lg),
      xl: lerpVal(xl, other.xl),
      defaultColor:
          Color.lerp(defaultColor, other.defaultColor, clamped) ?? defaultColor,
      mutedColor:
          Color.lerp(mutedColor, other.mutedColor, clamped) ?? mutedColor,
      applyTextScaleFactor:
          clamped < 0.5 ? applyTextScaleFactor : other.applyTextScaleFactor,
      opticalSize: lerpDouble(opticalSize, other.opticalSize, clamped),
      weight: lerpDouble(weight, other.weight, clamped),
      grade: lerpDouble(grade, other.grade, clamped),
      fill: lerpDouble(fill, other.fill, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxIconTheme &&
        other.xs == xs &&
        other.sm == sm &&
        other.md == md &&
        other.lg == lg &&
        other.xl == xl &&
        other.defaultColor == defaultColor &&
        other.mutedColor == mutedColor &&
        other.applyTextScaleFactor == applyTextScaleFactor &&
        other.opticalSize == opticalSize &&
        other.weight == weight &&
        other.grade == grade &&
        other.fill == fill;
  }

  @override
  int get hashCode => Object.hash(
        xs,
        sm,
        md,
        lg,
        xl,
        defaultColor,
        mutedColor,
        applyTextScaleFactor,
        opticalSize,
        weight,
        grade,
        fill,
      );
}
