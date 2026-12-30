import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for input fields (`FluxTextField`, `FluxSelect`,
/// `FluxSearchField`, `FluxInputOtp`).
@immutable
final class FluxInputTheme extends ThemeExtension<FluxInputTheme> {
  const FluxInputTheme({
    required this.borderRadius,
    required this.borderWidth,
    required this.focusedBorderWidth,
    required this.contentPadding,
    required this.minHeight,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.successBorderColor,
    this.warningBorderColor,
  });

  factory FluxInputTheme.regular() => const FluxInputTheme(
        borderRadius: 8,
        borderWidth: 1,
        focusedBorderWidth: 2,
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        minHeight: 44,
      );

  final double borderRadius;
  final double borderWidth;
  final double focusedBorderWidth;
  final EdgeInsetsGeometry contentPadding;
  final double minHeight;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final Color? successBorderColor;
  final Color? warningBorderColor;

  @override
  FluxInputTheme copyWith({
    double? borderRadius,
    double? borderWidth,
    double? focusedBorderWidth,
    EdgeInsetsGeometry? contentPadding,
    double? minHeight,
    Color? fillColor,
    Color? borderColor,
    Color? focusedBorderColor,
    Color? errorBorderColor,
    Color? successBorderColor,
    Color? warningBorderColor,
  }) {
    return FluxInputTheme(
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      focusedBorderWidth: focusedBorderWidth ?? this.focusedBorderWidth,
      contentPadding: contentPadding ?? this.contentPadding,
      minHeight: minHeight ?? this.minHeight,
      fillColor: fillColor ?? this.fillColor,
      borderColor: borderColor ?? this.borderColor,
      focusedBorderColor: focusedBorderColor ?? this.focusedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      successBorderColor: successBorderColor ?? this.successBorderColor,
      warningBorderColor: warningBorderColor ?? this.warningBorderColor,
    );
  }

  FluxInputTheme merge(FluxInputTheme? other) => other ?? this;

  @override
  FluxInputTheme lerp(ThemeExtension<FluxInputTheme>? other, double t) {
    if (other is! FluxInputTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);

    return FluxInputTheme(
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      borderWidth:
          lerpDouble(borderWidth, other.borderWidth, clamped) ?? borderWidth,
      focusedBorderWidth:
          lerpDouble(focusedBorderWidth, other.focusedBorderWidth, clamped) ??
              focusedBorderWidth,
      contentPadding: EdgeInsetsGeometry.lerp(
            contentPadding,
            other.contentPadding,
            clamped,
          ) ??
          contentPadding,
      minHeight: lerpDouble(minHeight, other.minHeight, clamped) ?? minHeight,
      fillColor: Color.lerp(fillColor, other.fillColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
      focusedBorderColor:
          Color.lerp(focusedBorderColor, other.focusedBorderColor, clamped),
      errorBorderColor:
          Color.lerp(errorBorderColor, other.errorBorderColor, clamped),
      successBorderColor:
          Color.lerp(successBorderColor, other.successBorderColor, clamped),
      warningBorderColor:
          Color.lerp(warningBorderColor, other.warningBorderColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxInputTheme &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.focusedBorderWidth == focusedBorderWidth &&
        other.contentPadding == contentPadding &&
        other.minHeight == minHeight &&
        other.fillColor == fillColor &&
        other.borderColor == borderColor &&
        other.focusedBorderColor == focusedBorderColor &&
        other.errorBorderColor == errorBorderColor &&
        other.successBorderColor == successBorderColor &&
        other.warningBorderColor == warningBorderColor;
  }

  @override
  int get hashCode => Object.hash(
        borderRadius,
        borderWidth,
        focusedBorderWidth,
        contentPadding,
        minHeight,
        fillColor,
        borderColor,
        focusedBorderColor,
        errorBorderColor,
        successBorderColor,
        warningBorderColor,
      );
}
