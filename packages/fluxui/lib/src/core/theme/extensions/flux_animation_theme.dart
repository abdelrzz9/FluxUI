import 'package:flutter/material.dart';
import 'package:flutter_ui_tokens/index.dart';

/// Standard duration presets for FluxUI motion.
abstract final class FluxAnimationDurations {
  static const Duration instant = Duration(milliseconds: 75);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration moderate = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);
  static const Duration emphasized = Duration(milliseconds: 600);
}

/// Standard easing curves for FluxUI motion.
abstract final class FluxAnimationCurves {
  static const Curve standard = Curves.easeInOutCubic;
  static const Curve enter = Curves.easeOutCubic;
  static const Curve exit = Curves.easeInCubic;
  static const Curve emphasized = Curves.easeInOutQuart;
  static const Curve spring = Curves.easeOutBack;
}

/// Focused [ThemeExtension] containing motion durations and easing curves.
@immutable
final class FluxAnimationTheme extends ThemeExtension<FluxAnimationTheme> {
  const FluxAnimationTheme({
    required this.instant,
    required this.fast,
    required this.moderate,
    required this.slow,
    required this.emphasized,
    required this.standardCurve,
    required this.enterCurve,
    required this.exitCurve,
    required this.emphasizedCurve,
  });

  factory FluxAnimationTheme.regular() => const FluxAnimationTheme(
        instant: FluxAnimationDurations.instant,
        fast: FluxAnimationDurations.fast,
        moderate: FluxAnimationDurations.moderate,
        slow: FluxAnimationDurations.slow,
        emphasized: FluxAnimationDurations.emphasized,
        standardCurve: FluxAnimationCurves.standard,
        enterCurve: FluxAnimationCurves.enter,
        exitCurve: FluxAnimationCurves.exit,
        emphasizedCurve: FluxAnimationCurves.emphasized,
      );

  factory FluxAnimationTheme.fromAppMotion(AppMotionTokens tokens) =>
      FluxAnimationTheme(
        instant: tokens.instant,
        fast: tokens.fast,
        moderate: tokens.moderate,
        slow: tokens.slow,
        emphasized: tokens.emphasized,
        standardCurve: FluxAnimationCurves.standard,
        enterCurve: FluxAnimationCurves.enter,
        exitCurve: FluxAnimationCurves.exit,
        emphasizedCurve: FluxAnimationCurves.emphasized,
      );

  /// Reduced-motion preset for accessibility (`MediaQuery.disableAnimations`).
  factory FluxAnimationTheme.reduced() => const FluxAnimationTheme(
        instant: Duration.zero,
        fast: Duration.zero,
        moderate: Duration.zero,
        slow: Duration.zero,
        emphasized: Duration.zero,
        standardCurve: Curves.linear,
        enterCurve: Curves.linear,
        exitCurve: Curves.linear,
        emphasizedCurve: Curves.linear,
      );

  final Duration instant;
  final Duration fast;
  final Duration moderate;
  final Duration slow;
  final Duration emphasized;
  final Curve standardCurve;
  final Curve enterCurve;
  final Curve exitCurve;
  final Curve emphasizedCurve;

  @override
  FluxAnimationTheme copyWith({
    Duration? instant,
    Duration? fast,
    Duration? moderate,
    Duration? slow,
    Duration? emphasized,
    Curve? standardCurve,
    Curve? enterCurve,
    Curve? exitCurve,
    Curve? emphasizedCurve,
  }) {
    return FluxAnimationTheme(
      instant: instant ?? this.instant,
      fast: fast ?? this.fast,
      moderate: moderate ?? this.moderate,
      slow: slow ?? this.slow,
      emphasized: emphasized ?? this.emphasized,
      standardCurve: standardCurve ?? this.standardCurve,
      enterCurve: enterCurve ?? this.enterCurve,
      exitCurve: exitCurve ?? this.exitCurve,
      emphasizedCurve: emphasizedCurve ?? this.emphasizedCurve,
    );
  }

  FluxAnimationTheme merge(FluxAnimationTheme? other) => other ?? this;

  @override
  FluxAnimationTheme lerp(ThemeExtension<FluxAnimationTheme>? other, double t) {
    if (other is! FluxAnimationTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    Duration lerpDur(Duration a, Duration b) =>
        AppMotionTokens.lerpDuration(a, b, clamped);

    return FluxAnimationTheme(
      instant: lerpDur(instant, other.instant),
      fast: lerpDur(fast, other.fast),
      moderate: lerpDur(moderate, other.moderate),
      slow: lerpDur(slow, other.slow),
      emphasized: lerpDur(emphasized, other.emphasized),
      standardCurve: clamped < 0.5 ? standardCurve : other.standardCurve,
      enterCurve: clamped < 0.5 ? enterCurve : other.enterCurve,
      exitCurve: clamped < 0.5 ? exitCurve : other.exitCurve,
      emphasizedCurve: clamped < 0.5 ? emphasizedCurve : other.emphasizedCurve,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxAnimationTheme &&
        other.instant == instant &&
        other.fast == fast &&
        other.moderate == moderate &&
        other.slow == slow &&
        other.emphasized == emphasized &&
        other.standardCurve == standardCurve &&
        other.enterCurve == enterCurve &&
        other.exitCurve == exitCurve &&
        other.emphasizedCurve == emphasizedCurve;
  }

  @override
  int get hashCode => Object.hash(
        instant,
        fast,
        moderate,
        slow,
        emphasized,
        standardCurve,
        enterCurve,
        exitCurve,
        emphasizedCurve,
      );
}
