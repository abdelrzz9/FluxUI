import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_ui_tokens/index.dart';

/// Focused [ThemeExtension] containing FluxUI's 4px-based spacing scale.
@immutable
final class FluxSpacingTheme extends ThemeExtension<FluxSpacingTheme> {
  const FluxSpacingTheme({
    required this.none,
    required this.xxxs,
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.x2l,
    required this.x3l,
    required this.x4l,
    required this.x5l,
  });

  factory FluxSpacingTheme.regular() => const FluxSpacingTheme(
        none: 0,
        xxxs: 2,
        xxs: 4,
        xs: 8,
        sm: 12,
        md: 16,
        lg: 20,
        xl: 24,
        x2l: 32,
        x3l: 40,
        x4l: 48,
        x5l: 64,
      );

  factory FluxSpacingTheme.fromAppSpacing(AppSpacingTokens tokens) =>
      FluxSpacingTheme(
        none: tokens.none,
        xxxs: tokens.xxxs,
        xxs: tokens.xxs,
        xs: tokens.xs,
        sm: tokens.sm,
        md: tokens.md,
        lg: tokens.lg,
        xl: tokens.xl,
        x2l: tokens.x2l,
        x3l: tokens.x3l,
        x4l: tokens.x4l,
        x5l: tokens.x5l,
      );

  final double none;
  final double xxxs;
  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double x2l;
  final double x3l;
  final double x4l;
  final double x5l;

  @override
  FluxSpacingTheme copyWith({
    double? none,
    double? xxxs,
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? x2l,
    double? x3l,
    double? x4l,
    double? x5l,
  }) {
    return FluxSpacingTheme(
      none: none ?? this.none,
      xxxs: xxxs ?? this.xxxs,
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      x2l: x2l ?? this.x2l,
      x3l: x3l ?? this.x3l,
      x4l: x4l ?? this.x4l,
      x5l: x5l ?? this.x5l,
    );
  }

  FluxSpacingTheme merge(FluxSpacingTheme? other) => other ?? this;

  @override
  FluxSpacingTheme lerp(ThemeExtension<FluxSpacingTheme>? other, double t) {
    if (other is! FluxSpacingTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    double lerpVal(double a, double b) => lerpDouble(a, b, clamped) ?? a;

    return FluxSpacingTheme(
      none: lerpVal(none, other.none),
      xxxs: lerpVal(xxxs, other.xxxs),
      xxs: lerpVal(xxs, other.xxs),
      xs: lerpVal(xs, other.xs),
      sm: lerpVal(sm, other.sm),
      md: lerpVal(md, other.md),
      lg: lerpVal(lg, other.lg),
      xl: lerpVal(xl, other.xl),
      x2l: lerpVal(x2l, other.x2l),
      x3l: lerpVal(x3l, other.x3l),
      x4l: lerpVal(x4l, other.x4l),
      x5l: lerpVal(x5l, other.x5l),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxSpacingTheme &&
        other.none == none &&
        other.xxxs == xxxs &&
        other.xxs == xxs &&
        other.xs == xs &&
        other.sm == sm &&
        other.md == md &&
        other.lg == lg &&
        other.xl == xl &&
        other.x2l == x2l &&
        other.x3l == x3l &&
        other.x4l == x4l &&
        other.x5l == x5l;
  }

  @override
  int get hashCode => Object.hash(
        none,
        xxxs,
        xxs,
        xs,
        sm,
        md,
        lg,
        xl,
        x2l,
        x3l,
        x4l,
        x5l,
      );
}
