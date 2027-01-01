import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: FluxThemeData.light().toThemeData(),
    home: Scaffold(
      body: Center(
        child: SizedBox(width: 300, child: child),
      ),
    ),
  );
}

const _options = <FluxSelectOption<String>>[
  FluxSelectOption<String>(value: 'dart', label: 'Dart'),
  FluxSelectOption<String>(value: 'flutter', label: 'Flutter'),
  FluxSelectOption<String>(value: 'rust', label: 'Rust'),
];

void main() {
  group('FluxSelect', () {
    testWidgets('supports single selection and clearable button', (
      tester,
    ) async {
      String? selected;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxSelect<String>(
                options: _options,
                value: selected,
                clearable: true,
                hintText: 'Choose language',
                onChanged: (v) => setState(() => selected = v),
              );
            },
          ),
        ),
      );

      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Flutter'));
      await tester.pumpAndSettle();
      expect(selected, 'flutter');

      await tester.tap(find.byIcon(FluxIcons.close.iconData));
      await tester.pumpAndSettle();
      expect(selected, isNull);
    });

    testWidgets('supports multiple selection, search filter, and onCreate', (
      tester,
    ) async {
      var selected = <String>['dart'];
      String? created;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxSelect<String>.multiple(
                options: _options,
                values: selected,
                searchable: true,
                onChanged: (next) => setState(() => selected = next),
                onCreate: (q) => created = q,
              );
            },
          ),
        ),
      );

      await tester.tap(find.byType(TextField).first);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Rust'));
      await tester.pumpAndSettle();
      expect(selected, containsAll(<String>['dart', 'rust']));

      await tester.enterText(find.byType(TextField).last, 'Zig');
      await tester.pumpAndSettle();
      expect(find.text('Create "Zig"'), findsOneWidget);

      await tester.tap(find.text('Create "Zig"'));
      await tester.pumpAndSettle();
      expect(created, 'Zig');
    });

    testWidgets('exposes debugFillProperties and FluxSelectTheme lerp', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FluxSelect<String>(
            options: _options,
            searchable: true,
            clearable: true,
          ),
        ),
      );

      final widget =
          tester.widget<FluxSelect<String>>(find.byType(FluxSelect<String>));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'optionCount'), isTrue);

      final a = FluxSelectTheme.regular();
      final b = a.copyWith(maxMenuHeight: 320);
      expect(a, isNot(equals(b)));
      expect(a.lerp(b, 0.5).maxMenuHeight, 300);
    });
  });
}
