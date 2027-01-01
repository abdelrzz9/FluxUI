import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/icons/flux_icon.dart';
import '../../core/icons/flux_icons.dart';
import '../../core/primitives/flux_pressable.dart';

/// Semantic tone variants for [FluxAlert].
enum FluxAlertVariant {
  neutral,
  info,
  success,
  warning,
  destructive,
}

/// Token-driven inline alert banner supporting semantic variants, custom
/// icon/title/description/action widgets, optional dismiss button, RTL padding,
/// live-region [Semantics], and [debugFillProperties].
class FluxAlert extends StatelessWidget {
  const FluxAlert({
    super.key,
    this.variant = FluxAlertVariant.neutral,
    this.title,
    this.description,
    this.icon,
    this.showDefaultIcon = true,
    this.action,
    this.onDismiss,
    this.padding,
    this.semanticLabel,
  });

  const FluxAlert.info({
    super.key,
    this.title,
    this.description,
    this.icon,
    this.showDefaultIcon = true,
    this.action,
    this.onDismiss,
    this.padding,
    this.semanticLabel,
  }) : variant = FluxAlertVariant.info;

  const FluxAlert.success({
    super.key,
    this.title,
    this.description,
    this.icon,
    this.showDefaultIcon = true,
    this.action,
    this.onDismiss,
    this.padding,
    this.semanticLabel,
  }) : variant = FluxAlertVariant.success;

  const FluxAlert.warning({
    super.key,
    this.title,
    this.description,
    this.icon,
    this.showDefaultIcon = true,
    this.action,
    this.onDismiss,
    this.padding,
    this.semanticLabel,
  }) : variant = FluxAlertVariant.warning;

  const FluxAlert.destructive({
    super.key,
    this.title,
    this.description,
    this.icon,
    this.showDefaultIcon = true,
    this.action,
    this.onDismiss,
    this.padding,
    this.semanticLabel,
  }) : variant = FluxAlertVariant.destructive;

  final FluxAlertVariant variant;
  final Widget? title;
  final Widget? description;
  final Widget? icon;
  final bool showDefaultIcon;
  final Widget? action;
  final VoidCallback? onDismiss;
  final EdgeInsetsGeometry? padding;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final typography = context.fluxTypography;
    final shape = context.fluxShape;

    final (accent, defaultIcon) = switch (variant) {
      FluxAlertVariant.neutral => (colors.foreground, FluxIcons.info),
      FluxAlertVariant.info => (colors.info, FluxIcons.info),
      FluxAlertVariant.success => (colors.success, FluxIcons.check),
      FluxAlertVariant.warning => (colors.warning, FluxIcons.info),
      FluxAlertVariant.destructive => (colors.destructive, FluxIcons.close),
    };

    final bg = variant == FluxAlertVariant.neutral
        ? colors.surface
        : Color.alphaBlend(accent.withValues(alpha: 0.1), colors.background);
    final borderColor = variant == FluxAlertVariant.neutral
        ? colors.border
        : accent.withValues(alpha: 0.35);

    final leadingIcon = icon ??
        (showDefaultIcon
            ? ExcludeSemantics(
                child: FluxIcon(defaultIcon, size: 18, color: accent),
              )
            : null);

    return Semantics(
      container: true,
      liveRegion: true,
      label: semanticLabel,
      child: Container(
        padding: padding ??
            const EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: shape.radiusMd,
          border: Border.all(color: borderColor),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (leadingIcon != null) ...<Widget>[
              Padding(
                padding: const EdgeInsetsDirectional.only(top: 1),
                child: leadingIcon,
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (title != null)
                    DefaultTextStyle.merge(
                      style: typography.labelLg.copyWith(color: accent),
                      child: title!,
                    ),
                  if (description != null)
                    Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: title != null ? 4 : 0,
                      ),
                      child: DefaultTextStyle.merge(
                        style: typography.paragraphSm.copyWith(
                          color: colors.foreground,
                        ),
                        child: description!,
                      ),
                    ),
                  if (action != null)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(top: 8),
                      child: action!,
                    ),
                ],
              ),
            ),
            if (onDismiss != null) ...<Widget>[
              const SizedBox(width: 8),
              FluxPressable(
                semanticLabel: 'Dismiss alert',
                onTap: onDismiss,
                padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                  EdgeInsets.all(4),
                ),
                child: ExcludeSemantics(
                  child: FluxIcon(
                    FluxIcons.close,
                    size: 16,
                    color: colors.mutedForeground,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<FluxAlertVariant>('variant', variant));
    properties.add(
      FlagProperty(
        'dismissible',
        value: onDismiss != null,
        ifTrue: 'dismissible',
      ),
    );
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}
