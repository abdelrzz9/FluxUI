import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: FluxThemeData.light().toThemeData(),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('FluxCard', () {
    testWidgets('renders all variants and custom padding', (tester) async {
      for (final variant in FluxCardVariant.values) {
        await tester.pumpWidget(
          _wrap(
            FluxCard(
              variant: variant,
              padding: const EdgeInsets.all(20),
              child: Text(variant.name),
            ),
          ),
        );
        expect(find.text(variant.name), findsOneWidget);
      }
    });

    testWidgets('integrates FluxPressable when onTap is provided and Hero tag',
        (tester) async {
      var tapped = 0;

      await tester.pumpWidget(
        _wrap(
          FluxCard.outlined(
            heroTag: 'card-hero',
            semanticLabel: 'Project card',
            onTap: () => tapped++,
            child: const Text('FluxUI'),
          ),
        ),
      );

      expect(find.byType(FluxPressable), findsOneWidget);
      expect(find.byType(Hero), findsOneWidget);

      await tester.tap(find.text('FluxUI'));
      await tester.pumpAndSettle();
      expect(tapped, 1);

      final widget = tester.widget<FluxCard>(find.byType(FluxCard));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'variant'), isTrue);
      expect(builder.properties.any((p) => p.name == 'heroTag'), isTrue);
    });
  });
}
