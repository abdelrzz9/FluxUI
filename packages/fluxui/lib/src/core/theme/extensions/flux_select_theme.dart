import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxSelect`.
@immutable
final class FluxSelectTheme extends ThemeExtension<FluxSelectTheme> {
  const FluxSelectTheme({
    required this.maxMenuHeight,
    required this.borderRadius,
    required this.chipSpacing,
    this.chipBackgroundColor,
    this.chipForegroundColor,
  });

  factory FluxSelectTheme.regular() => const FluxSelectTheme(
        maxMenuHeight: 280,
        borderRadius: 10,
        chipSpacing: 6,
      );

  final double maxMenuHeight;
  final double borderRadius;
  final double chipSpacing;
  final Color? chipBackgroundColor;
  final Color? chipForegroundColor;

  @override
  FluxSelectTheme copyWith({
    double? maxMenuHeight,
    double? borderRadius,
    double? chipSpacing,
    Color? chipBackgroundColor,
    Color? chipForegroundColor,
  }) {
    return FluxSelectTheme(
      maxMenuHeight: maxMenuHeight ?? this.maxMenuHeight,
      borderRadius: borderRadius ?? this.borderRadius,
      chipSpacing: chipSpacing ?? this.chipSpacing,
      chipBackgroundColor: chipBackgroundColor ?? this.chipBackgroundColor,
      chipForegroundColor: chipForegroundColor ?? this.chipForegroundColor,
    );
  }

  FluxSelectTheme merge(FluxSelectTheme? other) => other ?? this;

  @override
  FluxSelectTheme lerp(ThemeExtension<FluxSelectTheme>? other, double t) {
    if (other is! FluxSelectTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxSelectTheme(
      maxMenuHeight: lerpDouble(maxMenuHeight, other.maxMenuHeight, clamped) ??
          maxMenuHeight,
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      chipSpacing:
          lerpDouble(chipSpacing, other.chipSpacing, clamped) ?? chipSpacing,
      chipBackgroundColor:
          Color.lerp(chipBackgroundColor, other.chipBackgroundColor, clamped),
      chipForegroundColor:
          Color.lerp(chipForegroundColor, other.chipForegroundColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxSelectTheme &&
        other.maxMenuHeight == maxMenuHeight &&
        other.borderRadius == borderRadius &&
        other.chipSpacing == chipSpacing &&
        other.chipBackgroundColor == chipBackgroundColor &&
        other.chipForegroundColor == chipForegroundColor;
  }

  @override
  int get hashCode => Object.hash(
        maxMenuHeight,
        borderRadius,
        chipSpacing,
        chipBackgroundColor,
        chipForegroundColor,
      );
}
