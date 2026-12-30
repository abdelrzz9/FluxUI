import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'extensions/index.dart';
import 'flux_theme_data.dart';

/// Configuration for Material You / Dynamic Color token derivation.
@immutable
final class FluxDynamicColorConfig with Diagnosticable {
  const FluxDynamicColorConfig({
    required this.seedColor,
    this.isDark = false,
    this.contrastLevel = 0.0,
    this.tonalSurface = true,
    this.dynamicColor = true,
    this.useMaterial3 = true,
    this.dynamicSchemeVariant = DynamicSchemeVariant.tonalSpot,
  });

  /// Seed color passed to [ColorScheme.fromSeed].
  final Color seedColor;

  /// Whether to generate a dark scheme.
  final bool isDark;

  /// Contrast adjustment in `[-1.0, 1.0]` forwarded to [ColorScheme.fromSeed].
  final double contrastLevel;

  /// Whether to use Material 3 tonal surface container elevation tints.
  final bool tonalSurface;

  /// Enables dynamic color generation when [useMaterial3] is also `true`.
  final bool dynamicColor;

  /// Material 3 flag; dynamic color derivation requires Material 3.
  final bool useMaterial3;

  /// Material 3 tonal palette algorithm variant.
  final DynamicSchemeVariant dynamicSchemeVariant;

  /// Whether dynamic color derivation is currently active.
  bool get isActive => useMaterial3 && dynamicColor;

  Brightness get brightness => isDark ? Brightness.dark : Brightness.light;

  FluxDynamicColorConfig copyWith({
    Color? seedColor,
    bool? isDark,
    double? contrastLevel,
    bool? tonalSurface,
    bool? dynamicColor,
    bool? useMaterial3,
    DynamicSchemeVariant? dynamicSchemeVariant,
  }) {
    return FluxDynamicColorConfig(
      seedColor: seedColor ?? this.seedColor,
      isDark: isDark ?? this.isDark,
      contrastLevel: contrastLevel ?? this.contrastLevel,
      tonalSurface: tonalSurface ?? this.tonalSurface,
      dynamicColor: dynamicColor ?? this.dynamicColor,
      useMaterial3: useMaterial3 ?? this.useMaterial3,
      dynamicSchemeVariant: dynamicSchemeVariant ?? this.dynamicSchemeVariant,
    );
  }

  /// Derives a Material 3 [ColorScheme] from this configuration.
  ColorScheme toColorScheme() {
    return ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
      contrastLevel: contrastLevel.clamp(-1.0, 1.0),
      dynamicSchemeVariant: dynamicSchemeVariant,
    );
  }

  /// Builds a [FluxThemeData] derived from [ColorScheme.fromSeed] when
  /// [isActive] is `true`, ignoring any brand theme color overrides.
  ///
  /// When [isActive] is `false`, returns [fallback] (or standard light/dark
  /// [FluxThemeData]).
  FluxThemeData resolveTheme({
    FluxThemeData? fallback,
    String? fontFamily,
  }) {
    if (!isActive) {
      return fallback ??
          (isDark
              ? FluxThemeData.dark(fontFamily: fontFamily)
              : FluxThemeData.light(fontFamily: fontFamily));
    }

    final scheme = toColorScheme();
    final derivedColors = FluxColorTheme.fromColorScheme(
      scheme,
      tonalSurface: tonalSurface,
    );
    final base = isDark
        ? FluxThemeData.dark(fontFamily: fontFamily)
        : FluxThemeData.light(fontFamily: fontFamily);

    return base.copyWith(
      colors: derivedColors,
      icons: base.icons.copyWith(
        defaultColor: derivedColors.foreground,
        mutedColor: derivedColors.mutedForeground,
      ),
      card: base.card.copyWith(
        backgroundColor: derivedColors.card,
        tonalColor:
            tonalSurface ? scheme.surfaceContainerHigh : derivedColors.muted,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxDynamicColorConfig &&
        other.seedColor == seedColor &&
        other.isDark == isDark &&
        other.contrastLevel == contrastLevel &&
        other.tonalSurface == tonalSurface &&
        other.dynamicColor == dynamicColor &&
        other.useMaterial3 == useMaterial3 &&
        other.dynamicSchemeVariant == dynamicSchemeVariant;
  }

  @override
  int get hashCode => Object.hash(
        seedColor,
        isDark,
        contrastLevel,
        tonalSurface,
        dynamicColor,
        useMaterial3,
        dynamicSchemeVariant,
      );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(ColorProperty('seedColor', seedColor));
    properties.add(FlagProperty('isDark', value: isDark, ifTrue: 'dark'));
    properties.add(DoubleProperty('contrastLevel', contrastLevel));
    properties.add(
      FlagProperty('tonalSurface', value: tonalSurface, ifTrue: 'tonal'),
    );
    properties.add(
      FlagProperty('dynamicColor', value: dynamicColor, ifTrue: 'dynamic'),
    );
    properties.add(
      FlagProperty('useMaterial3', value: useMaterial3, ifTrue: 'm3'),
    );
  }
}
