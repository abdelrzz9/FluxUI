import 'package:flutter/material.dart';
import 'package:flutter_ui_tokens/index.dart';

import 'app_theme_tokens.dart';
import 'extensions/index.dart';
import 'flux_dynamic_color.dart';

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
    this.avatar = const FluxAvatarTheme(
      sizeSm: 32,
      sizeMd: 40,
      sizeLg: 52,
      sizeXl: 68,
      borderWidth: 2,
    ),
    this.checkbox = const FluxCheckboxTheme(
      sizeSm: 16,
      sizeMd: 20,
      sizeLg: 24,
      borderRadius: 5,
      borderWidth: 1.5,
      labelGap: 10,
    ),
    this.dropdownMenu = const FluxDropdownMenuTheme(
      minWidth: 180,
      maxWidth: 320,
      maxHeight: 360,
      borderRadius: 10,
      itemHeight: 36,
      itemPadding: EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 6),
      menuPadding: EdgeInsetsDirectional.all(4),
      elevation: 8,
    ),
    this.inputOtp = const FluxInputOtpTheme(
      slotWidth: 48,
      slotHeight: 52,
      slotGap: 8,
      borderRadius: 10,
      borderWidth: 1.5,
      focusedBorderWidth: 2,
    ),
    this.radio = const FluxRadioTheme(
      sizeSm: 16,
      sizeMd: 20,
      sizeLg: 24,
      borderWidth: 1.75,
      labelGap: 10,
      groupSpacing: 10,
    ),
    this.select = const FluxSelectTheme(
      maxMenuHeight: 280,
      borderRadius: 10,
      chipSpacing: 6,
    ),
    this.slider = const FluxSliderTheme(
      trackHeight: 6,
      thumbSize: 20,
      borderRadius: 999,
    ),
    this.switchTheme = const FluxSwitchTheme(
      trackWidthSm: 32,
      trackHeightSm: 18,
      trackWidthMd: 42,
      trackHeightMd: 24,
      trackWidthLg: 52,
      trackHeightLg: 30,
      thumbPadding: 2,
      labelGap: 10,
    ),
    this.textField = const FluxTextFieldTheme(
      borderRadius: 10,
      borderWidth: 1,
      focusedBorderWidth: 1.75,
      paddingSm: EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 8),
      paddingMd: EdgeInsetsDirectional.symmetric(horizontal: 12, vertical: 11),
      paddingLg: EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: 14),
    ),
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

  /// Builds a Material You / Dynamic Color [FluxThemeData] derived from
  /// [ColorScheme.fromSeed]. Brand theme overrides are disabled when
  /// [config.isActive] is `true`.
  factory FluxThemeData.dynamic(
    FluxDynamicColorConfig config, {
    FluxThemeData? fallback,
    String? fontFamily,
  }) {
    return config.resolveTheme(fallback: fallback, fontFamily: fontFamily);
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
  final FluxAvatarTheme avatar;
  final FluxCheckboxTheme checkbox;
  final FluxDropdownMenuTheme dropdownMenu;
  final FluxInputOtpTheme inputOtp;
  final FluxRadioTheme radio;
  final FluxSelectTheme select;
  final FluxSliderTheme slider;
  final FluxSwitchTheme switchTheme;
  final FluxTextFieldTheme textField;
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
        avatar,
        checkbox,
        dropdownMenu,
        inputOtp,
        radio,
        select,
        slider,
        switchTheme,
        textField,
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
    FluxAvatarTheme? avatar,
    FluxCheckboxTheme? checkbox,
    FluxDropdownMenuTheme? dropdownMenu,
    FluxInputOtpTheme? inputOtp,
    FluxRadioTheme? radio,
    FluxSelectTheme? select,
    FluxSliderTheme? slider,
    FluxSwitchTheme? switchTheme,
    FluxTextFieldTheme? textField,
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
      avatar: avatar ?? this.avatar,
      checkbox: checkbox ?? this.checkbox,
      dropdownMenu: dropdownMenu ?? this.dropdownMenu,
      inputOtp: inputOtp ?? this.inputOtp,
      radio: radio ?? this.radio,
      select: select ?? this.select,
      slider: slider ?? this.slider,
      switchTheme: switchTheme ?? this.switchTheme,
      textField: textField ?? this.textField,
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
      avatar: a.avatar.lerp(b.avatar, clamped),
      checkbox: a.checkbox.lerp(b.checkbox, clamped),
      dropdownMenu: a.dropdownMenu.lerp(b.dropdownMenu, clamped),
      inputOtp: a.inputOtp.lerp(b.inputOtp, clamped),
      radio: a.radio.lerp(b.radio, clamped),
      select: a.select.lerp(b.select, clamped),
      slider: a.slider.lerp(b.slider, clamped),
      switchTheme: a.switchTheme.lerp(b.switchTheme, clamped),
      textField: a.textField.lerp(b.textField, clamped),
      isHighContrast: clamped < 0.5 ? a.isHighContrast : b.isHighContrast,
    );
  }

  /// Builds a Material 3 [ThemeData] containing all FluxUI extensions as well
  /// as the legacy [AppThemeTokens] bridge for backwards compatibility.
  ThemeData toThemeData({
    bool useMaterial3 = true,
    ColorScheme? colorSchemeOverride,
  }) {
    final scheme = colorSchemeOverride ?? colors.toColorScheme();

    final textTheme = typography.toTextTheme(foreground: colors.foreground);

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
        other.avatar == avatar &&
        other.checkbox == checkbox &&
        other.dropdownMenu == dropdownMenu &&
        other.inputOtp == inputOtp &&
        other.radio == radio &&
        other.select == select &&
        other.slider == slider &&
        other.switchTheme == switchTheme &&
        other.textField == textField &&
        other.isHighContrast == isHighContrast;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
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
        avatar,
        checkbox,
        dropdownMenu,
        inputOtp,
        radio,
        select,
        slider,
        switchTheme,
        textField,
        isHighContrast,
      ]);
}
