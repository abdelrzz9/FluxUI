import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child, {FluxThemeData? theme, double textScale = 1.0}) {
  return MaterialApp(
    theme: (theme ?? FluxThemeData.light()).toThemeData(),
    home: MediaQuery(
      data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
      child: Scaffold(body: Center(child: child)),
    ),
  );
}

void main() {
  group('FluxText', () {
    testWidgets('maps every FluxTextVariant to FluxTypographyTheme', (
      tester,
    ) async {
      final typo = FluxTypographyTheme.regular();

      for (final variant in FluxTextVariant.values) {
        await tester.pumpWidget(
          _wrap(FluxText('Sample', variant: variant)),
        );
        final text = tester.widget<Text>(find.byType(Text));
        expect(text.style?.fontSize, isNotNull);
        if (variant == FluxTextVariant.headerXl) {
          expect(text.style?.fontSize, typo.headerXl.fontSize);
        }
      }
    });

    testWidgets('supports color, tone, alignment, maxLines, locale, and scaler',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          const FluxText(
            'مرحبا',
            variant: FluxTextVariant.headerMd,
            tone: FluxTextTone.primary,
            alignment: TextAlign.end,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            softWrap: true,
            semanticLabel: 'Greeting',
            locale: Locale('ar'),
          ),
          textScale: 1.25,
        ),
      );

      final text = tester.widget<Text>(find.byType(Text));
      expect(text.textAlign, TextAlign.end);
      expect(text.maxLines, 2);
      expect(text.overflow, TextOverflow.ellipsis);
      expect(text.semanticsLabel, 'Greeting');
      expect(text.locale, const Locale('ar'));
      expect(text.textScaler, const TextScaler.linear(1.25));

      final widget = tester.widget<FluxText>(find.byType(FluxText));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'variant'), isTrue);
    });
  });
}
