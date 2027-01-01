import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxTextField`.
@immutable
final class FluxTextFieldTheme extends ThemeExtension<FluxTextFieldTheme> {
  const FluxTextFieldTheme({
    required this.borderRadius,
    required this.borderWidth,
    required this.focusedBorderWidth,
    required this.paddingSm,
    required this.paddingMd,
    required this.paddingLg,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorColor,
    this.successColor,
    this.warningColor,
  });

  factory FluxTextFieldTheme.regular() => const FluxTextFieldTheme(
        borderRadius: 10,
        borderWidth: 1,
        focusedBorderWidth: 1.75,
        paddingSm: EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 8),
        paddingMd:
            EdgeInsetsDirectional.symmetric(horizontal: 12, vertical: 11),
        paddingLg:
            EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: 14),
      );

  final double borderRadius;
  final double borderWidth;
  final double focusedBorderWidth;
  final EdgeInsetsGeometry paddingSm;
  final EdgeInsetsGeometry paddingMd;
  final EdgeInsetsGeometry paddingLg;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorColor;
  final Color? successColor;
  final Color? warningColor;

  @override
  FluxTextFieldTheme copyWith({
    double? borderRadius,
    double? borderWidth,
    double? focusedBorderWidth,
    EdgeInsetsGeometry? paddingSm,
    EdgeInsetsGeometry? paddingMd,
    EdgeInsetsGeometry? paddingLg,
    Color? fillColor,
    Color? borderColor,
    Color? focusedBorderColor,
    Color? errorColor,
    Color? successColor,
    Color? warningColor,
  }) {
    return FluxTextFieldTheme(
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      focusedBorderWidth: focusedBorderWidth ?? this.focusedBorderWidth,
      paddingSm: paddingSm ?? this.paddingSm,
      paddingMd: paddingMd ?? this.paddingMd,
      paddingLg: paddingLg ?? this.paddingLg,
      fillColor: fillColor ?? this.fillColor,
      borderColor: borderColor ?? this.borderColor,
      focusedBorderColor: focusedBorderColor ?? this.focusedBorderColor,
      errorColor: errorColor ?? this.errorColor,
      successColor: successColor ?? this.successColor,
      warningColor: warningColor ?? this.warningColor,
    );
  }

  FluxTextFieldTheme merge(FluxTextFieldTheme? other) => other ?? this;

  @override
  FluxTextFieldTheme lerp(ThemeExtension<FluxTextFieldTheme>? other, double t) {
    if (other is! FluxTextFieldTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxTextFieldTheme(
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      borderWidth:
          lerpDouble(borderWidth, other.borderWidth, clamped) ?? borderWidth,
      focusedBorderWidth:
          lerpDouble(focusedBorderWidth, other.focusedBorderWidth, clamped) ??
              focusedBorderWidth,
      paddingSm: EdgeInsetsGeometry.lerp(paddingSm, other.paddingSm, clamped) ??
          paddingSm,
      paddingMd: EdgeInsetsGeometry.lerp(paddingMd, other.paddingMd, clamped) ??
          paddingMd,
      paddingLg: EdgeInsetsGeometry.lerp(paddingLg, other.paddingLg, clamped) ??
          paddingLg,
      fillColor: Color.lerp(fillColor, other.fillColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
      focusedBorderColor:
          Color.lerp(focusedBorderColor, other.focusedBorderColor, clamped),
      errorColor: Color.lerp(errorColor, other.errorColor, clamped),
      successColor: Color.lerp(successColor, other.successColor, clamped),
      warningColor: Color.lerp(warningColor, other.warningColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxTextFieldTheme &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.focusedBorderWidth == focusedBorderWidth &&
        other.paddingSm == paddingSm &&
        other.paddingMd == paddingMd &&
        other.paddingLg == paddingLg &&
        other.fillColor == fillColor &&
        other.borderColor == borderColor &&
        other.focusedBorderColor == focusedBorderColor &&
        other.errorColor == errorColor &&
        other.successColor == successColor &&
        other.warningColor == warningColor;
  }

  @override
  int get hashCode => Object.hash(
        borderRadius,
        borderWidth,
        focusedBorderWidth,
        paddingSm,
        paddingMd,
        paddingLg,
        fillColor,
        borderColor,
        focusedBorderColor,
        errorColor,
        successColor,
        warningColor,
      );
}
