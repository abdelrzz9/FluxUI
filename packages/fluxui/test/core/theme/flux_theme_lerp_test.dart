import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

void main() {
  group('Theme Extension lerp', () {
    test('clamps t outside 0.0..1.0 and handles null other across all themes',
        () {
      final light = FluxThemeData.light();
      final dark = FluxThemeData.dark();

      expect(light.colors.lerp(null, 0.5), equals(light.colors));
      expect(light.colors.lerp(dark.colors, -0.5), equals(light.colors));
      expect(light.colors.lerp(dark.colors, 1.5), equals(dark.colors));

      expect(light.typography.lerp(null, 0.5), equals(light.typography));
      expect(light.shape.lerp(null, 0.5), equals(light.shape));
      expect(light.spacing.lerp(null, 0.5), equals(light.spacing));
      expect(light.shadows.lerp(null, 0.5), equals(light.shadows));
      expect(light.animation.lerp(null, 0.5), equals(light.animation));
      expect(light.icons.lerp(null, 0.5), equals(light.icons));
      expect(light.button.lerp(null, 0.5), equals(light.button));
      expect(light.card.lerp(null, 0.5), equals(light.card));
      expect(light.input.lerp(null, 0.5), equals(light.input));
      expect(light.navigation.lerp(null, 0.5), equals(light.navigation));
      expect(light.overlay.lerp(null, 0.5), equals(light.overlay));
    });

    test('FluxThemeData.lerp interpolates every extension smoothly', () {
      final a = FluxThemeData.light();
      final b = FluxThemeData.dark().copyWith(
        shape: FluxShapeTheme.regular().copyWith(md: 20),
        spacing: FluxSpacingTheme.regular().copyWith(lg: 40),
        animation: FluxAnimationTheme.reduced(),
      );

      final mid = FluxThemeData.lerp(a, b, 0.5);
      expect(mid.colors.primary,
          Color.lerp(a.colors.primary, b.colors.primary, 0.5));
      expect(mid.shape.md, closeTo(14, 0.01));
      expect(mid.spacing.lg, closeTo(30, 0.01));
      expect(mid.animation.fast.inMilliseconds, 75);
      expect(FluxThemeData.lerp(a, b, 0.0), equals(a));
      expect(FluxThemeData.lerp(a, b, 1.0), equals(b));
    });
  });
}
