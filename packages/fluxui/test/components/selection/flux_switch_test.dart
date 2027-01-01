import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child, {TextDirection textDirection = TextDirection.ltr}) {
  return MaterialApp(
    theme: FluxThemeData.light().toThemeData(),
    home: Directionality(
      textDirection: textDirection,
      child: Scaffold(body: Center(child: child)),
    ),
  );
}

void main() {
  group('FluxSwitch', () {
    testWidgets('supports uncontrolled toggling and Widget label/description', (
      tester,
    ) async {
      bool? latest;

      await tester.pumpWidget(
        _wrap(
          FluxSwitch(
            label: const Text('Airplane mode'),
            description: const Text('Disable wireless radios'),
            onChanged: (v) => latest = v,
          ),
        ),
      );

      await tester.tap(find.text('Airplane mode'));
      await tester.pumpAndSettle();
      expect(latest, isTrue);

      await tester.tap(find.text('Airplane mode'));
      await tester.pumpAndSettle();
      expect(latest, isFalse);
    });

    testWidgets('supports controlled mode, sizes, and keyboard activation', (
      tester,
    ) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      var value = false;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxSwitch(
                value: value,
                size: FluxSwitchSize.lg,
                focusNode: focusNode,
                onChanged: (next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      focusNode.requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(value, isTrue);
    });

    testWidgets('exposes toggled Semantics, WidgetStateProperty, and debugFill',
        (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        _wrap(
          FluxSwitch(
            value: true,
            semanticLabel: 'Dark mode',
            trackColor: const WidgetStatePropertyAll<Color>(Colors.teal),
            thumbColor: const WidgetStatePropertyAll<Color>(Colors.white),
            onChanged: (_) {},
          ),
        ),
      );

      expect(find.bySemanticsLabel('Dark mode'), findsOneWidget);

      final widget = tester.widget<FluxSwitch>(find.byType(FluxSwitch));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'size'), isTrue);

      handle.dispose();
    });

    test('FluxSwitchTheme supports copyWith, lerp, and equality', () {
      final a = FluxSwitchTheme.regular();
      final b = a.copyWith(trackWidthMd: 50, thumbPadding: 4);
      expect(a, isNot(equals(b)));
      expect(a.lerp(b, 0.5).trackWidthMd, 46);
    });
  });
}
