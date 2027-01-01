import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: FluxThemeData.light().toThemeData(),
    home: Scaffold(
      body: Center(
        child: SizedBox(width: 320, child: child),
      ),
    ),
  );
}

void main() {
  group('FluxSearchField', () {
    testWidgets('debounces onSearch and renders search + clear icons', (
      tester,
    ) async {
      final searches = <String>[];
      var cleared = false;

      await tester.pumpWidget(
        _wrap(
          FluxSearchField(
            debounceDuration: const Duration(milliseconds: 250),
            onSearch: searches.add,
            onClear: () => cleared = true,
          ),
        ),
      );

      expect(find.byIcon(FluxIcons.search.iconData), findsOneWidget);
      expect(find.byIcon(FluxIcons.close.iconData), findsNothing);

      await tester.enterText(find.byType(TextField), 'fl');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'flutter');
      await tester.pump(const Duration(milliseconds: 100));
      expect(searches, isEmpty);

      await tester.pump(const Duration(milliseconds: 200));
      expect(searches, <String>['flutter']);
      expect(find.byIcon(FluxIcons.close.iconData), findsOneWidget);

      await tester.tap(find.byIcon(FluxIcons.close.iconData));
      await tester.pumpAndSettle();
      expect(cleared, isTrue);
      expect(searches.last, '');
      expect(find.byIcon(FluxIcons.close.iconData), findsNothing);
    });

    testWidgets('exposes debugFillProperties', (tester) async {
      await tester.pumpWidget(
        _wrap(const FluxSearchField(hintText: 'Filter components')),
      );

      final widget =
          tester.widget<FluxSearchField>(find.byType(FluxSearchField));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(
        builder.properties.any((p) => p.name == 'debounceDuration'),
        isTrue,
      );
    });
  });
}
