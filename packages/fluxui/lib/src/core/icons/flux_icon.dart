import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../extensions/flux_theme_context_extensions.dart';
import '../theme/extensions/flux_color_theme.dart';
import '../theme/extensions/flux_icon_theme.dart';
import 'flux_icon_data.dart';

/// Semantic icon size scale backed by [FluxIconTheme].
enum FluxIconSize {
  xs,
  sm,
  md,
  lg,
  xl,
}

/// Semantic icon color tones backed by [FluxColorTheme].
enum FluxIconTone {
  foreground,
  muted,
  primary,
  secondary,
  success,
  warning,
  destructive,
  info,
}

/// Theme-aware icon widget accepting either [FluxIconData] or standard
/// [IconData], reading default size and color from [FluxIconTheme] and
/// [FluxColorTheme], with optional [WidgetState] dynamic resolution.
class FluxIcon extends StatelessWidget {
  const FluxIcon(
    this.icon, {
    super.key,
    this.size,
    this.sizeToken = FluxIconSize.md,
    this.color,
    this.tone,
    this.states,
    this.colorProperty,
    this.sizeProperty,
    this.semanticLabel,
    this.applyTextScaleFactor,
    this.textDirection,
    this.fill,
    this.weight,
    this.grade,
    this.opticalSize,
    this.shadows,
  }) : assert(
          icon is FluxIconData || icon is IconData,
          'FluxIcon expects a FluxIconData or IconData.',
        );

  /// The icon glyph to render ([FluxIconData] or standard [IconData]).
  final Object icon;

  IconData get _resolvedIconData =>
      icon is FluxIconData ? (icon as FluxIconData).iconData : icon as IconData;

  /// Explicit logical pixel size override. Takes precedence over [sizeToken].
  final double? size;

  /// Tokenized icon size resolved via [FluxIconTheme]. Defaults to `md`.
  final FluxIconSize sizeToken;

  /// Explicit color override.
  final Color? color;

  /// Semantic color tone resolved via [FluxColorTheme].
  final FluxIconTone? tone;

  /// Active [WidgetState] set for resolving [colorProperty] and [sizeProperty].
  final Set<WidgetState>? states;

  /// Dynamic state-dependent icon color.
  final WidgetStateProperty<Color?>? colorProperty;

  /// Dynamic state-dependent icon size.
  final WidgetStateProperty<double?>? sizeProperty;

  /// Accessibility label. Falls back to [FluxIconData.defaultSemanticLabel]
  /// when [icon] is a [FluxIconData].
  final String? semanticLabel;

  /// Whether to scale the icon with the ambient [TextScaler]. Defaults to
  /// `context.fluxIcons.applyTextScaleFactor`.
  final bool? applyTextScaleFactor;

  final TextDirection? textDirection;
  final double? fill;
  final double? weight;
  final double? grade;
  final double? opticalSize;
  final List<Shadow>? shadows;

  double _resolveSizeToken(FluxIconTheme iconTheme) {
    return switch (sizeToken) {
      FluxIconSize.xs => iconTheme.xs,
      FluxIconSize.sm => iconTheme.sm,
      FluxIconSize.md => iconTheme.md,
      FluxIconSize.lg => iconTheme.lg,
      FluxIconSize.xl => iconTheme.xl,
    };
  }

  Color _resolveTone(FluxColorTheme colors) {
    return switch (tone!) {
      FluxIconTone.foreground => colors.foreground,
      FluxIconTone.muted => colors.mutedForeground,
      FluxIconTone.primary => colors.primary,
      FluxIconTone.secondary => colors.secondary,
      FluxIconTone.success => colors.success,
      FluxIconTone.warning => colors.warning,
      FluxIconTone.destructive => colors.destructive,
      FluxIconTone.info => colors.info,
    };
  }

  @override
  Widget build(BuildContext context) {
    final iconTheme = context.fluxIcons;
    final colors = context.fluxColors;
    final effectiveStates = states ?? const <WidgetState>{};

    final dynamicSize = sizeProperty?.resolve(effectiveStates);
    final baseSize = dynamicSize ?? size ?? _resolveSizeToken(iconTheme);

    final shouldScale = applyTextScaleFactor ?? iconTheme.applyTextScaleFactor;
    final resolvedSize = shouldScale
        ? MediaQuery.textScalerOf(context).scale(baseSize)
        : baseSize;

    final dynamicColor = colorProperty?.resolve(effectiveStates);
    final Color? resolvedColor;
    if (dynamicColor != null) {
      resolvedColor = dynamicColor;
    } else if (color != null) {
      resolvedColor = color;
    } else if (tone != null) {
      resolvedColor = _resolveTone(colors);
    } else if (effectiveStates.contains(WidgetState.disabled)) {
      resolvedColor = colors.disabledForeground;
    } else {
      resolvedColor = IconTheme.of(context).color ?? iconTheme.defaultColor;
    }

    final resolvedLabel = semanticLabel ??
        (icon is FluxIconData
            ? (icon as FluxIconData).defaultSemanticLabel
            : null);

    return Icon(
      _resolvedIconData,
      size: resolvedSize,
      color: resolvedColor,
      semanticLabel: resolvedLabel,
      textDirection: textDirection,
      fill: fill ?? iconTheme.fill,
      weight: weight ?? iconTheme.weight,
      grade: grade ?? iconTheme.grade,
      opticalSize: opticalSize ?? iconTheme.opticalSize,
      shadows: shadows,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IconDataProperty('icon', _resolvedIconData));
    properties.add(EnumProperty<FluxIconSize>('sizeToken', sizeToken));
    properties.add(DoubleProperty('size', size, defaultValue: null));
    properties.add(ColorProperty('color', color, defaultValue: null));
    properties
        .add(EnumProperty<FluxIconTone?>('tone', tone, defaultValue: null));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
    properties.add(
      FlagProperty(
        'applyTextScaleFactor',
        value: applyTextScaleFactor,
        ifTrue: 'scaled',
      ),
    );
  }
}
