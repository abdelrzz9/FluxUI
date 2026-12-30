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
  group('FluxFocusRing', () {
    testWidgets('shows and hides focus ring via FocusNode without layout shift',
        (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);

      await tester.pumpWidget(
        _wrap(
          FluxFocusRing(
            focusNode: focusNode,
            child: Focus(
              focusNode: focusNode,
              child: const SizedBox(width: 120, height: 44, child: Text('Box')),
            ),
          ),
        ),
      );

      final sizeBefore = tester.getSize(find.byType(FluxFocusRing));

      focusNode.requestFocus();
      await tester.pumpAndSettle();

      final sizeAfter = tester.getSize(find.byType(FluxFocusRing));
      expect(sizeAfter, equals(sizeBefore));
      expect(find.byType(CompositedTransformFollower), findsOneWidget);

      focusNode.unfocus();
      await tester.pumpAndSettle();

      expect(find.byType(CompositedTransformFollower), findsNothing);
    });

    testWidgets('suppresses ring when disabled via enabled or WidgetState', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FluxFocusRing(
            focused: true,
            enabled: false,
            child: SizedBox(width: 100, height: 40),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(CompositedTransformFollower), findsNothing);

      await tester.pumpWidget(
        _wrap(
          const FluxFocusRing(
            states: <WidgetState>{WidgetState.focused, WidgetState.disabled},
            child: SizedBox(width: 100, height: 40),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(CompositedTransformFollower), findsNothing);
    });

    testWidgets('supports non-overlay fallback and debugFillProperties', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FluxFocusRing(
            focused: true,
            useOverlay: false,
            color: Colors.orange,
            width: 3,
            gap: 4,
            child: SizedBox(width: 80, height: 32),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final widget = tester.widget<FluxFocusRing>(find.byType(FluxFocusRing));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);

      expect(builder.properties.any((p) => p.name == 'color'), isTrue);
      expect(builder.properties.any((p) => p.name == 'width'), isTrue);
      expect(builder.properties.any((p) => p.name == 'gap'), isTrue);
    });
  });
}
