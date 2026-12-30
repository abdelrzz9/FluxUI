import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../extensions/flux_theme_context_extensions.dart';
import '../theme/extensions/flux_color_theme.dart';
import '../theme/extensions/flux_typography_theme.dart';

/// Semantic typography variants mapped directly to [FluxTypographyTheme].
enum FluxTextVariant {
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
  code,
}

/// Semantic text color tones mapped directly to [FluxColorTheme].
enum FluxTextTone {
  foreground,
  muted,
  primary,
  secondary,
  success,
  warning,
  destructive,
  info,
  inverse,
}

/// Theme-aware typography widget mapping [FluxTextVariant] tokens to Flutter
/// [TextStyle]s via [FluxTypographyTheme] and [FluxColorTheme].
class FluxText extends StatelessWidget {
  const FluxText(
    this.data, {
    super.key,
    this.variant = FluxTextVariant.paragraphMd,
    this.tone = FluxTextTone.foreground,
    this.color,
    this.alignment,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.semanticLabel,
    this.textScaler,
    this.locale,
    this.textDirection,
    this.style,
  });

  final String data;
  final FluxTextVariant variant;
  final FluxTextTone tone;
  final Color? color;
  final TextAlign? alignment;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final String? semanticLabel;
  final TextScaler? textScaler;
  final Locale? locale;
  final TextDirection? textDirection;
  final TextStyle? style;

  TextStyle _resolveBaseStyle(FluxTypographyTheme typography) {
    return switch (variant) {
      FluxTextVariant.headerXl => typography.headerXl,
      FluxTextVariant.headerLg => typography.headerLg,
      FluxTextVariant.headerMd => typography.headerMd,
      FluxTextVariant.headerSm => typography.headerSm,
      FluxTextVariant.headerXs => typography.headerXs,
      FluxTextVariant.paragraphXl => typography.paragraphXl,
      FluxTextVariant.paragraphLg => typography.paragraphLg,
      FluxTextVariant.paragraphMd => typography.paragraphMd,
      FluxTextVariant.paragraphSm => typography.paragraphSm,
      FluxTextVariant.paragraphXs => typography.paragraphXs,
      FluxTextVariant.labelLg => typography.labelLg,
      FluxTextVariant.labelMd => typography.labelMd,
      FluxTextVariant.labelSm => typography.labelSm,
      FluxTextVariant.code => typography.code,
    };
  }

  Color _resolveToneColor(FluxColorTheme colors) {
    return switch (tone) {
      FluxTextTone.foreground => colors.foreground,
      FluxTextTone.muted => colors.mutedForeground,
      FluxTextTone.primary => colors.primary,
      FluxTextTone.secondary => colors.secondary,
      FluxTextTone.success => colors.success,
      FluxTextTone.warning => colors.warning,
      FluxTextTone.destructive => colors.destructive,
      FluxTextTone.info => colors.info,
      FluxTextTone.inverse => colors.background,
    };
  }

  @override
  Widget build(BuildContext context) {
    final typography = context.fluxTypography;
    final colors = context.fluxColors;
    final effectiveScaler = textScaler ?? MediaQuery.textScalerOf(context);

    final resolvedStyle = _resolveBaseStyle(typography)
        .copyWith(color: color ?? _resolveToneColor(colors))
        .merge(style);

    return Text(
      data,
      style: resolvedStyle,
      textAlign: alignment,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      semanticsLabel: semanticLabel,
      textScaler: effectiveScaler,
      locale: locale,
      textDirection: textDirection,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('data', data));
    properties.add(EnumProperty<FluxTextVariant>('variant', variant));
    properties.add(EnumProperty<FluxTextTone>('tone', tone));
    properties.add(ColorProperty('color', color, defaultValue: null));
    properties.add(
      EnumProperty<TextAlign?>('alignment', alignment, defaultValue: null),
    );
    properties.add(IntProperty('maxLines', maxLines, defaultValue: null));
    properties.add(
      DiagnosticsProperty<Locale?>('locale', locale, defaultValue: null),
    );
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}
