import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

void main() {
  group('FluxColorTheme <-> Material 3 ColorScheme mapping', () {
    test('toColorScheme maps every semantic token accurately', () {
      final colors = FluxColorTheme.light();
      final scheme = colors.toColorScheme();

      expect(scheme.primary, colors.primary);
      expect(scheme.onPrimary, colors.primaryForeground);
      expect(scheme.secondary, colors.secondary);
      expect(scheme.onSecondary, colors.secondaryForeground);
      expect(scheme.surface, colors.background);
      expect(scheme.onSurface, colors.foreground);
      expect(scheme.error, colors.destructive);
      expect(scheme.onError, colors.destructiveForeground);
      expect(scheme.surfaceContainerLow, colors.surface);
      expect(scheme.surfaceContainerHigh, colors.muted);
      expect(scheme.outlineVariant, colors.border);
      expect(scheme.outline, colors.ring);
      expect(scheme.tertiary, colors.chart4);
    });

    test('fromColorScheme round-trips Material 3 ColorScheme into Flux tokens',
        () {
      final seed = ColorScheme.fromSeed(seedColor: const Color(0xFF6366F1));
      final mapped = FluxColorTheme.fromColorScheme(seed);

      expect(mapped.primary, seed.primary);
      expect(mapped.primaryForeground, seed.onPrimary);
      expect(mapped.background, seed.surface);
      expect(mapped.foreground, seed.onSurface);
      expect(mapped.destructive, seed.error);
      expect(mapped.destructiveForeground, seed.onError);
      expect(mapped.surface, seed.surfaceContainerLow);
      expect(mapped.muted, seed.surfaceContainerHigh);
      expect(mapped.border, seed.outlineVariant);
      expect(mapped.ring, seed.outline);
      expect(mapped.chart1, seed.primary);
      expect(mapped.chart3, seed.tertiary);
    });
  });
}
