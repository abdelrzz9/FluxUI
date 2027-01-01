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
  group('FluxRadio & FluxRadioGroup', () {
    testWidgets('supports uncontrolled FluxRadioGroup selection', (
      tester,
    ) async {
      String? selected;

      await tester.pumpWidget(
        _wrap(
          FluxRadioGroup<String>(
            initialValue: 'a',
            onChanged: (v) => selected = v,
            children: const <Widget>[
              FluxRadio<String>(
                value: 'a',
                label: Text('Option A'),
              ),
              FluxRadio<String>(
                value: 'b',
                label: Text('Option B'),
                description: Text('Recommended'),
              ),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Option B'));
      await tester.pumpAndSettle();
      expect(selected, 'b');
    });

    testWidgets('supports controlled standalone FluxRadio with sizes', (
      tester,
    ) async {
      String? group = 'sm';

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  FluxRadio<String>(
                    value: 'sm',
                    groupValue: group,
                    size: FluxRadioSize.sm,
                    label: const Text('Small'),
                    onChanged: (v) => setState(() => group = v),
                  ),
                  FluxRadio<String>(
                    value: 'lg',
                    groupValue: group,
                    size: FluxRadioSize.lg,
                    label: const Text('Large'),
                    onChanged: (v) => setState(() => group = v),
                  ),
                ],
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('Large'));
      await tester.pumpAndSettle();
      expect(group, 'lg');
    });

    testWidgets('exposes radio Semantics and debugFillProperties', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        _wrap(
          FluxRadio<int>(
            value: 1,
            groupValue: 1,
            semanticLabel: 'Standard shipping',
            onChanged: (_) {},
          ),
        ),
      );

      expect(find.bySemanticsLabel('Standard shipping'), findsOneWidget);

      final widget = tester.widget<FluxRadio<int>>(find.byType(FluxRadio<int>));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'value'), isTrue);

      handle.dispose();
    });

    test('FluxRadioTheme supports copyWith, lerp, and equality', () {
      final a = FluxRadioTheme.regular();
      final b = a.copyWith(sizeMd: 24, groupSpacing: 16);
      expect(a, isNot(equals(b)));
      expect(a.lerp(b, 0.5).sizeMd, 22);
    });
  });
}
