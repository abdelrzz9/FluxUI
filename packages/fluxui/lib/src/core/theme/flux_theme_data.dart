import 'package:flutter/material.dart';
import 'package:flutter_ui_tokens/index.dart';

import 'app_theme_tokens.dart';
import 'extensions/index.dart';

/// Composable container that bundles all focused FluxUI [ThemeExtension]s and
/// registers them into a Material [ThemeData].
///
/// Components should read ONLY their specific extension (e.g.
/// `context.fluxColors`, `context.fluxButtonTheme`) rather than looking up this
/// bundle directly.
@immutable
final class FluxThemeData {
  const FluxThemeData({
    required this.colors,
    required this.typography,
    required this.shape,
    required this.spacing,
    required this.shadows,
    required this.animation,
    required this.icons,
    required this.button,
    required this.card,
    required this.input,
    required this.navigation,
    required this.overlay,
    this.isHighContrast = false,
  });

  factory FluxThemeData.light({
    String? fontFamily,
    String? monospaceFontFamily = 'monospace',
  }) {
    return FluxThemeData(
      colors: FluxColorTheme.light(),
      typography: FluxTypographyTheme.regular(
        fontFamily: fontFamily,
        monospaceFontFamily: monospaceFontFamily,
      ),
      shape: FluxShapeTheme.regular(),
      spacing: FluxSpacingTheme.regular(),
      shadows: FluxShadowTheme.light(),
      animation: FluxAnimationTheme.regular(),
      icons: FluxIconTheme.light(),
      button: FluxButtonTheme.regular(),
      card: FluxCardTheme.regular(),
      input: FluxInputTheme.regular(),
      navigation: FluxNavigationTheme.regular(),
      overlay: FluxOverlayTheme.regular(),
    );
  }

  factory FluxThemeData.dark({
    String? fontFamily,
    String? monospaceFontFamily = 'monospace',
  }) {
    return FluxThemeData(
      colors: FluxColorTheme.dark(),
      typography: FluxTypographyTheme.regular(
        fontFamily: fontFamily,
        monospaceFontFamily: monospaceFontFamily,
      ),
      shape: FluxShapeTheme.regular(),
      spacing: FluxSpacingTheme.regular(),
      shadows: FluxShadowTheme.dark(),
      animation: FluxAnimationTheme.regular(),
      icons: FluxIconTheme.dark(),
      button: FluxButtonTheme.regular(),
      card: FluxCardTheme.regular(),
      input: FluxInputTheme.regular(),
      navigation: FluxNavigationTheme.regular(),
      overlay: FluxOverlayTheme.regular(),
    );
  }

  factory FluxThemeData.fromAppDesignTokens(
    AppDesignTokens tokens, {
    Brightness brightness = Brightness.light,
    String? fontFamily,
  }) {
    return FluxThemeData(
      colors: FluxColorTheme.fromAppColors(
        tokens.colors,
        brightness: brightness,
      ),
      typography: FluxTypographyTheme.fromAppTypography(
        tokens.typography,
        fontFamily: fontFamily,
      ),
      shape: FluxShapeTheme.fromAppRadius(tokens.radius),
      spacing: FluxSpacingTheme.fromAppSpacing(tokens.spacing),
      shadows: brightness == Brightness.dark
          ? FluxShadowTheme.dark()
          : FluxShadowTheme.light(),
      animation: FluxAnimationTheme.fromAppMotion(tokens.motion),
      icons: FluxIconTheme.fromTokens(tokens.sizes, tokens.colors),
      button: FluxButtonTheme.regular(),
      card: FluxCardTheme.regular(),
      input: FluxInputTheme.regular(),
      navigation: FluxNavigationTheme.regular(),
      overlay: FluxOverlayTheme.regular(),
    );
  }

  final FluxColorTheme colors;
  final FluxTypographyTheme typography;
  final FluxShapeTheme shape;
  final FluxSpacingTheme spacing;
  final FluxShadowTheme shadows;
  final FluxAnimationTheme animation;
  final FluxIconTheme icons;
  final FluxButtonTheme button;
  final FluxCardTheme card;
  final FluxInputTheme input;
  final FluxNavigationTheme navigation;
  final FluxOverlayTheme overlay;
  final bool isHighContrast;

