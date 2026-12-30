import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

void main() {
  group('FluxDynamicColorConfig', () {
    test(
        'derives Flux tokens from ColorScheme.fromSeed when M3 + dynamic active',
        () {
      const config = FluxDynamicColorConfig(
        seedColor: Color(0xFF10B981),
        isDark: false,
        contrastLevel: 0.5,
        tonalSurface: true,
      );
      final expectedScheme = config.toColorScheme();
      final theme = FluxThemeData.dynamic(
        config,
        fallback: FluxThemeData.light().copyWith(
          colors: FluxColorTheme.light().copyWith(primary: Colors.red),
        ),
      );

      expect(config.isActive, isTrue);
      expect(theme.colors.primary, expectedScheme.primary);
      expect(theme.colors.primary, isNot(Colors.red));
      expect(theme.colors.card, expectedScheme.surfaceContainer);
    });

    test('falls back to brand theme when useMaterial3 or dynamicColor is false',
        () {
      final brandFallback = FluxThemeData.light().copyWith(
        colors: FluxColorTheme.light().copyWith(primary: Colors.amber),
      );

      const m2Config = FluxDynamicColorConfig(
        seedColor: Color(0xFF10B981),
        useMaterial3: false,
      );
      expect(m2Config.isActive, isFalse);
      expect(
        FluxThemeData.dynamic(m2Config, fallback: brandFallback).colors.primary,
        Colors.amber,
      );

      const disabledDynamic = FluxDynamicColorConfig(
        seedColor: Color(0xFF10B981),
        dynamicColor: false,
      );
      expect(disabledDynamic.isActive, isFalse);
      expect(
        FluxThemeData.dynamic(disabledDynamic, fallback: brandFallback)
            .colors
            .primary,
        Colors.amber,
      );
    });

    test('supports dark mode and non-tonal surfaces', () {
      const config = FluxDynamicColorConfig(
        seedColor: Color(0xFF6366F1),
        isDark: true,
        tonalSurface: false,
      );
      final scheme = config.toColorScheme();
      final theme = FluxThemeData.dynamic(config);

      expect(theme.brightness, Brightness.dark);
      expect(theme.colors.card, scheme.surfaceContainerLow);
    });
  });
}
