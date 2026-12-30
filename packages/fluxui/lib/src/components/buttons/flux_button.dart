import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/primitives/flux_focus_ring.dart';
import '../../core/primitives/flux_pressable.dart';
import '../../core/primitives/flux_pressable_style.dart';
import '../../core/theme/extensions/flux_button_theme.dart';
import '../../core/theme/extensions/flux_color_theme.dart';

/// Visual variants supported by [FluxButton].
enum FluxButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
  destructive,
}

/// Size presets supported by [FluxButton].
enum FluxButtonSize {
  sm,
  md,
  lg,
  icon,
}

/// Per-instance style overrides for [FluxButton] using [WidgetStateProperty].
@immutable
final class FluxButtonStyle with Diagnosticable {
  const FluxButtonStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.overlayColor,
    this.border,
    this.borderRadius,
    this.padding,
    this.elevation,
    this.minimumSize,
    this.mouseCursor,
  });

  final WidgetStateProperty<Color?>? backgroundColor;
  final WidgetStateProperty<Color?>? foregroundColor;
  final WidgetStateProperty<Color?>? overlayColor;
  final WidgetStateProperty<BoxBorder?>? border;
  final WidgetStateProperty<BorderRadiusGeometry?>? borderRadius;
  final WidgetStateProperty<EdgeInsetsGeometry?>? padding;
  final WidgetStateProperty<double?>? elevation;
  final WidgetStateProperty<Size?>? minimumSize;
  final WidgetStateProperty<MouseCursor?>? mouseCursor;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxButtonStyle &&
        other.backgroundColor == backgroundColor &&
        other.foregroundColor == foregroundColor &&
        other.overlayColor == overlayColor &&
        other.border == border &&
        other.borderRadius == borderRadius &&
        other.padding == padding &&
        other.elevation == elevation &&
        other.minimumSize == minimumSize &&
        other.mouseCursor == mouseCursor;
  }

  @override
  int get hashCode => Object.hash(
        backgroundColor,
        foregroundColor,
        overlayColor,
        border,
        borderRadius,
        padding,
        elevation,
        minimumSize,
        mouseCursor,
      );
}

/// Idiomatic Flutter button built on [FluxPressable] and [FluxFocusRing],
/// reading tokens strictly from [FluxButtonTheme] and [FluxColorTheme].
class FluxButton extends StatelessWidget {
  const FluxButton({
    super.key,
    this.onPressed,
    this.onLongPress,
    this.child,
    this.icon,
    this.trailing,
    this.loading,
    this.variant = FluxButtonVariant.primary,
    this.size = FluxButtonSize.md,
    this.style,
    this.expand = false,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.heroTag,
    this.semanticLabel,
  }) : assert(
          child != null || icon != null || loading != null,
          'FluxButton requires at least one of child, icon, or loading.',
        );

