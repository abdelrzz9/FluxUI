import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

void main() {
  group('FluxHighContrastTheme', () {
    void verifyAllPairsMeetAAA(FluxColorTheme colors) {
      final pairs = <(String, Color, Color)>[
        ('foreground/background', colors.foreground, colors.background),
        ('primaryForeground/primary', colors.primaryForeground, colors.primary),
        (
          'secondaryForeground/secondary',
          colors.secondaryForeground,
          colors.secondary,
        ),
        ('accentForeground/accent', colors.accentForeground, colors.accent),
        ('surfaceForeground/surface', colors.surfaceForeground, colors.surface),
        ('cardForeground/card', colors.cardForeground, colors.card),
        ('mutedForeground/muted', colors.mutedForeground, colors.muted),
        (
          'destructiveForeground/destructive',
          colors.destructiveForeground,
          colors.destructive,
        ),
        ('successForeground/success', colors.successForeground, colors.success),
        ('warningForeground/warning', colors.warningForeground, colors.warning),
        ('infoForeground/info', colors.infoForeground, colors.info),
      ];

      for (final (label, fg, bg) in pairs) {
        final ratio = FluxHighContrastTheme.contrastRatio(fg, bg);
        expect(
          FluxHighContrastTheme.meetsWcagAAA(fg, bg),
          isTrue,
          reason:
              '$label contrast ratio was ${ratio.toStringAsFixed(2)} (< 7.0)',
        );
      }
    }

    test('light high-contrast colors meet WCAG AAA 7:1 ratio', () {
      verifyAllPairsMeetAAA(FluxHighContrastTheme.lightColors());
    });

    test('dark high-contrast colors meet WCAG AAA 7:1 ratio', () {
      verifyAllPairsMeetAAA(FluxHighContrastTheme.darkColors());
    });

    test('increases border widths and focus ring size', () {
      final hc = FluxHighContrastTheme.light();
      final regular = FluxThemeData.light();

      expect(hc.isHighContrast, isTrue);
      expect(hc.shape.borderWidth, greaterThan(regular.shape.borderWidth));
      expect(
        hc.shape.focusRingWidth,
        greaterThan(regular.shape.focusRingWidth),
      );
      expect(hc.button.borderWidth, greaterThan(regular.button.borderWidth));
      expect(hc.input.borderWidth, greaterThan(regular.input.borderWidth));
    });

    testWidgets('automatically activates via MediaQuery.highContrast', (
      tester,
    ) async {
      late bool highContrast;
      late double borderWidth;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(highContrast: true),
          child: FluxProvider(
            child: Builder(
              builder: (context) {
                highContrast = context.isHighContrast;
                borderWidth = context.fluxShape.borderWidth;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );

      expect(highContrast, isTrue);
      expect(borderWidth, 2.0);
    });
  });
}
