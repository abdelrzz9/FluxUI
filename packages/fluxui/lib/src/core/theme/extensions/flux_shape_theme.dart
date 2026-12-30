import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_ui_tokens/index.dart';

/// Focused [ThemeExtension] containing border radius and border width tokens.
@immutable
final class FluxShapeTheme extends ThemeExtension<FluxShapeTheme> {
  const FluxShapeTheme({
    required this.none,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.x2l,
    required this.pill,
    this.borderWidth = 1.0,
    this.focusRingWidth = 2.0,
    this.focusRingGap = 2.0,
  });

  factory FluxShapeTheme.regular() => const FluxShapeTheme(
        none: 0,
        xs: 4,
        sm: 6,
        md: 8,
        lg: 12,
        xl: 16,
        x2l: 24,
        pill: 999,
      );

  factory FluxShapeTheme.fromAppRadius(AppRadiusTokens tokens) =>
      FluxShapeTheme(
        none: tokens.none,
        xs: tokens.xs,
        sm: tokens.sm,
        md: tokens.md,
        lg: tokens.lg,
        xl: tokens.xl,
        x2l: tokens.xl,
        pill: tokens.pill,
      );

  final double none;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double x2l;
  final double pill;
  final double borderWidth;
  final double focusRingWidth;
  final double focusRingGap;

  BorderRadius get radiusXs => BorderRadius.circular(xs);
  BorderRadius get radiusSm => BorderRadius.circular(sm);
  BorderRadius get radiusMd => BorderRadius.circular(md);
  BorderRadius get radiusLg => BorderRadius.circular(lg);
  BorderRadius get radiusXl => BorderRadius.circular(xl);
  BorderRadius get radiusPill => BorderRadius.circular(pill);

  @override
  FluxShapeTheme copyWith({
    double? none,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? x2l,
    double? pill,
    double? borderWidth,
    double? focusRingWidth,
    double? focusRingGap,
  }) {
    return FluxShapeTheme(
      none: none ?? this.none,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      x2l: x2l ?? this.x2l,
      pill: pill ?? this.pill,
      borderWidth: borderWidth ?? this.borderWidth,
      focusRingWidth: focusRingWidth ?? this.focusRingWidth,
      focusRingGap: focusRingGap ?? this.focusRingGap,
    );
  }

  FluxShapeTheme merge(FluxShapeTheme? other) => other ?? this;

  @override
  FluxShapeTheme lerp(ThemeExtension<FluxShapeTheme>? other, double t) {
    if (other is! FluxShapeTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    double lerpVal(double a, double b) => lerpDouble(a, b, clamped) ?? a;

    return FluxShapeTheme(
      none: lerpVal(none, other.none),
      xs: lerpVal(xs, other.xs),
      sm: lerpVal(sm, other.sm),
      md: lerpVal(md, other.md),
      lg: lerpVal(lg, other.lg),
      xl: lerpVal(xl, other.xl),
      x2l: lerpVal(x2l, other.x2l),
      pill: lerpVal(pill, other.pill),
      borderWidth: lerpVal(borderWidth, other.borderWidth),
      focusRingWidth: lerpVal(focusRingWidth, other.focusRingWidth),
      focusRingGap: lerpVal(focusRingGap, other.focusRingGap),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxShapeTheme &&
        other.none == none &&
        other.xs == xs &&
        other.sm == sm &&
        other.md == md &&
        other.lg == lg &&
        other.xl == xl &&
        other.x2l == x2l &&
        other.pill == pill &&
        other.borderWidth == borderWidth &&
        other.focusRingWidth == focusRingWidth &&
        other.focusRingGap == focusRingGap;
  }

  @override
  int get hashCode => Object.hash(
        none,
        xs,
        sm,
        md,
        lg,
        xl,
        x2l,
        pill,
        borderWidth,
        focusRingWidth,
        focusRingGap,
      );
}