  Brightness get brightness => colors.brightness;

  /// All focused [ThemeExtension]s ready for `ThemeData.extensions`.
  List<ThemeExtension<dynamic>> get extensions => <ThemeExtension<dynamic>>[
        colors,
        typography,
        shape,
        spacing,
        shadows,
        animation,
        icons,
        button,
        card,
        input,
        navigation,
        overlay,
      ];

  FluxThemeData copyWith({
    FluxColorTheme? colors,
    FluxTypographyTheme? typography,
    FluxShapeTheme? shape,
    FluxSpacingTheme? spacing,
    FluxShadowTheme? shadows,
    FluxAnimationTheme? animation,
    FluxIconTheme? icons,
    FluxButtonTheme? button,
    FluxCardTheme? card,
    FluxInputTheme? input,
    FluxNavigationTheme? navigation,
    FluxOverlayTheme? overlay,
    bool? isHighContrast,
  }) {
    return FluxThemeData(
      colors: colors ?? this.colors,
      typography: typography ?? this.typography,
      shape: shape ?? this.shape,
      spacing: spacing ?? this.spacing,
      shadows: shadows ?? this.shadows,
      animation: animation ?? this.animation,
      icons: icons ?? this.icons,
      button: button ?? this.button,
      card: card ?? this.card,
      input: input ?? this.input,
      navigation: navigation ?? this.navigation,
      overlay: overlay ?? this.overlay,
      isHighContrast: isHighContrast ?? this.isHighContrast,
    );
  }

  /// Smoothly interpolates between two [FluxThemeData] instances for `t`
  /// clamped to `[0.0, 1.0]`.
  static FluxThemeData lerp(FluxThemeData a, FluxThemeData b, double t) {
    final clamped = t.clamp(0.0, 1.0);
    return FluxThemeData(
      colors: a.colors.lerp(b.colors, clamped),
      typography: a.typography.lerp(b.typography, clamped),
      shape: a.shape.lerp(b.shape, clamped),
      spacing: a.spacing.lerp(b.spacing, clamped),
      shadows: a.shadows.lerp(b.shadows, clamped),
      animation: a.animation.lerp(b.animation, clamped),
      icons: a.icons.lerp(b.icons, clamped),
      button: a.button.lerp(b.button, clamped),
      card: a.card.lerp(b.card, clamped),
      input: a.input.lerp(b.input, clamped),
      navigation: a.navigation.lerp(b.navigation, clamped),
      overlay: a.overlay.lerp(b.overlay, clamped),
      isHighContrast: clamped < 0.5 ? a.isHighContrast : b.isHighContrast,
    );
  }

