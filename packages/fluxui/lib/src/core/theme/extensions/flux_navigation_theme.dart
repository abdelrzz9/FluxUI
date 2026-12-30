import 'dart:ui';

import 'package:flutter/material.dart';

/// Focused [ThemeExtension] for navigation components (tabs, nav bars, rails,
/// pagination).
@immutable
final class FluxNavigationTheme extends ThemeExtension<FluxNavigationTheme> {
  const FluxNavigationTheme({
    required this.itemBorderRadius,
    required this.indicatorHeight,
    required this.itemPadding,
    this.backgroundColor,
    this.activeColor,
    this.inactiveColor,
    this.indicatorColor,
  });

  factory FluxNavigationTheme.regular() => const FluxNavigationTheme(
        itemBorderRadius: 8,
        indicatorHeight: 2,
        itemPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      );

  final double itemBorderRadius;
  final double indicatorHeight;
  final EdgeInsetsGeometry itemPadding;
  final Color? backgroundColor;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? indicatorColor;

  @override
  FluxNavigationTheme copyWith({
    double? itemBorderRadius,
    double? indicatorHeight,
    EdgeInsetsGeometry? itemPadding,
    Color? backgroundColor,
    Color? activeColor,
    Color? inactiveColor,
    Color? indicatorColor,
  }) {
    return FluxNavigationTheme(
      itemBorderRadius: itemBorderRadius ?? this.itemBorderRadius,
      indicatorHeight: indicatorHeight ?? this.indicatorHeight,
      itemPadding: itemPadding ?? this.itemPadding,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      activeColor: activeColor ?? this.activeColor,
      inactiveColor: inactiveColor ?? this.inactiveColor,
      indicatorColor: indicatorColor ?? this.indicatorColor,
    );
  }

  FluxNavigationTheme merge(FluxNavigationTheme? other) => other ?? this;

  @override
  FluxNavigationTheme lerp(
      ThemeExtension<FluxNavigationTheme>? other, double t) {
    if (other is! FluxNavigationTheme) {
      return this;
    }
    final clamped = t.clamp(0.0, 1.0);

    return FluxNavigationTheme(
      itemBorderRadius:
          lerpDouble(itemBorderRadius, other.itemBorderRadius, clamped) ??
              itemBorderRadius,
      indicatorHeight:
          lerpDouble(indicatorHeight, other.indicatorHeight, clamped) ??
              indicatorHeight,
      itemPadding:
          EdgeInsetsGeometry.lerp(itemPadding, other.itemPadding, clamped) ??
              itemPadding,
      backgroundColor:
          Color.lerp(backgroundColor, other.backgroundColor, clamped),
      activeColor: Color.lerp(activeColor, other.activeColor, clamped),
      inactiveColor: Color.lerp(inactiveColor, other.inactiveColor, clamped),
      indicatorColor: Color.lerp(indicatorColor, other.indicatorColor, clamped),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxNavigationTheme &&
        other.itemBorderRadius == itemBorderRadius &&
        other.indicatorHeight == indicatorHeight &&
        other.itemPadding == itemPadding &&
        other.backgroundColor == backgroundColor &&
        other.activeColor == activeColor &&
        other.inactiveColor == inactiveColor &&
        other.indicatorColor == indicatorColor;
  }

  @override
  int get hashCode => Object.hash(
        itemBorderRadius,
        indicatorHeight,
        itemPadding,
        backgroundColor,
        activeColor,
        inactiveColor,
        indicatorColor,
      );
}
