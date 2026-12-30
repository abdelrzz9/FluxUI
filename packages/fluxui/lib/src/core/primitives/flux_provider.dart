import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../theme/extensions/index.dart';
import '../theme/flux_high_contrast_theme.dart';
import '../theme/flux_theme_data.dart';

/// Responsive breakpoint thresholds exposed by [FluxProvider].
@immutable
final class FluxBreakpoints with Diagnosticable {
  const FluxBreakpoints({
    this.sm = 640,
    this.md = 768,
    this.lg = 1024,
    this.xl = 1280,
    this.x2l = 1536,
  });

  static const FluxBreakpoints regular = FluxBreakpoints();

  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double x2l;

  FluxBreakpoints copyWith({
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? x2l,
  }) {
    return FluxBreakpoints(
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      x2l: x2l ?? this.x2l,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxBreakpoints &&
        other.sm == sm &&
        other.md == md &&
        other.lg == lg &&
        other.xl == xl &&
        other.x2l == x2l;
  }

  @override
  int get hashCode => Object.hash(sm, md, lg, xl, x2l);
}

/// Inherited configuration scope provided by [FluxProvider].
class _FluxProviderScope extends InheritedWidget {
  const _FluxProviderScope({
    required this.theme,
    required this.breakpoints,
    required this.locale,
    required this.textDirection,
    required super.child,
  });

  final FluxThemeData theme;
  final FluxBreakpoints breakpoints;
  final Locale? locale;
  final TextDirection textDirection;

  @override
  bool updateShouldNotify(covariant _FluxProviderScope oldWidget) {
    return theme != oldWidget.theme ||
        breakpoints != oldWidget.breakpoints ||
        locale != oldWidget.locale ||
        textDirection != oldWidget.textDirection;
  }
}

/// Root widget that provides [FluxThemeData], focused [ThemeExtension]s,
/// [Directionality], [Locale], and responsive [FluxBreakpoints] to its subtree.
///
/// Works seamlessly either wrapping a [MaterialApp] (or inside
/// `MaterialApp.builder`) or wrapping any local subtree with theme overrides.
class FluxProvider extends StatelessWidget {
  const FluxProvider({
    super.key,
    required this.child,
    this.theme,
    this.brightness,
    this.locale,
    this.textDirection,
    this.breakpoints = FluxBreakpoints.regular,
    this.mediaQueryData,
    this.useMaterial3 = true,
    this.respectHighContrast = true,
    this.colorTheme,
    this.typographyTheme,
    this.shapeTheme,
    this.spacingTheme,
    this.shadowTheme,
    this.animationTheme,
    this.iconTheme,
    this.buttonTheme,
    this.cardTheme,
    this.inputTheme,
    this.navigationTheme,
    this.overlayTheme,
  });

  static const Set<String> _rtlLanguageCodes = <String>{
    'ar',
    'fa',
    'he',
    'ps',
    'sd',
    'ug',
    'ur',
    'yi',
  };

  /// The subtree receiving FluxUI theme extensions and configuration.
  final Widget child;

  /// Base [FluxThemeData]. When omitted, inherits from an ancestor
  /// [FluxProvider] or constructs light/dark defaults from [brightness].
  final FluxThemeData? theme;

  /// Optional brightness override (`Brightness.light` or `Brightness.dark`).
  final Brightness? brightness;

  /// Optional locale used to automatically determine RTL/LTR [Directionality].
  final Locale? locale;

  /// Optional explicit [TextDirection] override.
  final TextDirection? textDirection;

  /// Responsive breakpoint thresholds available via `FluxProvider.breakpointsOf`.
  final FluxBreakpoints breakpoints;

  /// Optional [MediaQueryData] transform for responsive overrides/testing.
  final MediaQueryData Function(MediaQueryData data)? mediaQueryData;

  /// Whether generated [ThemeData] enables Material 3.
  final bool useMaterial3;

  /// Whether to automatically switch to [FluxHighContrastTheme] when
  /// `MediaQuery.maybeHighContrastOf(context)` is `true`.
  final bool respectHighContrast;

  final FluxColorTheme? colorTheme;
  final FluxTypographyTheme? typographyTheme;
  final FluxShapeTheme? shapeTheme;
  final FluxSpacingTheme? spacingTheme;
  final FluxShadowTheme? shadowTheme;
  final FluxAnimationTheme? animationTheme;
  final FluxIconTheme? iconTheme;
  final FluxButtonTheme? buttonTheme;
  final FluxCardTheme? cardTheme;
  final FluxInputTheme? inputTheme;
  final FluxNavigationTheme? navigationTheme;
  final FluxOverlayTheme? overlayTheme;

  /// Returns the nearest [FluxThemeData] from an ancestor [FluxProvider], or
  /// null if none exists.
  static FluxThemeData? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_FluxProviderScope>()
        ?.theme;
  }

  /// Returns the nearest [FluxThemeData], falling back to light/dark defaults.
  static FluxThemeData of(BuildContext context) {
    final found = maybeOf(context);
    if (found != null) {
      return found;
    }
    final platformBrightness =
        MediaQuery.maybePlatformBrightnessOf(context) ?? Brightness.light;
    return platformBrightness == Brightness.dark
        ? FluxThemeData.dark()
        : FluxThemeData.light();
  }

  /// Returns the nearest [FluxBreakpoints].
  static FluxBreakpoints breakpointsOf(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<_FluxProviderScope>()
            ?.breakpoints ??
        FluxBreakpoints.regular;
  }