  /// Builds a Material 3 [ThemeData] containing all FluxUI extensions as well
  /// as the legacy [AppThemeTokens] bridge for backwards compatibility.
  ThemeData toThemeData({
    bool useMaterial3 = true,
    ColorScheme? colorSchemeOverride,
  }) {
    final scheme = colorSchemeOverride ??
        ColorScheme(
          brightness: colors.brightness,
          primary: colors.primary,
          onPrimary: colors.primaryForeground,
          primaryContainer: colors.accent,
          onPrimaryContainer: colors.accentForeground,
          secondary: colors.secondary,
          onSecondary: colors.secondaryForeground,
          secondaryContainer: colors.muted,
          onSecondaryContainer: colors.foreground,
          tertiary: colors.chart4,
          onTertiary: colors.primaryForeground,
          error: colors.destructive,
          onError: colors.destructiveForeground,
          surface: colors.background,
          onSurface: colors.foreground,
          surfaceContainerLow: colors.surface,
          surfaceContainerHigh: colors.muted,
          surfaceContainerHighest: colors.muted,
          onSurfaceVariant: colors.mutedForeground,
          outline: colors.ring,
          outlineVariant: colors.border,
          shadow: colors.shadow,
          scrim: colors.overlay,
          inverseSurface: colors.foreground,
          onInverseSurface: colors.background,
          inversePrimary: colors.accent,
          surfaceTint: colors.primary,
        );

    final textTheme = TextTheme(
      displayLarge: typography.headerXl,
      displayMedium: typography.headerLg,
      displaySmall: typography.headerMd,
      headlineLarge: typography.headerSm,
      headlineMedium: typography.headerXs,
      headlineSmall: typography.paragraphXl,
      titleLarge: typography.paragraphXl,
      titleMedium: typography.paragraphLg,
      titleSmall: typography.labelLg,
      bodyLarge: typography.paragraphMd,
      bodyMedium: typography.paragraphSm,
      bodySmall: typography.paragraphXs,
      labelLarge: typography.labelLg,
      labelMedium: typography.labelMd,
      labelSmall: typography.labelSm,
    ).apply(
      bodyColor: colors.foreground,
      displayColor: colors.foreground,
    );

    final legacyTokens = AppDesignTokens(
      colors: colors.toAppColorTokens(),
      spacing: AppSpacingTokens(
        none: spacing.none,
        xxxs: spacing.xxxs,
        xxs: spacing.xxs,
        xs: spacing.xs,
        sm: spacing.sm,
        md: spacing.md,
        lg: spacing.lg,
        xl: spacing.xl,
        x2l: spacing.x2l,
        x3l: spacing.x3l,
        x4l: spacing.x4l,
        x5l: spacing.x5l,
      ),
      radius: AppRadiusTokens(
        none: shape.none,
        xs: shape.xs,
        sm: shape.sm,
        md: shape.md,
        lg: shape.lg,
        xl: shape.xl,
        pill: shape.pill,
      ),
      sizes: AppSizeTokens.regular.copyWith(
        iconXs: icons.xs,
        iconSm: icons.sm,
        iconMd: icons.md,
        iconLg: icons.lg,
        iconXl: icons.xl,
      ),
      motion: AppMotionTokens(
        instant: animation.instant,
        fast: animation.fast,
        moderate: animation.moderate,
        slow: animation.slow,
        emphasized: animation.emphasized,
      ),
      typography: AppTypographyTokens(
        displayLarge: typography.headerXl,
        displayMedium: typography.headerLg,
        displaySmall: typography.headerMd,
        headlineLarge: typography.headerSm,
        headlineMedium: typography.headerXs,
        headlineSmall: typography.paragraphXl,
        titleLarge: typography.paragraphXl,
        titleMedium: typography.paragraphLg,
        titleSmall: typography.labelLg,
        bodyLarge: typography.paragraphMd,
        bodyMedium: typography.paragraphSm,
        bodySmall: typography.paragraphXs,
        labelLarge: typography.labelLg,
        labelMedium: typography.labelMd,
        labelSmall: typography.labelSm,
      ),
    );

    return ThemeData(
      useMaterial3: useMaterial3,
      brightness: colors.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.background,
      cardColor: colors.card,
      dividerColor: colors.border,
      disabledColor: colors.disabled,
      textTheme: textTheme,
      iconTheme: IconThemeData(color: icons.defaultColor, size: icons.md),
      extensions: [
        ...extensions,
        AppThemeTokens.fromDesignTokens(legacyTokens),
      ],
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxThemeData &&
        other.colors == colors &&
        other.typography == typography &&
        other.shape == shape &&
        other.spacing == spacing &&
        other.shadows == shadows &&
        other.animation == animation &&
        other.icons == icons &&
        other.button == button &&
        other.card == card &&
        other.input == input &&
        other.navigation == navigation &&
        other.overlay == overlay &&
        other.isHighContrast == isHighContrast;
  }

  @override
  int get hashCode => Object.hash(
        colors,
        typography,
        shape,
        spacing,
        shadows,
        animation,
        icons,
        button,
        card,
        input,
        navigation,
        overlay,
        isHighContrast,
      );
}
