import 'package:flutter/material.dart';
import 'package:flutter_ui_tokens/index.dart';

/// Focused [ThemeExtension] containing all semantic, surface, status, border,
/// and chart color tokens for FluxUI.
@immutable
final class FluxColorTheme extends ThemeExtension<FluxColorTheme> {
  const FluxColorTheme({
    required this.brightness,
    required this.background,
    required this.foreground,
    required this.primary,
    required this.primaryForeground,
    required this.secondary,
    required this.secondaryForeground,
    required this.accent,
    required this.accentForeground,
    required this.surface,
    required this.surfaceForeground,
    required this.card,
    required this.cardForeground,
    required this.popover,
    required this.popoverForeground,
    required this.muted,
    required this.mutedForeground,
    required this.destructive,
    required this.destructiveForeground,
    required this.success,
    required this.successForeground,
    required this.warning,
    required this.warningForeground,
    required this.info,
    required this.infoForeground,
    required this.border,
    required this.borderStrong,
    required this.input,
    required this.ring,
    required this.disabled,
    required this.disabledForeground,
    required this.overlay,
    required this.shadow,
    required this.chart1,
    required this.chart2,
    required this.chart3,
    required this.chart4,
    required this.chart5,
  });

  /// Default light palette aligned with FluxUI's primary brand tokens.
  factory FluxColorTheme.light() => const FluxColorTheme(
        brightness: Brightness.light,
        background: Color(0xFFF8FAFC),
        foreground: Color(0xFF0F172A),
        primary: Color(0xFF2563EB),
        primaryForeground: Color(0xFFFFFFFF),
        secondary: Color(0xFF334155),
        secondaryForeground: Color(0xFFFFFFFF),
        accent: Color(0xFFDCE7FF),
        accentForeground: Color(0xFF102A66),
        surface: Color(0xFFFFFFFF),
        surfaceForeground: Color(0xFF0F172A),
        card: Color(0xFFFFFFFF),
        cardForeground: Color(0xFF0F172A),
        popover: Color(0xFFFFFFFF),
        popoverForeground: Color(0xFF0F172A),
        muted: Color(0xFFF1F5F9),
        mutedForeground: Color(0xFF475569),
        destructive: Color(0xFFDC2626),
        destructiveForeground: Color(0xFFFFFFFF),
        success: Color(0xFF16A34A),
        successForeground: Color(0xFFFFFFFF),
        warning: Color(0xFFD97706),
        warningForeground: Color(0xFFFFFFFF),
        info: Color(0xFF0284C7),
        infoForeground: Color(0xFFFFFFFF),
        border: Color(0xFFE2E8F0),
        borderStrong: Color(0xFFCBD5E1),
        input: Color(0xFFFFFFFF),
        ring: Color(0xFF2563EB),
        disabled: Color(0xFF94A3B8),
        disabledForeground: Color(0xFFCBD5E1),
        overlay: Color(0x660F172A),
        shadow: Color(0x1A0F172A),
        chart1: Color(0xFF2563EB),
        chart2: Color(0xFF16A34A),
        chart3: Color(0xFFD97706),
        chart4: Color(0xFF7C3AED),
        chart5: Color(0xFF0284C7),
      );

  /// Default dark palette aligned with FluxUI's primary brand tokens.
  factory FluxColorTheme.dark() => const FluxColorTheme(
        brightness: Brightness.dark,
        background: Color(0xFF020617),
        foreground: Color(0xFFF8FAFC),
        primary: Color(0xFF60A5FA),
        primaryForeground: Color(0xFF0F172A),
        secondary: Color(0xFFCBD5E1),
        secondaryForeground: Color(0xFF0F172A),
        accent: Color(0xFF1E3A8A),
        accentForeground: Color(0xFFDBEAFE),
        surface: Color(0xFF0F172A),
        surfaceForeground: Color(0xFFF8FAFC),
        card: Color(0xFF0F172A),
        cardForeground: Color(0xFFF8FAFC),
        popover: Color(0xFF0F172A),
        popoverForeground: Color(0xFFF8FAFC),
        muted: Color(0xFF111827),
        mutedForeground: Color(0xFF94A3B8),
        destructive: Color(0xFFF87171),
        destructiveForeground: Color(0xFF020617),
        success: Color(0xFF4ADE80),
        successForeground: Color(0xFF020617),
        warning: Color(0xFFF59E0B),
        warningForeground: Color(0xFF020617),
        info: Color(0xFF38BDF8),
        infoForeground: Color(0xFF020617),
        border: Color(0xFF1E293B),
        borderStrong: Color(0xFF334155),
        input: Color(0xFF0F172A),
        ring: Color(0xFF60A5FA),
        disabled: Color(0xFF334155),
        disabledForeground: Color(0xFF64748B),
        overlay: Color(0x99020617),
        shadow: Color(0x66000000),
        chart1: Color(0xFF60A5FA),
        chart2: Color(0xFF4ADE80),
        chart3: Color(0xFFF59E0B),
        chart4: Color(0xFFA78BFA),
        chart5: Color(0xFF38BDF8),
      );

