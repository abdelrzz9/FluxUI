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
  group('FluxButton', () {
    testWidgets('renders all variants and handles onPressed', (tester) async {
      var count = 0;

      for (final variant in FluxButtonVariant.values) {
        await tester.pumpWidget(
          _wrap(
            FluxButton(
              variant: variant,
              onPressed: () => count++,
              child: Text(variant.name),
            ),
          ),
        );
        await tester.tap(find.text(variant.name));
        await tester.pump();
      }

      expect(count, FluxButtonVariant.values.length);
    });

    testWidgets(
        'supports icon-only button, trailing, and custom loading widget',
        (tester) async {
      var tapped = 0;
      await tester.pumpWidget(
        _wrap(
          FluxButton(
            icon: const FluxIcon(FluxIcons.plus),
            onPressed: () => tapped++,
          ),
        ),
      );
      await tester.tap(find.byType(FluxButton));
      expect(tapped, 1);

      await tester.pumpWidget(
        _wrap(
          FluxButton(
            loading: const Text('Saving...'),
            onPressed: () => tapped++,
            child: const Text('Save'),
          ),
        ),
      );
      expect(find.text('Saving...'), findsOneWidget);
      await tester.tap(find.byType(FluxButton));
      expect(tapped, 1);
    });

    testWidgets(
        'supports styleFrom, Hero tag, FocusNode, and debugFillProperties',
        (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      bool? focused;

      await tester.pumpWidget(
        _wrap(
          FluxButton(
            focusNode: focusNode,
            onFocusChange: (v) => focused = v,
            heroTag: 'cta-hero',
            style: FluxButton.styleFrom(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: const Text('Continue'),
          ),
        ),
      );

      expect(find.byType(Hero), findsOneWidget);
      focusNode.requestFocus();
      await tester.pumpAndSettle();
      expect(focused, isTrue);

      final widget = tester.widget<FluxButton>(find.byType(FluxButton));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'variant'), isTrue);
      expect(builder.properties.any((p) => p.name == 'heroTag'), isTrue);
    });
  });
}
