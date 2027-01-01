import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';

/// Semantic color variants for [FluxBadge].
enum FluxBadgeVariant {
  primary,
  secondary,
  success,
  warning,
  destructive,
  outline,
}

/// Token-driven badge supporting pill labels, compact status dots
/// ([FluxBadge.dot]), and overlay positioning around a [child] (such as
/// `FluxAvatar`).
class FluxBadge extends StatelessWidget {
  const FluxBadge({
    super.key,
    required this.label,
    this.variant = FluxBadgeVariant.primary,
    this.child,
    this.alignment = AlignmentDirectional.topEnd,
    this.semanticLabel,
  }) : isDot = false;

  const FluxBadge.dot({
    super.key,
    this.variant = FluxBadgeVariant.success,
    this.child,
    this.alignment = AlignmentDirectional.bottomEnd,
    this.semanticLabel,
  })  : label = null,
        isDot = true;

  final String? label;
  final FluxBadgeVariant variant;
  final Widget? child;
  final AlignmentGeometry alignment;
  final bool isDot;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final typography = context.fluxTypography;

    final (bg, fg, border) = switch (variant) {
      FluxBadgeVariant.primary => (
          colors.primary,
          colors.primaryForeground,
          colors.primary,
        ),
      FluxBadgeVariant.secondary => (
          colors.secondary,
          colors.secondaryForeground,
          colors.border,
        ),
      FluxBadgeVariant.success => (
          colors.success,
          colors.successForeground,
          colors.success,
        ),
      FluxBadgeVariant.warning => (
          colors.warning,
          colors.warningForeground,
          colors.warning,
        ),
      FluxBadgeVariant.destructive => (
          colors.destructive,
          colors.destructiveForeground,
          colors.destructive,
        ),
      FluxBadgeVariant.outline => (
          Colors.transparent,
          colors.foreground,
          colors.borderStrong,
        ),
    };

    final badge = Semantics(
      label: semanticLabel ?? label,
      child: isDot
          ? Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: bg,
                shape: BoxShape.circle,
                border: Border.all(color: colors.background, width: 1.5),
              ),
            )
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: border),
              ),
              child: Text(
                label!,
                style: typography.labelSm.copyWith(color: fg, height: 1.1),
              ),
            ),
    );

    if (child == null) {
      return badge;
    }

    return Stack(
      clipBehavior: Clip.none,
      alignment: alignment,
      children: <Widget>[
        child!,
        badge,
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<FluxBadgeVariant>('variant', variant));
    properties.add(FlagProperty('isDot', value: isDot, ifTrue: 'dot'));
    properties.add(StringProperty('label', label, defaultValue: null));
  }
}