  /// Creates a [FluxColorTheme] from a Material 3 [ColorScheme].
  ///
  /// When [tonalSurface] is `true`, [card] and [popover] use the Material 3
  /// tonal surface container roles.
  factory FluxColorTheme.fromColorScheme(
    ColorScheme scheme, {
    bool tonalSurface = false,
  }) {
    final isDark = scheme.brightness == Brightness.dark;
    final base = isDark ? FluxColorTheme.dark() : FluxColorTheme.light();
    final surfaceColor = scheme.surfaceContainerLow;
    final cardColor =
        tonalSurface ? scheme.surfaceContainer : scheme.surfaceContainerLow;
    final popoverColor =
        tonalSurface ? scheme.surfaceContainerHigh : scheme.surfaceContainerLow;

    return FluxColorTheme(
      brightness: scheme.brightness,
      background: scheme.surface,
      foreground: scheme.onSurface,
      primary: scheme.primary,
      primaryForeground: scheme.onPrimary,
      secondary: scheme.secondary,
      secondaryForeground: scheme.onSecondary,
      accent: scheme.primaryContainer,
      accentForeground: scheme.onPrimaryContainer,
      surface: surfaceColor,
      surfaceForeground: scheme.onSurface,
      card: cardColor,
      cardForeground: scheme.onSurface,
      popover: popoverColor,
      popoverForeground: scheme.onSurface,
      muted: scheme.surfaceContainerHigh,
      mutedForeground: scheme.onSurfaceVariant,
      destructive: scheme.error,
      destructiveForeground: scheme.onError,
      success: base.success,
      successForeground: base.successForeground,
      warning: base.warning,
      warningForeground: base.warningForeground,
      info: scheme.tertiary,
      infoForeground: scheme.onTertiary,
      border: scheme.outlineVariant,
      borderStrong: scheme.outline,
      input: surfaceColor,
      ring: scheme.outline,
      disabled: scheme.onSurface.withValues(alpha: 0.38),
      disabledForeground: scheme.onSurface.withValues(alpha: 0.38),
      overlay: scheme.scrim,
      shadow: scheme.shadow,
      chart1: scheme.primary,
      chart2: scheme.secondary,
      chart3: scheme.tertiary,
      chart4: scheme.primaryContainer,
      chart5: scheme.tertiaryContainer,
    );
  }

  /// Adapts legacy [AppColorTokens] into [FluxColorTheme].
  factory FluxColorTheme.fromAppColors(
    AppColorTokens colors, {
    Brightness brightness = Brightness.light,
  }) {
    final statusFg =
        brightness == Brightness.dark ? colors.background : colors.surface;
    return FluxColorTheme(
      brightness: brightness,
      background: colors.background,
      foreground: colors.onBackground,
      primary: colors.primary,
      primaryForeground: colors.onPrimary,
      secondary: colors.secondary,
      secondaryForeground: colors.onSecondary,
      accent: colors.primaryContainer,
      accentForeground: colors.onPrimaryContainer,
      surface: colors.surface,
      surfaceForeground: colors.onSurface,
      card: colors.surface,
      cardForeground: colors.onSurface,
      popover: colors.surface,
      popoverForeground: colors.onSurface,
      muted: colors.surfaceMuted,
      mutedForeground: colors.onSurfaceMuted,
      destructive: colors.error,
      destructiveForeground: statusFg,
      success: colors.success,
      successForeground: statusFg,
      warning: colors.warning,
      warningForeground: statusFg,
      info: colors.info,
      infoForeground: statusFg,
      border: colors.border,
      borderStrong: colors.borderStrong,
      input: colors.surface,
      ring: colors.focus,
      disabled: colors.disabled,
      disabledForeground: colors.disabledForeground,
      overlay: colors.overlay,
      shadow: colors.shadow,
      chart1: colors.primary,
      chart2: colors.success,
      chart3: colors.warning,
      chart4: colors.secondary,
      chart5: colors.info,
    );
  }

  final Brightness brightness;
  final Color background;
  final Color foreground;
  final Color primary;
  final Color primaryForeground;
  final Color secondary;
  final Color secondaryForeground;
  final Color accent;
  final Color accentForeground;
  final Color surface;
  final Color surfaceForeground;
  final Color card;
  final Color cardForeground;
  final Color popover;
  final Color popoverForeground;
  final Color muted;
  final Color mutedForeground;
  final Color destructive;
  final Color destructiveForeground;
  final Color success;
  final Color successForeground;
  final Color warning;
  final Color warningForeground;
  final Color info;
  final Color infoForeground;
  final Color border;
  final Color borderStrong;
  final Color input;
  final Color ring;
  final Color disabled;
  final Color disabledForeground;
  final Color overlay;
  final Color shadow;
  final Color chart1;
  final Color chart2;
  final Color chart3;
  final Color chart4;
  final Color chart5;

