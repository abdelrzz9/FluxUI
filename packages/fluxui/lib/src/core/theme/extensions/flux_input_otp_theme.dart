import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxInputOtp`.
@immutable
final class FluxInputOtpTheme extends ThemeExtension<FluxInputOtpTheme> {
  const FluxInputOtpTheme({
    required this.slotWidth,
    required this.slotHeight,
    required this.slotGap,
    required this.borderRadius,
    required this.borderWidth,
    required this.focusedBorderWidth,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.textColor,
  });

  factory FluxInputOtpTheme.regular() => const FluxInputOtpTheme(
        slotWidth: 48,
        slotHeight: 52,
        slotGap: 8,
        borderRadius: 10,
        borderWidth: 1.5,
        focusedBorderWidth: 2,
      );

  final double slotWidth;
  final double slotHeight;
  final double slotGap;
  final double borderRadius;
  final double borderWidth;
  final double focusedBorderWidth;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final Color? textColor;

  @override
  FluxInputOtpTheme copyWith({
    double? slotWidth,
    double? slotHeight,
    double? slotGap,
    double? borderRadius,
    double? borderWidth,
    double? focusedBorderWidth,
    Color? fillColor,
    Color? borderColor,
    Color? focusedBorderColor,
    Color? errorBorderColor,
    Color? textColor,
  }) {
    return FluxInputOtpTheme(
      slotWidth: slotWidth ?? this.slotWidth,
      slotHeight: slotHeight ?? this.slotHeight,
      slotGap: slotGap ?? this.slotGap,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      focusedBorderWidth: focusedBorderWidth ?? this.focusedBorderWidth,
      fillColor: fillColor ?? this.fillColor,
      borderColor: borderColor ?? this.borderColor,
      focusedBorderColor: focusedBorderColor ?? this.focusedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      textColor: textColor ?? this.textColor,
    );
  }

  FluxInputOtpTheme merge(FluxInputOtpTheme? other) => other ?? this;

  @override
  FluxInputOtpTheme lerp(ThemeExtension<FluxInputOtpTheme>? other, double t) {
    if (other is! FluxInputOtpTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxInputOtpTheme(
      slotWidth: lerpDouble(slotWidth, other.slotWidth, clamped) ?? slotWidth,
      slotHeight:
          lerpDouble(slotHeight, other.slotHeight, clamped) ?? slotHeight,
      slotGap: lerpDouble(slotGap, other.slotGap, clamped) ?? slotGap,
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      borderWidth:
          lerpDouble(borderWidth, other.borderWidth, clamped) ?? borderWidth,
      focusedBorderWidth:
          lerpDouble(focusedBorderWidth, other.focusedBorderWidth, clamped) ??
              focusedBorderWidth,
      fillColor: Color.lerp(fillColor, other.fillColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
      focusedBorderColor:
          Color.lerp(focusedBorderColor, other.focusedBorderColor, clamped),
      errorBorderColor:
          Color.lerp(errorBorderColor, other.errorBorderColor, clamped),
      textColor: Color.lerp(textColor, other.textColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxInputOtpTheme &&
        other.slotWidth == slotWidth &&
        other.slotHeight == slotHeight &&
        other.slotGap == slotGap &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.focusedBorderWidth == focusedBorderWidth &&
        other.fillColor == fillColor &&
        other.borderColor == borderColor &&
        other.focusedBorderColor == focusedBorderColor &&
        other.errorBorderColor == errorBorderColor &&
        other.textColor == textColor;
  }

  @override
  int get hashCode => Object.hash(
        slotWidth,
        slotHeight,
        slotGap,
        borderRadius,
        borderWidth,
        focusedBorderWidth,
        fillColor,
        borderColor,
        focusedBorderColor,
        errorBorderColor,
        textColor,
      );
}