  /// Material-style static factory for building a [FluxButtonStyle] from
  /// direct values.
  static FluxButtonStyle styleFrom({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? disabledBackgroundColor,
    Color? disabledForegroundColor,
    Color? overlayColor,
    BoxBorder? border,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    double? elevation,
    Size? minimumSize,
    MouseCursor? mouseCursor,
  }) {
    return FluxButtonStyle(
      backgroundColor:
          backgroundColor != null || disabledBackgroundColor != null
              ? WidgetStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(WidgetState.disabled)) {
                    return disabledBackgroundColor ?? backgroundColor;
                  }
                  return backgroundColor;
                })
              : null,
      foregroundColor:
          foregroundColor != null || disabledForegroundColor != null
              ? WidgetStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(WidgetState.disabled)) {
                    return disabledForegroundColor ?? foregroundColor;
                  }
                  return foregroundColor;
                })
              : null,
      overlayColor: overlayColor != null
          ? WidgetStatePropertyAll<Color?>(overlayColor)
          : null,
      border:
          border != null ? WidgetStatePropertyAll<BoxBorder?>(border) : null,
      borderRadius: borderRadius != null
          ? WidgetStatePropertyAll<BorderRadiusGeometry?>(borderRadius)
          : null,
      padding: padding != null
          ? WidgetStatePropertyAll<EdgeInsetsGeometry?>(padding)
          : null,
      elevation:
          elevation != null ? WidgetStatePropertyAll<double?>(elevation) : null,
      minimumSize: minimumSize != null
          ? WidgetStatePropertyAll<Size?>(minimumSize)
          : null,
      mouseCursor: mouseCursor != null
          ? WidgetStatePropertyAll<MouseCursor?>(mouseCursor)
          : null,
    );
  }

  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final Widget? child;
  final Widget? icon;
  final Widget? trailing;

  /// Optional custom loader widget. When non-null, interaction is paused and
  /// [loading] is displayed.
  final Widget? loading;

  final FluxButtonVariant variant;
  final FluxButtonSize size;
  final FluxButtonStyle? style;
  final bool expand;
  final FocusNode? focusNode;
  final bool autofocus;
  final ValueChanged<bool>? onFocusChange;
  final Object? heroTag;
  final String? semanticLabel;

  bool get _isIconOnly => child == null && icon != null && trailing == null;
  bool get _isLoading => loading != null;
  bool get _isEnabled =>
      !_isLoading && (onPressed != null || onLongPress != null);

  double _resolveHeight(FluxButtonTheme theme) {
    return switch (size) {
      FluxButtonSize.sm => theme.heightSm,
      FluxButtonSize.md => theme.heightMd,
      FluxButtonSize.lg => theme.heightLg,
      FluxButtonSize.icon => theme.heightMd,
    };
  }

  EdgeInsetsGeometry _resolvePadding(FluxButtonTheme theme) {
    if (_isIconOnly || size == FluxButtonSize.icon) {
      return EdgeInsets.zero;
    }
    return switch (size) {
      FluxButtonSize.sm => theme.paddingSm,
      FluxButtonSize.md => theme.paddingMd,
      FluxButtonSize.lg => theme.paddingLg,
      FluxButtonSize.icon => EdgeInsets.zero,
    };
  }

  Color _baseBackground(FluxColorTheme colors) {
    return switch (variant) {
      FluxButtonVariant.primary => colors.primary,
      FluxButtonVariant.secondary => colors.secondary,
      FluxButtonVariant.outline => Colors.transparent,
      FluxButtonVariant.ghost => Colors.transparent,
      FluxButtonVariant.destructive => colors.destructive,
    };
  }

  Color _baseForeground(FluxColorTheme colors) {
    return switch (variant) {
      FluxButtonVariant.primary => colors.primaryForeground,
      FluxButtonVariant.secondary => colors.secondaryForeground,
      FluxButtonVariant.outline => colors.foreground,
      FluxButtonVariant.ghost => colors.foreground,
      FluxButtonVariant.destructive => colors.destructiveForeground,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final buttonTheme = context.fluxButtonTheme;
    final typography = context.fluxTypography;

    final height = _resolveHeight(buttonTheme);
    final baseBg = _baseBackground(colors);
    final baseFg = _baseForeground(colors);
    final defaultRadius = BorderRadius.circular(buttonTheme.borderRadius);

    final bgProp = style?.backgroundColor ??
        WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.disabled)) {
            return variant == FluxButtonVariant.ghost ||
                    variant == FluxButtonVariant.outline
                ? Colors.transparent
                : colors.disabled;
          }
          if (states.contains(WidgetState.pressed)) {
            return variant == FluxButtonVariant.ghost ||
                    variant == FluxButtonVariant.outline
                ? colors.muted
                : baseBg.withValues(alpha: 0.88);
          }
          if (states.contains(WidgetState.hovered)) {
            return variant == FluxButtonVariant.ghost ||
                    variant == FluxButtonVariant.outline
                ? colors.muted.withValues(alpha: 0.7)
                : baseBg.withValues(alpha: 0.94);
          }
          return baseBg;
        });

    final fgProp = style?.foregroundColor ??
        WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabledForeground;
          }
          return baseFg;
        });

    final borderProp = style?.border ??
        (variant == FluxButtonVariant.outline
            ? WidgetStateProperty.resolveWith<BoxBorder?>((states) {
                final borderColor = states.contains(WidgetState.disabled)
                    ? colors.disabled
                    : colors.borderStrong;
                return Border.all(
                  color: borderColor,
                  width: buttonTheme.borderWidth,
                );
              })
            : null);

    final radiusProp = style?.borderRadius ??
        WidgetStatePropertyAll<BorderRadiusGeometry?>(defaultRadius);

    final paddingProp = style?.padding ??
        WidgetStatePropertyAll<EdgeInsetsGeometry?>(
            _resolvePadding(buttonTheme));

    final scaleProp = WidgetStateProperty.resolveWith<double?>((states) {
      if (states.contains(WidgetState.pressed)) {
        return buttonTheme.pressedScale;
      }
      return 1.0;
    });

    final labelStyle = switch (size) {
      FluxButtonSize.sm => typography.labelMd,
      FluxButtonSize.md => typography.labelLg,
      FluxButtonSize.lg => typography.paragraphLg,
      FluxButtonSize.icon => typography.labelLg,
    };

    Widget buttonWidget = FluxPressable(
      enabled: _isEnabled,
      onTap: onPressed,
      onLongPress: onLongPress,
      focusNode: focusNode,
      autofocus: autofocus,
      onFocusChange: onFocusChange,
      semanticLabel: semanticLabel,
      style: FluxPressableStyle(
        backgroundColor: bgProp,
        foregroundColor: fgProp,
        overlayColor: style?.overlayColor,
        border: borderProp,
        borderRadius: radiusProp,
        padding: paddingProp,
        elevation: style?.elevation ??
            WidgetStatePropertyAll<double?>(buttonTheme.elevation),
        mouseCursor: style?.mouseCursor,
        scale: scaleProp,
      ),
      builder: (context, states, _) {
        final resolvedRadius = radiusProp.resolve(states) ?? defaultRadius;
        final minSize = style?.minimumSize?.resolve(states) ??
            Size(_isIconOnly || size == FluxButtonSize.icon ? height : 0,
                height);

        Widget inner;
        if (_isLoading) {
          inner = loading!;
        } else {
          final items = <Widget>[];
          if (icon != null) {
            items.add(icon!);
          }
          if (child != null) {
            if (items.isNotEmpty) {
              items.add(SizedBox(width: buttonTheme.iconGap));
            }
            items.add(Flexible(child: child!));
          }
          if (trailing != null) {
            if (items.isNotEmpty) {
              items.add(SizedBox(width: buttonTheme.iconGap));
            }
            items.add(trailing!);
          }
          inner = Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: items,
          );
        }

        return FluxFocusRing(
          states: states,
          borderRadius: resolvedRadius,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: expand ? double.infinity : minSize.width,
              minHeight: minSize.height,
            ),
            child: DefaultTextStyle.merge(
              style: labelStyle,
              child: Center(
                widthFactor: expand ? null : 1.0,
                heightFactor: 1.0,
                child: inner,
              ),
            ),
          ),
        );
      },
    );

    if (heroTag != null) {
      buttonWidget = Hero(tag: heroTag!, child: buttonWidget);
    }

    return buttonWidget;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<FluxButtonVariant>('variant', variant));
    properties.add(EnumProperty<FluxButtonSize>('size', size));
    properties
        .add(FlagProperty('enabled', value: _isEnabled, ifFalse: 'disabled'));
    properties
        .add(FlagProperty('loading', value: _isLoading, ifTrue: 'loading'));
    properties.add(FlagProperty('expand', value: expand, ifTrue: 'expand'));
    properties.add(
      DiagnosticsProperty<Object?>('heroTag', heroTag, defaultValue: null),
    );
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}
