import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/primitives/flux_focus_ring.dart';
import '../../core/primitives/flux_pressable.dart';
import '../../core/primitives/flux_pressable_style.dart';

/// Visual surface variants for [FluxCard].
enum FluxCardVariant {
  elevated,
  outlined,
  tonal,
  ghost,
}

/// Token-driven card container supporting `elevated`, `outlined`, `tonal`, and
/// `ghost` variants, [FluxCardTheme], interactive [FluxPressable] +
/// [FluxFocusRing] when [onTap] is provided, [Hero] shared-element transitions,
/// [Semantics], and [debugFillProperties].
class FluxCard extends StatelessWidget {
  const FluxCard({
    super.key,
    required this.child,
    this.variant = FluxCardVariant.elevated,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.heroTag,
    this.clipBehavior = Clip.antiAlias,
    this.semanticLabel,
  });

  const FluxCard.elevated({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.heroTag,
    this.clipBehavior = Clip.antiAlias,
    this.semanticLabel,
  }) : variant = FluxCardVariant.elevated;

  const FluxCard.outlined({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.heroTag,
    this.clipBehavior = Clip.antiAlias,
    this.semanticLabel,
  }) : variant = FluxCardVariant.outlined;

  const FluxCard.tonal({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.heroTag,
    this.clipBehavior = Clip.antiAlias,
    this.semanticLabel,
  }) : variant = FluxCardVariant.tonal;

  const FluxCard.ghost({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.heroTag,
    this.clipBehavior = Clip.antiAlias,
    this.semanticLabel,
  }) : variant = FluxCardVariant.ghost;

  final Widget child;
  final FluxCardVariant variant;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool enabled;
  final FocusNode? focusNode;
  final bool autofocus;
  final ValueChanged<bool>? onFocusChange;
  final Object? heroTag;
  final Clip clipBehavior;
  final String? semanticLabel;

  bool get _isInteractive => onTap != null || onLongPress != null;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final theme = context.fluxCardTheme;

    final resolvedPadding = padding ?? theme.padding;
    final resolvedRadius =
        borderRadius ?? BorderRadius.circular(theme.borderRadius);

    final baseBg = switch (variant) {
      FluxCardVariant.elevated => theme.backgroundColor ?? colors.card,
      FluxCardVariant.outlined => theme.backgroundColor ?? colors.card,
      FluxCardVariant.tonal => theme.tonalColor ?? colors.surface,
      FluxCardVariant.ghost => Colors.transparent,
    };

    final BoxBorder? baseBorder = switch (variant) {
      FluxCardVariant.elevated => Border.all(
          color: (theme.borderColor ?? colors.border).withValues(alpha: 0.6),
          width: theme.borderWidth,
        ),
      FluxCardVariant.outlined => Border.all(
          color: theme.borderColor ?? colors.borderStrong,
          width: theme.borderWidth,
        ),
      FluxCardVariant.tonal => null,
      FluxCardVariant.ghost => null,
    };

    final baseElevation = switch (variant) {
      FluxCardVariant.elevated => theme.elevation,
      FluxCardVariant.outlined => 0.0,
      FluxCardVariant.tonal => 0.0,
      FluxCardVariant.ghost => 0.0,
    };

    Widget card;
    if (_isInteractive) {
      card = FluxPressable(
        enabled: enabled,
        onTap: onTap,
        onLongPress: onLongPress,
        focusNode: focusNode,
        autofocus: autofocus,
        onFocusChange: onFocusChange,
        clipBehavior: clipBehavior,
        semanticLabel: semanticLabel,
        style: FluxPressableStyle(
          backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.pressed)) {
              return variant == FluxCardVariant.ghost
                  ? colors.muted
                  : Color.alphaBlend(
                      colors.foreground.withValues(alpha: 0.06),
                      baseBg,
                    );
            }
            if (states.contains(WidgetState.hovered)) {
              return variant == FluxCardVariant.ghost
                  ? colors.muted.withValues(alpha: 0.6)
                  : Color.alphaBlend(
                      colors.foreground.withValues(alpha: 0.03),
                      baseBg,
                    );
            }
            return baseBg;
          }),
          border: WidgetStatePropertyAll<BoxBorder?>(baseBorder),
          borderRadius:
              WidgetStatePropertyAll<BorderRadiusGeometry?>(resolvedRadius),
          elevation: WidgetStateProperty.resolveWith<double?>((states) {
            if (variant == FluxCardVariant.elevated &&
                states.contains(WidgetState.hovered)) {
              return baseElevation + 2;
            }
            return baseElevation;
          }),
          padding: WidgetStatePropertyAll<EdgeInsetsGeometry?>(resolvedPadding),
        ),
        builder: (context, states, inner) {
          return FluxFocusRing(
            states: states,
            borderRadius: resolvedRadius,
            child: inner!,
          );
        },
        child: child,
      );
    } else {
      card = Semantics(
        container: true,
        label: semanticLabel,
        child: Container(
          padding: resolvedPadding,
          clipBehavior: clipBehavior,
          decoration: BoxDecoration(
            color: baseBg,
            border: baseBorder,
            borderRadius: resolvedRadius,
            boxShadow: baseElevation > 0
                ? <BoxShadow>[
                    BoxShadow(
                      color: colors.shadow.withValues(alpha: 0.08),
                      blurRadius: baseElevation * 3,
                      offset: Offset(0, baseElevation),
                    ),
                  ]
                : null,
          ),
          child: child,
        ),
      );
    }

    if (width != null || height != null) {
      card = SizedBox(width: width, height: height, child: card);
    }

    if (heroTag != null) {
      card = Hero(tag: heroTag!, child: card);
    }

    return card;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<FluxCardVariant>('variant', variant));
    properties.add(
      FlagProperty(
        'interactive',
        value: _isInteractive,
        ifTrue: 'interactive',
      ),
    );
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(
      DiagnosticsProperty<Object?>('heroTag', heroTag, defaultValue: null),
    );
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}
