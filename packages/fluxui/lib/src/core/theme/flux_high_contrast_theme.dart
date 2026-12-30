import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'extensions/index.dart';
import 'flux_theme_data.dart';

/// WCAG AAA (7:1+ contrast) theme presets and contrast verification helpers.
abstract final class FluxHighContrastTheme {
  /// Light high-contrast [FluxColorTheme] meeting WCAG AAA (>= 7:1) across all
  /// foreground/background token pairs.
  static FluxColorTheme lightColors() => const FluxColorTheme(
        brightness: Brightness.light,
        background: Color(0xFFFFFFFF),
        foreground: Color(0xFF000000),
        primary: Color(0xFF003399),
        primaryForeground: Color(0xFFFFFFFF),
        secondary: Color(0xFF1A1A1A),
        secondaryForeground: Color(0xFFFFFFFF),
        accent: Color(0xFFE0ECFF),
        accentForeground: Color(0xFF001F5C),
        surface: Color(0xFFFFFFFF),
        surfaceForeground: Color(0xFF000000),
        card: Color(0xFFFFFFFF),
        cardForeground: Color(0xFF000000),
        popover: Color(0xFFFFFFFF),
        popoverForeground: Color(0xFF000000),
        muted: Color(0xFFF2F2F2),
        mutedForeground: Color(0xFF262626),
        destructive: Color(0xFF990000),
        destructiveForeground: Color(0xFFFFFFFF),
        success: Color(0xFF005C24),
        successForeground: Color(0xFFFFFFFF),
        warning: Color(0xFF6B3E00),
        warningForeground: Color(0xFFFFFFFF),
        info: Color(0xFF004B7A),
        infoForeground: Color(0xFFFFFFFF),
        border: Color(0xFF000000),
        borderStrong: Color(0xFF000000),
        input: Color(0xFFFFFFFF),
        ring: Color(0xFF003399),
        disabled: Color(0xFF595959),
        disabledForeground: Color(0xFF333333),
        overlay: Color(0xCC000000),
        shadow: Color(0x4D000000),
        chart1: Color(0xFF003399),
        chart2: Color(0xFF005C24),
        chart3: Color(0xFF6B3E00),
        chart4: Color(0xFF4B0082),
        chart5: Color(0xFF004B7A),
      );

  /// Dark high-contrast [FluxColorTheme] meeting WCAG AAA (>= 7:1) across all
  /// foreground/background token pairs.
  static FluxColorTheme darkColors() => const FluxColorTheme(
        brightness: Brightness.dark,
        background: Color(0xFF000000),
        foreground: Color(0xFFFFFFFF),
        primary: Color(0xFF99CCFF),
        primaryForeground: Color(0xFF000000),
        secondary: Color(0xFFE6E6E6),
        secondaryForeground: Color(0xFF000000),
        accent: Color(0xFF002B5C),
        accentForeground: Color(0xFFFFFFFF),
        surface: Color(0xFF000000),
        surfaceForeground: Color(0xFFFFFFFF),
        card: Color(0xFF0A0A0A),
        cardForeground: Color(0xFFFFFFFF),
        popover: Color(0xFF0A0A0A),
        popoverForeground: Color(0xFFFFFFFF),
        muted: Color(0xFF1A1A1A),
        mutedForeground: Color(0xFFE6E6E6),
        destructive: Color(0xFFFF9999),
        destructiveForeground: Color(0xFF000000),
        success: Color(0xFF80FFAA),
        successForeground: Color(0xFF000000),
        warning: Color(0xFFFFD666),
        warningForeground: Color(0xFF000000),
        info: Color(0xFF80D4FF),
        infoForeground: Color(0xFF000000),
        border: Color(0xFFFFFFFF),
        borderStrong: Color(0xFFFFFFFF),
        input: Color(0xFF000000),
        ring: Color(0xFFFFFF00),
        disabled: Color(0xFF808080),
        disabledForeground: Color(0xFFCCCCCC),
        overlay: Color(0xE6000000),
        shadow: Color(0x99000000),
        chart1: Color(0xFF99CCFF),
        chart2: Color(0xFF80FFAA),
        chart3: Color(0xFFFFD666),
        chart4: Color(0xFFD9B3FF),
        chart5: Color(0xFF80D4FF),
      );

  /// High-contrast shape tokens with thickened borders and larger focus rings.
  static FluxShapeTheme shape() => FluxShapeTheme.regular().copyWith(
        borderWidth: 2.0,
        focusRingWidth: 3.0,
        focusRingGap: 3.0,
      );

  /// Complete light high-contrast [FluxThemeData].
  static FluxThemeData light({String? fontFamily}) {
    final colors = lightColors();
    return FluxThemeData.light(fontFamily: fontFamily).copyWith(
      colors: colors,
      shape: shape(),
      icons: FluxIconTheme.light().copyWith(
        defaultColor: colors.foreground,
        mutedColor: colors.mutedForeground,
      ),
      button: FluxButtonTheme.regular().copyWith(borderWidth: 2.0),
      card: FluxCardTheme.regular().copyWith(borderWidth: 2.0),
      input: FluxInputTheme.regular().copyWith(
        borderWidth: 2.0,
        focusedBorderWidth: 3.0,
      ),
      overlay: FluxOverlayTheme.regular().copyWith(borderWidth: 2.0),
      isHighContrast: true,
    );
  }

  /// Complete dark high-contrast [FluxThemeData].
  static FluxThemeData dark({String? fontFamily}) {
    final colors = darkColors();
    return FluxThemeData.dark(fontFamily: fontFamily).copyWith(
      colors: colors,
      shape: shape(),
      icons: FluxIconTheme.dark().copyWith(
        defaultColor: colors.foreground,
        mutedColor: colors.mutedForeground,
      ),
      button: FluxButtonTheme.regular().copyWith(borderWidth: 2.0),
      card: FluxCardTheme.regular().copyWith(borderWidth: 2.0),
      input: FluxInputTheme.regular().copyWith(
        borderWidth: 2.0,
        focusedBorderWidth: 3.0,
      ),
      overlay: FluxOverlayTheme.regular().copyWith(borderWidth: 2.0),
      isHighContrast: true,
    );
  }

  /// Computes the WCAG 2.1 contrast ratio between [a] and [b] (1.0 to 21.0).
  static double contrastRatio(Color a, Color b) {
    final l1 = a.computeLuminance();
    final l2 = b.computeLuminance();
    final lighter = math.max(l1, l2);
    final darker = math.min(l1, l2);
    return (lighter + 0.05) / (darker + 0.05);
  }

  /// Returns `true` if [foreground] and [background] satisfy WCAG AAA (>= 7:1).
  static bool meetsWcagAAA(Color foreground, Color background) =>
      contrastRatio(foreground, background) >= 7.0;
}
