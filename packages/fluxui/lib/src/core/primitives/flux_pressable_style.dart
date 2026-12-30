import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Visual styling for [FluxPressable] resolved against the current
/// [WidgetState] set (hovered, pressed, focused, disabled, selected).
///
/// Every property is a [WidgetStateProperty] so consumers can define crisp,
/// state-driven transitions without manual `setState` boilerplate.
@immutable
final class FluxPressableStyle with Diagnosticable {
  const FluxPressableStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.overlayColor,
    this.shadowColor,
    this.border,
    this.borderRadius,
    this.elevation,
    this.padding,
    this.mouseCursor,
    this.scale,
    this.opacity,
  });

  /// Creates a [FluxPressableStyle] from direct values, automatically wrapping
  /// non-null parameters in [WidgetStatePropertyAll].
  factory FluxPressableStyle.all({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? overlayColor,
    Color? shadowColor,
    BoxBorder? border,
    BorderRadiusGeometry? borderRadius,
    double? elevation,
    EdgeInsetsGeometry? padding,
    MouseCursor? mouseCursor,
    double? scale,
    double? opacity,
  }) {
    return FluxPressableStyle(
      backgroundColor: backgroundColor != null
          ? WidgetStatePropertyAll<Color?>(backgroundColor)
          : null,
      foregroundColor: foregroundColor != null
          ? WidgetStatePropertyAll<Color?>(foregroundColor)
          : null,
      overlayColor: overlayColor != null
          ? WidgetStatePropertyAll<Color?>(overlayColor)
          : null,
      shadowColor: shadowColor != null
          ? WidgetStatePropertyAll<Color?>(shadowColor)
          : null,
      border:
          border != null ? WidgetStatePropertyAll<BoxBorder?>(border) : null,
      borderRadius: borderRadius != null
          ? WidgetStatePropertyAll<BorderRadiusGeometry?>(borderRadius)
          : null,
      elevation: elevation != null
          ? WidgetStatePropertyAll<double?>(elevation)
          : null,
      padding: padding != null
          ? WidgetStatePropertyAll<EdgeInsetsGeometry?>(padding)
          : null,
      mouseCursor: mouseCursor != null
          ? WidgetStatePropertyAll<MouseCursor?>(mouseCursor)
          : null,
      scale: scale != null ? WidgetStatePropertyAll<double?>(scale) : null,
      opacity:
          opacity != null ? WidgetStatePropertyAll<double?>(opacity) : null,
    );
  }

  /// Background fill color per interaction state.
  final WidgetStateProperty<Color?>? backgroundColor;

  /// Foreground (text/icon) color per interaction state.
  final WidgetStateProperty<Color?>? foregroundColor;

  /// Subtle state overlay tint painted above [backgroundColor].
  final WidgetStateProperty<Color?>? overlayColor;

  /// Shadow color when [elevation] is greater than zero.
  final WidgetStateProperty<Color?>? shadowColor;

  /// Border decoration per interaction state.
  final WidgetStateProperty<BoxBorder?>? border;

  /// Corner radius per interaction state.
  final WidgetStateProperty<BorderRadiusGeometry?>? borderRadius;

  /// Shadow elevation in logical pixels per interaction state.
  final WidgetStateProperty<double?>? elevation;

  /// Inner padding per interaction state.
  final WidgetStateProperty<EdgeInsetsGeometry?>? padding;

  /// Cursor displayed when hovering over the pressable region.
  final WidgetStateProperty<MouseCursor?>? mouseCursor;

  /// Optional uniform scale transform (e.g., `0.98` while pressed).
  final WidgetStateProperty<double?>? scale;

  /// Optional opacity multiplier (e.g., `0.5` while disabled).
  final WidgetStateProperty<double?>? opacity;

  /// Returns a copy of this style with the specified properties replaced.
  FluxPressableStyle copyWith({
    WidgetStateProperty<Color?>? backgroundColor,
    WidgetStateProperty<Color?>? foregroundColor,
    WidgetStateProperty<Color?>? overlayColor,
    WidgetStateProperty<Color?>? shadowColor,
    WidgetStateProperty<BoxBorder?>? border,
    WidgetStateProperty<BorderRadiusGeometry?>? borderRadius,
    WidgetStateProperty<double?>? elevation,
    WidgetStateProperty<EdgeInsetsGeometry?>? padding,
    WidgetStateProperty<MouseCursor?>? mouseCursor,
    WidgetStateProperty<double?>? scale,
    WidgetStateProperty<double?>? opacity,
  }) {
    return FluxPressableStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      overlayColor: overlayColor ?? this.overlayColor,
      shadowColor: shadowColor ?? this.shadowColor,
      border: border ?? this.border,
      borderRadius: borderRadius ?? this.borderRadius,
      elevation: elevation ?? this.elevation,
      padding: padding ?? this.padding,
      mouseCursor: mouseCursor ?? this.mouseCursor,
      scale: scale ?? this.scale,
      opacity: opacity ?? this.opacity,
    );
  }

  /// Merges [other] on top of this style, preferring non-null properties from
  /// [other].
  FluxPressableStyle merge(FluxPressableStyle? other) {
    if (other == null) {
      return this;
    }
    return copyWith(
      backgroundColor: other.backgroundColor,
      foregroundColor: other.foregroundColor,
      overlayColor: other.overlayColor,
      shadowColor: other.shadowColor,
      border: other.border,
      borderRadius: other.borderRadius,
      elevation: other.elevation,
      padding: other.padding,
      mouseCursor: other.mouseCursor,
      scale: other.scale,
      opacity: other.opacity,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxPressableStyle &&
        other.backgroundColor == backgroundColor &&
        other.foregroundColor == foregroundColor &&
        other.overlayColor == overlayColor &&
        other.shadowColor == shadowColor &&
        other.border == border &&
        other.borderRadius == borderRadius &&
        other.elevation == elevation &&
        other.padding == padding &&
        other.mouseCursor == mouseCursor &&
        other.scale == scale &&
        other.opacity == opacity;
  }

  @override
  int get hashCode => Object.hash(
        backgroundColor,
        foregroundColor,
        overlayColor,
        shadowColor,
        border,
        borderRadius,
        elevation,
        padding,
        mouseCursor,
        scale,
        opacity,
      );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<Color?>?>(
        'backgroundColor',
        backgroundColor,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<Color?>?>(
        'foregroundColor',
        foregroundColor,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<Color?>?>(
        'overlayColor',
        overlayColor,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<Color?>?>(
        'shadowColor',
        shadowColor,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<BoxBorder?>?>(
        'border',
        border,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<BorderRadiusGeometry?>?>(
        'borderRadius',
        borderRadius,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<double?>?>(
        'elevation',
        elevation,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<EdgeInsetsGeometry?>?>(
        'padding',
        padding,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<MouseCursor?>?>(
        'mouseCursor',
        mouseCursor,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<double?>?>(
        'scale',
        scale,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<WidgetStateProperty<double?>?>(
        'opacity',
        opacity,
        defaultValue: null,
      ),
    );
  }
}
