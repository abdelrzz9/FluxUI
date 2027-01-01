import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for `FluxDropdownMenu`.
@immutable
final class FluxDropdownMenuTheme
    extends ThemeExtension<FluxDropdownMenuTheme> {
  const FluxDropdownMenuTheme({
    required this.minWidth,
    required this.maxWidth,
    required this.maxHeight,
    required this.borderRadius,
    required this.itemHeight,
    required this.itemPadding,
    required this.menuPadding,
    required this.elevation,
    this.backgroundColor,
    this.borderColor,
    this.hoverColor,
    this.dividerColor,
  });

  factory FluxDropdownMenuTheme.regular() => const FluxDropdownMenuTheme(
        minWidth: 180,
        maxWidth: 320,
        maxHeight: 360,
        borderRadius: 10,
        itemHeight: 36,
        itemPadding:
            EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 6),
        menuPadding: EdgeInsetsDirectional.all(4),
        elevation: 8,
      );

  final double minWidth;
  final double maxWidth;
  final double maxHeight;
  final double borderRadius;
  final double itemHeight;
  final EdgeInsetsGeometry itemPadding;
  final EdgeInsetsGeometry menuPadding;
  final double elevation;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? hoverColor;
  final Color? dividerColor;

  @override
  FluxDropdownMenuTheme copyWith({
    double? minWidth,
    double? maxWidth,
    double? maxHeight,
    double? borderRadius,
    double? itemHeight,
    EdgeInsetsGeometry? itemPadding,
    EdgeInsetsGeometry? menuPadding,
    double? elevation,
    Color? backgroundColor,
    Color? borderColor,
    Color? hoverColor,
    Color? dividerColor,
  }) {
    return FluxDropdownMenuTheme(
      minWidth: minWidth ?? this.minWidth,
      maxWidth: maxWidth ?? this.maxWidth,
      maxHeight: maxHeight ?? this.maxHeight,
      borderRadius: borderRadius ?? this.borderRadius,
      itemHeight: itemHeight ?? this.itemHeight,
      itemPadding: itemPadding ?? this.itemPadding,
      menuPadding: menuPadding ?? this.menuPadding,
      elevation: elevation ?? this.elevation,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      hoverColor: hoverColor ?? this.hoverColor,
      dividerColor: dividerColor ?? this.dividerColor,
    );
  }

  FluxDropdownMenuTheme merge(FluxDropdownMenuTheme? other) => other ?? this;

  @override
  FluxDropdownMenuTheme lerp(
    ThemeExtension<FluxDropdownMenuTheme>? other,
    double t,
  ) {
    if (other is! FluxDropdownMenuTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);
    return FluxDropdownMenuTheme(
      minWidth: lerpDouble(minWidth, other.minWidth, clamped) ?? minWidth,
      maxWidth: lerpDouble(maxWidth, other.maxWidth, clamped) ?? maxWidth,
      maxHeight: lerpDouble(maxHeight, other.maxHeight, clamped) ?? maxHeight,
      borderRadius:
          lerpDouble(borderRadius, other.borderRadius, clamped) ?? borderRadius,
      itemHeight:
          lerpDouble(itemHeight, other.itemHeight, clamped) ?? itemHeight,
      itemPadding:
          EdgeInsetsGeometry.lerp(itemPadding, other.itemPadding, clamped) ??
              itemPadding,
      menuPadding:
          EdgeInsetsGeometry.lerp(menuPadding, other.menuPadding, clamped) ??
              menuPadding,
      elevation: lerpDouble(elevation, other.elevation, clamped) ?? elevation,
      backgroundColor:
          Color.lerp(backgroundColor, other.backgroundColor, clamped),
      borderColor: Color.lerp(borderColor, other.borderColor, clamped),
      hoverColor: Color.lerp(hoverColor, other.hoverColor, clamped),
      dividerColor: Color.lerp(dividerColor, other.dividerColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxDropdownMenuTheme &&
        other.minWidth == minWidth &&
        other.maxWidth == maxWidth &&
        other.maxHeight == maxHeight &&
        other.borderRadius == borderRadius &&
        other.itemHeight == itemHeight &&
        other.itemPadding == itemPadding &&
        other.menuPadding == menuPadding &&
        other.elevation == elevation &&
        other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.hoverColor == hoverColor &&
        other.dividerColor == dividerColor;
  }

  @override
  int get hashCode => Object.hash(
        minWidth,
        maxWidth,
        maxHeight,
        borderRadius,
        itemHeight,
        itemPadding,
        menuPadding,
        elevation,
        backgroundColor,
        borderColor,
        hoverColor,
        dividerColor,
      );
}
