import 'package:flutter/material.dart';
import 'package:flutter_ui_tokens/index.dart';

/// Focused [ThemeExtension] containing FluxUI's semantic typography scale
/// (`headerXl`..`headerXs`, `paragraphXl`..`paragraphXs`, plus `label` and
/// optional `monospace` family).
@immutable
final class FluxTypographyTheme extends ThemeExtension<FluxTypographyTheme> {
  const FluxTypographyTheme({
    required this.headerXl,
    required this.headerLg,
    required this.headerMd,
    required this.headerSm,
    required this.headerXs,
    required this.paragraphXl,
    required this.paragraphLg,
    required this.paragraphMd,
    required this.paragraphSm,
    required this.paragraphXs,
    required this.labelLg,
    required this.labelMd,
    required this.labelSm,
    this.fontFamily,
    this.monospaceFontFamily = 'monospace',
  });

  factory FluxTypographyTheme.regular({
    String? fontFamily,
    String? monospaceFontFamily = 'monospace',
  }) {
    TextStyle withFamily(TextStyle style) =>
        fontFamily == null ? style : style.copyWith(fontFamily: fontFamily);

    return FluxTypographyTheme(
      headerXl: withFamily(
        const TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.w700,
          height: 56 / 48,
          letterSpacing: -1.2,
        ),
      ),
      headerLg: withFamily(
        const TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.w700,
          height: 48 / 40,
          letterSpacing: -0.8,
        ),
      ),
      headerMd: withFamily(
        const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          height: 40 / 32,
          letterSpacing: -0.4,
        ),
      ),
      headerSm: withFamily(
        const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          height: 36 / 28,
          letterSpacing: -0.4,
        ),
      ),
      headerXs: withFamily(
        const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          height: 32 / 24,
          letterSpacing: -0.2,
        ),
      ),
      paragraphXl: withFamily(
        const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 26 / 18,
        ),
      ),
      paragraphLg: withFamily(
        const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 24 / 16,
        ),
      ),
      paragraphMd: withFamily(
        const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 24 / 16,
        ),
      ),
      paragraphSm: withFamily(
        const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 20 / 14,
        ),
      ),
      paragraphXs: withFamily(
        const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 16 / 12,
        ),
      ),
      labelLg: withFamily(
        const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          height: 20 / 14,
          letterSpacing: 0.1,
        ),
      ),
      labelMd: withFamily(
        const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          height: 16 / 12,
          letterSpacing: 0.2,
        ),
      ),
      labelSm: withFamily(
        const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          height: 16 / 11,
          letterSpacing: 0.3,
        ),
      ),
      fontFamily: fontFamily,
      monospaceFontFamily: monospaceFontFamily,
    );
  }

  /// Adapts a Material 3 [TextTheme] into a [FluxTypographyTheme], filling any
  /// null styles from [FluxTypographyTheme.regular].
  factory FluxTypographyTheme.fromTextTheme(
    TextTheme textTheme, {
    String? fontFamily,
    String? monospaceFontFamily = 'monospace',
  }) {
    final fallback = FluxTypographyTheme.regular(
      fontFamily: fontFamily,
      monospaceFontFamily: monospaceFontFamily,
    );
    return FluxTypographyTheme(
      headerXl: textTheme.displayLarge ?? fallback.headerXl,
      headerLg: textTheme.displayMedium ?? fallback.headerLg,
      headerMd: textTheme.displaySmall ?? fallback.headerMd,
      headerSm: textTheme.headlineLarge ?? fallback.headerSm,
      headerXs: textTheme.headlineMedium ?? fallback.headerXs,
      paragraphXl: textTheme.titleLarge ?? fallback.paragraphXl,
      paragraphLg: textTheme.titleMedium ?? fallback.paragraphLg,
      paragraphMd: textTheme.bodyLarge ?? fallback.paragraphMd,
      paragraphSm: textTheme.bodyMedium ?? fallback.paragraphSm,
      paragraphXs: textTheme.bodySmall ?? fallback.paragraphXs,
      labelLg: textTheme.labelLarge ?? fallback.labelLg,
      labelMd: textTheme.labelMedium ?? fallback.labelMd,
      labelSm: textTheme.labelSmall ?? fallback.labelSm,
      fontFamily: fontFamily,
      monospaceFontFamily: monospaceFontFamily,
    );
  }

  /// Adapts legacy [AppTypographyTokens] into [FluxTypographyTheme].
  factory FluxTypographyTheme.fromAppTypography(
    AppTypographyTokens tokens, {
    String? fontFamily,
    String? monospaceFontFamily = 'monospace',
  }) {
    TextStyle apply(TextStyle style) =>
        fontFamily == null ? style : style.copyWith(fontFamily: fontFamily);

    return FluxTypographyTheme(
      headerXl: apply(tokens.displayLarge),
      headerLg: apply(tokens.displayMedium),
      headerMd: apply(tokens.displaySmall),
      headerSm: apply(tokens.headlineLarge),
      headerXs: apply(tokens.headlineMedium),
      paragraphXl: apply(tokens.titleLarge),
      paragraphLg: apply(tokens.titleMedium),
      paragraphMd: apply(tokens.bodyLarge),
      paragraphSm: apply(tokens.bodyMedium),
      paragraphXs: apply(tokens.bodySmall),
      labelLg: apply(tokens.labelLarge),
      labelMd: apply(tokens.labelMedium),
      labelSm: apply(tokens.labelSmall),
      fontFamily: fontFamily,
      monospaceFontFamily: monospaceFontFamily,
    );
  }

  final TextStyle headerXl;
  final TextStyle headerLg;
  final TextStyle headerMd;
  final TextStyle headerSm;
  final TextStyle headerXs;
  final TextStyle paragraphXl;
  final TextStyle paragraphLg;
  final TextStyle paragraphMd;
  final TextStyle paragraphSm;
  final TextStyle paragraphXs;
  final TextStyle labelLg;
  final TextStyle labelMd;
  final TextStyle labelSm;
  final String? fontFamily;
  final String? monospaceFontFamily;

  /// Returns a monospace [TextStyle] based on [paragraphSm].
  TextStyle get code => paragraphSm.copyWith(fontFamily: monospaceFontFamily);

  /// Maps every FluxUI typography token to a Material 3 [TextTheme].
  TextTheme toTextTheme({Color? foreground}) {
    final base = TextTheme(
      displayLarge: headerXl,
      displayMedium: headerLg,
      displaySmall: headerMd,
      headlineLarge: headerSm,
      headlineMedium: headerXs,
      headlineSmall: paragraphXl,
      titleLarge: paragraphXl,
      titleMedium: paragraphLg,
      titleSmall: labelLg,
      bodyLarge: paragraphMd,
      bodyMedium: paragraphSm,
      bodySmall: paragraphXs,
      labelLarge: labelLg,
      labelMedium: labelMd,
      labelSmall: labelSm,
    );

    if (foreground == null) {
      return base;
    }

    return base.apply(bodyColor: foreground, displayColor: foreground);
  }

  @override
  FluxTypographyTheme copyWith({
    TextStyle? headerXl,
    TextStyle? headerLg,
    TextStyle? headerMd,
    TextStyle? headerSm,
    TextStyle? headerXs,
    TextStyle? paragraphXl,
    TextStyle? paragraphLg,
    TextStyle? paragraphMd,
    TextStyle? paragraphSm,
    TextStyle? paragraphXs,
    TextStyle? labelLg,
    TextStyle? labelMd,
    TextStyle? labelSm,
    String? fontFamily,
    String? monospaceFontFamily,
  }) {
    return FluxTypographyTheme(
      headerXl: headerXl ?? this.headerXl,
      headerLg: headerLg ?? this.headerLg,
      headerMd: headerMd ?? this.headerMd,
      headerSm: headerSm ?? this.headerSm,
      headerXs: headerXs ?? this.headerXs,
      paragraphXl: paragraphXl ?? this.paragraphXl,
      paragraphLg: paragraphLg ?? this.paragraphLg,
      paragraphMd: paragraphMd ?? this.paragraphMd,
      paragraphSm: paragraphSm ?? this.paragraphSm,
      paragraphXs: paragraphXs ?? this.paragraphXs,
      labelLg: labelLg ?? this.labelLg,
      labelMd: labelMd ?? this.labelMd,
      labelSm: labelSm ?? this.labelSm,
      fontFamily: fontFamily ?? this.fontFamily,
      monospaceFontFamily: monospaceFontFamily ?? this.monospaceFontFamily,
    );
  }

  FluxTypographyTheme merge(FluxTypographyTheme? other) => other ?? this;

  @override
  FluxTypographyTheme lerp(
      ThemeExtension<FluxTypographyTheme>? other, double t) {
    if (other is! FluxTypographyTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    TextStyle lerpStyle(TextStyle a, TextStyle b) =>
        TextStyle.lerp(a, b, clamped) ?? a;

    return FluxTypographyTheme(
      headerXl: lerpStyle(headerXl, other.headerXl),
      headerLg: lerpStyle(headerLg, other.headerLg),
      headerMd: lerpStyle(headerMd, other.headerMd),
      headerSm: lerpStyle(headerSm, other.headerSm),
      headerXs: lerpStyle(headerXs, other.headerXs),
      paragraphXl: lerpStyle(paragraphXl, other.paragraphXl),
      paragraphLg: lerpStyle(paragraphLg, other.paragraphLg),
      paragraphMd: lerpStyle(paragraphMd, other.paragraphMd),
      paragraphSm: lerpStyle(paragraphSm, other.paragraphSm),
      paragraphXs: lerpStyle(paragraphXs, other.paragraphXs),
      labelLg: lerpStyle(labelLg, other.labelLg),
      labelMd: lerpStyle(labelMd, other.labelMd),
      labelSm: lerpStyle(labelSm, other.labelSm),
      fontFamily: clamped < 0.5 ? fontFamily : other.fontFamily,
      monospaceFontFamily:
          clamped < 0.5 ? monospaceFontFamily : other.monospaceFontFamily,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxTypographyTheme &&
        other.headerXl == headerXl &&
        other.headerLg == headerLg &&
        other.headerMd == headerMd &&
        other.headerSm == headerSm &&
        other.headerXs == headerXs &&
        other.paragraphXl == paragraphXl &&
        other.paragraphLg == paragraphLg &&
        other.paragraphMd == paragraphMd &&
        other.paragraphSm == paragraphSm &&
        other.paragraphXs == paragraphXs &&
        other.labelLg == labelLg &&
        other.labelMd == labelMd &&
        other.labelSm == labelSm &&
        other.fontFamily == fontFamily &&
        other.monospaceFontFamily == monospaceFontFamily;
  }

  @override
  int get hashCode => Object.hash(
        headerXl,
        headerLg,
        headerMd,
        headerSm,
        headerXs,
        paragraphXl,
        paragraphLg,
        paragraphMd,
        paragraphSm,
        paragraphXs,
        labelLg,
        labelMd,
        labelSm,
        fontFamily,
        monospaceFontFamily,
      );
}
