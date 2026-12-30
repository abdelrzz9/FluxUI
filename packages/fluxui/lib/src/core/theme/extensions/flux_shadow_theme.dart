import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Focused [ThemeExtension] containing elevation and box-shadow tokens.
@immutable
final class FluxShadowTheme extends ThemeExtension<FluxShadowTheme> {
  const FluxShadowTheme({
    required this.none,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
  });

  factory FluxShadowTheme.light() => const FluxShadowTheme(
        none: <BoxShadow>[],
        xs: <BoxShadow>[
          BoxShadow(
            blurRadius: 4,
            offset: Offset(0, 1),
            color: Color(0x0A000000),
          ),
        ],
        sm: <BoxShadow>[
          BoxShadow(
            blurRadius: 12,
            spreadRadius: -4,
            offset: Offset(0, 4),
            color: Color(0x14000000),
          ),
        ],
        md: <BoxShadow>[
          BoxShadow(
            blurRadius: 6,
            spreadRadius: -1,
            offset: Offset(0, 4),
            color: Color(0x1A000000),
          ),
        ],
        lg: <BoxShadow>[
          BoxShadow(
            blurRadius: 15,
            spreadRadius: -3,
            offset: Offset(0, 10),
            color: Color(0x1A000000),
          ),
        ],
        xl: <BoxShadow>[
          BoxShadow(
            blurRadius: 25,
            spreadRadius: -5,
            offset: Offset(0, 20),
            color: Color(0x1F000000),
          ),
        ],
      );

  factory FluxShadowTheme.dark() => const FluxShadowTheme(
        none: <BoxShadow>[],
        xs: <BoxShadow>[
          BoxShadow(
            blurRadius: 4,
            offset: Offset(0, 1),
            color: Color(0x33000000),
          ),
        ],
        sm: <BoxShadow>[
          BoxShadow(
            blurRadius: 12,
            spreadRadius: -4,
            offset: Offset(0, 4),
            color: Color(0x4D000000),
          ),
        ],
        md: <BoxShadow>[
          BoxShadow(
            blurRadius: 8,
            spreadRadius: -1,
            offset: Offset(0, 4),
            color: Color(0x59000000),
          ),
        ],
        lg: <BoxShadow>[
          BoxShadow(
            blurRadius: 18,
            spreadRadius: -3,
            offset: Offset(0, 10),
            color: Color(0x66000000),
          ),
        ],
        xl: <BoxShadow>[
          BoxShadow(
            blurRadius: 28,
            spreadRadius: -5,
            offset: Offset(0, 20),
            color: Color(0x73000000),
          ),
        ],
      );

  final List<BoxShadow> none;
  final List<BoxShadow> xs;
  final List<BoxShadow> sm;
  final List<BoxShadow> md;
  final List<BoxShadow> lg;
  final List<BoxShadow> xl;

  @override
  FluxShadowTheme copyWith({
    List<BoxShadow>? none,
    List<BoxShadow>? xs,
    List<BoxShadow>? sm,
    List<BoxShadow>? md,
    List<BoxShadow>? lg,
    List<BoxShadow>? xl,
  }) {
    return FluxShadowTheme(
      none: none ?? this.none,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
    );
  }

  FluxShadowTheme merge(FluxShadowTheme? other) => other ?? this;

  @override
  FluxShadowTheme lerp(ThemeExtension<FluxShadowTheme>? other, double t) {
    if (other is! FluxShadowTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxShadowTheme(
      none: BoxShadow.lerpList(none, other.none, clamped) ?? none,
      xs: BoxShadow.lerpList(xs, other.xs, clamped) ?? xs,
      sm: BoxShadow.lerpList(sm, other.sm, clamped) ?? sm,
      md: BoxShadow.lerpList(md, other.md, clamped) ?? md,
      lg: BoxShadow.lerpList(lg, other.lg, clamped) ?? lg,
      xl: BoxShadow.lerpList(xl, other.xl, clamped) ?? xl,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxShadowTheme &&
        listEquals(other.none, none) &&
        listEquals(other.xs, xs) &&
        listEquals(other.sm, sm) &&
        listEquals(other.md, md) &&
        listEquals(other.lg, lg) &&
        listEquals(other.xl, xl);
  }

  @override
  int get hashCode => Object.hash(
        Object.hashAll(none),
        Object.hashAll(xs),
        Object.hashAll(sm),
        Object.hashAll(md),
        Object.hashAll(lg),
        Object.hashAll(xl),
      );
}