  /// Maps this [FluxColorTheme] to a Material 3 [ColorScheme].
  ColorScheme toColorScheme() {
    return ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: primaryForeground,
      primaryContainer: accent,
      onPrimaryContainer: accentForeground,
      secondary: secondary,
      onSecondary: secondaryForeground,
      secondaryContainer: muted,
      onSecondaryContainer: foreground,
      tertiary: chart4,
      onTertiary: primaryForeground,
      tertiaryContainer: chart5,
      onTertiaryContainer: foreground,
      error: destructive,
      onError: destructiveForeground,
      surface: background,
      onSurface: foreground,
      surfaceContainerLow: surface,
      surfaceContainer: card,
      surfaceContainerHigh: muted,
      surfaceContainerHighest: muted,
      onSurfaceVariant: mutedForeground,
      outline: ring,
      outlineVariant: border,
      shadow: shadow,
      scrim: overlay,
      inverseSurface: foreground,
      onInverseSurface: background,
      inversePrimary: accent,
      surfaceTint: primary,
    );
  }

  /// Converts this [FluxColorTheme] back to [AppColorTokens] for backward
  /// compatibility with legacy `App*` components.
  AppColorTokens toAppColorTokens() {
    return AppColorTokens(
      primary: primary,
      onPrimary: primaryForeground,
      primaryContainer: accent,
      onPrimaryContainer: accentForeground,
      secondary: secondary,
      onSecondary: secondaryForeground,
      secondaryContainer: muted,
      onSecondaryContainer: foreground,
      background: background,
      onBackground: foreground,
      surface: surface,
      surfaceMuted: muted,
      surfaceInverse: foreground,
      onSurface: surfaceForeground,
      onSurfaceMuted: mutedForeground,
      border: border,
      borderStrong: borderStrong,
      focus: ring,
      success: success,
      warning: warning,
      error: destructive,
      info: info,
      disabled: disabled,
      disabledForeground: disabledForeground,
      overlay: overlay,
      shadow: shadow,
    );
  }

  @override
  FluxColorTheme copyWith({
    Brightness? brightness,
    Color? background,
    Color? foreground,
    Color? primary,
    Color? primaryForeground,
    Color? secondary,
    Color? secondaryForeground,
    Color? accent,
    Color? accentForeground,
    Color? surface,
    Color? surfaceForeground,
    Color? card,
    Color? cardForeground,
    Color? popover,
    Color? popoverForeground,
    Color? muted,
    Color? mutedForeground,
    Color? destructive,
    Color? destructiveForeground,
    Color? success,
    Color? successForeground,
    Color? warning,
    Color? warningForeground,
    Color? info,
    Color? infoForeground,
    Color? border,
    Color? borderStrong,
    Color? input,
    Color? ring,
    Color? disabled,
    Color? disabledForeground,
    Color? overlay,
    Color? shadow,
    Color? chart1,
    Color? chart2,
    Color? chart3,
    Color? chart4,
    Color? chart5,
  }) {
    return FluxColorTheme(
      brightness: brightness ?? this.brightness,
      background: background ?? this.background,
      foreground: foreground ?? this.foreground,
      primary: primary ?? this.primary,
      primaryForeground: primaryForeground ?? this.primaryForeground,
      secondary: secondary ?? this.secondary,
      secondaryForeground: secondaryForeground ?? this.secondaryForeground,
      accent: accent ?? this.accent,
      accentForeground: accentForeground ?? this.accentForeground,
      surface: surface ?? this.surface,
      surfaceForeground: surfaceForeground ?? this.surfaceForeground,
      card: card ?? this.card,
      cardForeground: cardForeground ?? this.cardForeground,
      popover: popover ?? this.popover,
      popoverForeground: popoverForeground ?? this.popoverForeground,
      muted: muted ?? this.muted,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      destructive: destructive ?? this.destructive,
      destructiveForeground:
          destructiveForeground ?? this.destructiveForeground,
      success: success ?? this.success,
      successForeground: successForeground ?? this.successForeground,
      warning: warning ?? this.warning,
      warningForeground: warningForeground ?? this.warningForeground,
      info: info ?? this.info,
      infoForeground: infoForeground ?? this.infoForeground,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      input: input ?? this.input,
      ring: ring ?? this.ring,
      disabled: disabled ?? this.disabled,
      disabledForeground: disabledForeground ?? this.disabledForeground,
      overlay: overlay ?? this.overlay,
      shadow: shadow ?? this.shadow,
      chart1: chart1 ?? this.chart1,
      chart2: chart2 ?? this.chart2,
      chart3: chart3 ?? this.chart3,
      chart4: chart4 ?? this.chart4,
      chart5: chart5 ?? this.chart5,
    );
  }

  /// Merges [other] onto this theme extension.
  FluxColorTheme merge(FluxColorTheme? other) => other ?? this;

  @override
  FluxColorTheme lerp(ThemeExtension<FluxColorTheme>? other, double t) {
    if (other is! FluxColorTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    Color lerpColor(Color a, Color b) => Color.lerp(a, b, clamped) ?? a;

    return FluxColorTheme(
      brightness: clamped < 0.5 ? brightness : other.brightness,
      background: lerpColor(background, other.background),
      foreground: lerpColor(foreground, other.foreground),
      primary: lerpColor(primary, other.primary),
      primaryForeground: lerpColor(primaryForeground, other.primaryForeground),
      secondary: lerpColor(secondary, other.secondary),
      secondaryForeground:
          lerpColor(secondaryForeground, other.secondaryForeground),
      accent: lerpColor(accent, other.accent),
      accentForeground: lerpColor(accentForeground, other.accentForeground),
      surface: lerpColor(surface, other.surface),
      surfaceForeground: lerpColor(surfaceForeground, other.surfaceForeground),
      card: lerpColor(card, other.card),
      cardForeground: lerpColor(cardForeground, other.cardForeground),
      popover: lerpColor(popover, other.popover),
      popoverForeground: lerpColor(popoverForeground, other.popoverForeground),
      muted: lerpColor(muted, other.muted),
      mutedForeground: lerpColor(mutedForeground, other.mutedForeground),
      destructive: lerpColor(destructive, other.destructive),
      destructiveForeground:
          lerpColor(destructiveForeground, other.destructiveForeground),
      success: lerpColor(success, other.success),
      successForeground: lerpColor(successForeground, other.successForeground),
      warning: lerpColor(warning, other.warning),
      warningForeground: lerpColor(warningForeground, other.warningForeground),
      info: lerpColor(info, other.info),
      infoForeground: lerpColor(infoForeground, other.infoForeground),
      border: lerpColor(border, other.border),
      borderStrong: lerpColor(borderStrong, other.borderStrong),
      input: lerpColor(input, other.input),
      ring: lerpColor(ring, other.ring),
      disabled: lerpColor(disabled, other.disabled),
      disabledForeground:
          lerpColor(disabledForeground, other.disabledForeground),
      overlay: lerpColor(overlay, other.overlay),
      shadow: lerpColor(shadow, other.shadow),
      chart1: lerpColor(chart1, other.chart1),
      chart2: lerpColor(chart2, other.chart2),
      chart3: lerpColor(chart3, other.chart3),
      chart4: lerpColor(chart4, other.chart4),
      chart5: lerpColor(chart5, other.chart5),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxColorTheme &&
        other.brightness == brightness &&
        other.background == background &&
        other.foreground == foreground &&
        other.primary == primary &&
        other.primaryForeground == primaryForeground &&
        other.secondary == secondary &&
        other.secondaryForeground == secondaryForeground &&
        other.accent == accent &&
        other.accentForeground == accentForeground &&
        other.surface == surface &&
        other.surfaceForeground == surfaceForeground &&
        other.card == card &&
        other.cardForeground == cardForeground &&
        other.popover == popover &&
        other.popoverForeground == popoverForeground &&
        other.muted == muted &&
        other.mutedForeground == mutedForeground &&
        other.destructive == destructive &&
        other.destructiveForeground == destructiveForeground &&
        other.success == success &&
        other.successForeground == successForeground &&
        other.warning == warning &&
        other.warningForeground == warningForeground &&
        other.info == info &&
        other.infoForeground == infoForeground &&
        other.border == border &&
        other.borderStrong == borderStrong &&
        other.input == input &&
        other.ring == ring &&
        other.disabled == disabled &&
        other.disabledForeground == disabledForeground &&
        other.overlay == overlay &&
        other.shadow == shadow &&
        other.chart1 == chart1 &&
        other.chart2 == chart2 &&
        other.chart3 == chart3 &&
        other.chart4 == chart4 &&
        other.chart5 == chart5;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        brightness,
        background,
        foreground,
        primary,
        primaryForeground,
        secondary,
        secondaryForeground,
        accent,
        accentForeground,
        surface,
        surfaceForeground,
        card,
        cardForeground,
        popover,
        popoverForeground,
        muted,
        mutedForeground,
        destructive,
        destructiveForeground,
        success,
        successForeground,
        warning,
        warningForeground,
        info,
        infoForeground,
        border,
        borderStrong,
        input,
        ring,
        disabled,
        disabledForeground,
        overlay,
        shadow,
        chart1,
        chart2,
        chart3,
        chart4,
        chart5,
      ]);
}
