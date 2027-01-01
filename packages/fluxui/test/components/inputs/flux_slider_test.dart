import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child, {TextDirection textDirection = TextDirection.ltr}) {
  return MaterialApp(
    theme: FluxThemeData.light().toThemeData(),
    home: Directionality(
      textDirection: textDirection,
      child: Scaffold(
        body: Center(
          child: SizedBox(width: 240, child: child),
        ),
      ),
    ),
  );
}

void main() {
  group('FluxSlider', () {
    testWidgets('supports single-thumb continuous and discrete step updates', (
      tester,
    ) async {
      var value = 20.0;
      double? started;
      double? ended;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxSlider(
                value: value,
                min: 0,
                max: 100,
                step: 10,
                onChangeStart: (v) => started = v,
                onChanged: (v) => setState(() => value = v),
                onChangeEnd: (v) => ended = v,
              );
            },
          ),
        ),
      );

      final rect = tester.getRect(find.byType(FluxSlider));
      await tester.tapAt(Offset(rect.left + rect.width * 0.5, rect.center.dy));
      await tester.pumpAndSettle();

      expect(value, 50.0);
      expect(started, 50.0);
      expect(ended, 50.0);
    });

    testWidgets('supports dual-thumb FluxSlider.range mode', (tester) async {
      var range = const RangeValues(20, 80);

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxSlider.range(
                values: range,
                min: 0,
                max: 100,
                divisions: 10,
                onChanged: (next) => setState(() => range = next),
              );
            },
          ),
        ),
      );

      final rect = tester.getRect(find.byType(FluxSlider));
      await tester.tapAt(Offset(rect.left + rect.width * 0.9, rect.center.dy));
      await tester.pumpAndSettle();

      expect(range.start, 20);
      expect(range.end, greaterThanOrEqualTo(80));
    });

    testWidgets('supports keyboard adjustment and RTL reversal', (
      tester,
    ) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      var value = 50.0;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxSlider(
                value: value,
                min: 0,
                max: 100,
                step: 10,
                focusNode: focusNode,
                onChanged: (v) => setState(() => value = v),
              );
            },
          ),
          textDirection: TextDirection.rtl,
        ),
      );

      focusNode.requestFocus();
      await tester.pumpAndSettle();

      // In RTL, ArrowLeft increases value and ArrowRight decreases value.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(value, 60.0);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(value, 50.0);
    });

    testWidgets('exposes slider Semantics, tooltip, and debugFillProperties', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);

      await tester.pumpWidget(
        _wrap(
          FluxSlider(
            value: 40,
            min: 0,
            max: 100,
            step: 5,
            focusNode: focusNode,
            semanticLabel: 'Volume',
            onChanged: (_) {},
          ),
        ),
      );

      focusNode.requestFocus();
      await tester.pumpAndSettle();
      expect(find.text('40'), findsOneWidget);
      expect(find.bySemanticsLabel('Volume'), findsOneWidget);

      final widget = tester.widget<FluxSlider>(find.byType(FluxSlider));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'min'), isTrue);
      expect(builder.properties.any((p) => p.name == 'max'), isTrue);

      handle.dispose();
    });

    test('FluxSliderTheme supports copyWith, lerp, and equality', () {
      final a = FluxSliderTheme.regular();
      final b = a.copyWith(trackHeight: 10, thumbSize: 24);
      expect(a, isNot(equals(b)));
      expect(a.lerp(b, 0.5).trackHeight, 8);
    });
  });
}