  /// Determines [TextDirection] for a given [Locale].
  static TextDirection directionForLocale(Locale? locale) {
    if (locale == null) {
      return TextDirection.ltr;
    }
    return _rtlLanguageCodes.contains(locale.languageCode.toLowerCase())
        ? TextDirection.rtl
        : TextDirection.ltr;
  }

  FluxProvider copyWith({
    Key? key,
    Widget? child,
    FluxThemeData? theme,
    Brightness? brightness,
    Locale? locale,
    TextDirection? textDirection,
    FluxBreakpoints? breakpoints,
    MediaQueryData Function(MediaQueryData data)? mediaQueryData,
    bool? useMaterial3,
    FluxColorTheme? colorTheme,
    FluxTypographyTheme? typographyTheme,
    FluxShapeTheme? shapeTheme,
    FluxSpacingTheme? spacingTheme,
    FluxShadowTheme? shadowTheme,
    FluxAnimationTheme? animationTheme,
    FluxIconTheme? iconTheme,
    FluxButtonTheme? buttonTheme,
    FluxCardTheme? cardTheme,
    FluxInputTheme? inputTheme,
    FluxNavigationTheme? navigationTheme,
    FluxOverlayTheme? overlayTheme,
  }) {
    return FluxProvider(
      key: key ?? this.key,
      theme: theme ?? this.theme,
      brightness: brightness ?? this.brightness,
      locale: locale ?? this.locale,
      textDirection: textDirection ?? this.textDirection,
      breakpoints: breakpoints ?? this.breakpoints,
      mediaQueryData: mediaQueryData ?? this.mediaQueryData,
      useMaterial3: useMaterial3 ?? this.useMaterial3,
      colorTheme: colorTheme ?? this.colorTheme,
      typographyTheme: typographyTheme ?? this.typographyTheme,
      shapeTheme: shapeTheme ?? this.shapeTheme,
      spacingTheme: spacingTheme ?? this.spacingTheme,
      shadowTheme: shadowTheme ?? this.shadowTheme,
      animationTheme: animationTheme ?? this.animationTheme,
      iconTheme: iconTheme ?? this.iconTheme,
      buttonTheme: buttonTheme ?? this.buttonTheme,
      cardTheme: cardTheme ?? this.cardTheme,
      inputTheme: inputTheme ?? this.inputTheme,
      navigationTheme: navigationTheme ?? this.navigationTheme,
      overlayTheme: overlayTheme ?? this.overlayTheme,
      child: child ?? this.child,
    );
  }

  FluxThemeData _resolveTheme(BuildContext context) {
    final parentScope =
        context.dependOnInheritedWidgetOfExactType<_FluxProviderScope>();
    final effectiveBrightness = brightness ??
        theme?.brightness ??
        parentScope?.theme.brightness ??
        MediaQuery.maybePlatformBrightnessOf(context) ??
        Brightness.light;

    final wantsHighContrast = respectHighContrast &&
        (MediaQuery.maybeHighContrastOf(context) ?? false);

    FluxThemeData resolved;
    if (wantsHighContrast && theme == null) {
      resolved = effectiveBrightness == Brightness.dark
          ? FluxHighContrastTheme.dark()
          : FluxHighContrastTheme.light();
    } else if (theme != null) {
      resolved = theme!;
    } else if (parentScope != null && brightness == null) {
      resolved = parentScope.theme;
    } else {
      resolved = effectiveBrightness == Brightness.dark
          ? FluxThemeData.dark()
          : FluxThemeData.light();
    }

    if (brightness != null && resolved.brightness != brightness) {
      final targetBase = brightness == Brightness.dark
          ? FluxThemeData.dark()
          : FluxThemeData.light();
      resolved = resolved.copyWith(
        colors: targetBase.colors,
        shadows: targetBase.shadows,
        icons: targetBase.icons,
      );
    }

    return resolved.copyWith(
      colors: colorTheme,
      typography: typographyTheme,
      shape: shapeTheme,
      spacing: spacingTheme,
      shadows: shadowTheme,
      animation: animationTheme,
      icons: iconTheme,
      button: buttonTheme,
      card: cardTheme,
      input: inputTheme,
      navigation: navigationTheme,
      overlay: overlayTheme,
    );
  }

  @override
  Widget build(BuildContext context) {
    final resolvedTheme = _resolveTheme(context);
    final resolvedDirection = textDirection ??
        (locale != null
            ? directionForLocale(locale)
            : Directionality.maybeOf(context) ?? TextDirection.ltr);

    final themeData = resolvedTheme.toThemeData(useMaterial3: useMaterial3);

    Widget result = Theme(
      data: themeData,
      child: Directionality(
        textDirection: resolvedDirection,
        child: child,
      ),
    );

    if (mediaQueryData != null) {
      final existing = MediaQuery.maybeOf(context) ?? const MediaQueryData();
      result = MediaQuery(
        data: mediaQueryData!(existing),
        child: result,
      );
    }

    return _FluxProviderScope(
      theme: resolvedTheme,
      breakpoints: breakpoints,
      locale: locale,
      textDirection: resolvedDirection,
      child: result,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      EnumProperty<Brightness?>('brightness', brightness, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<Locale?>('locale', locale, defaultValue: null),
    );
    properties.add(
      EnumProperty<TextDirection?>(
        'textDirection',
        textDirection,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<FluxBreakpoints>('breakpoints', breakpoints),
    );
  }
}
