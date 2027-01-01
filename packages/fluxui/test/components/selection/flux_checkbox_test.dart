import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
  group('FluxCheckbox', () {
    testWidgets('supports uncontrolled toggling and label/description widgets',
        (tester) async {
      bool? lastValue;

      await tester.pumpWidget(
        _wrap(
          FluxCheckbox(
            label: const Text('Accept terms'),
            description: const Text('Required to continue'),
            onChanged: (v) => lastValue = v,
          ),
        ),
      );

      await tester.tap(find.text('Accept terms'));
      await tester.pumpAndSettle();
      expect(lastValue, isTrue);

      await tester.tap(find.text('Accept terms'));
      await tester.pumpAndSettle();
      expect(lastValue, isFalse);
    });

    testWidgets('supports tristate cycling (false -> true -> null -> false)', (
      tester,
    ) async {
      bool? state = false;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxCheckbox(
                value: state,
                tristate: true,
                onChanged: (next) => setState(() => state = next),
              );
            },
          ),
        ),
      );

      await tester.tap(find.byType(FluxCheckbox));
      await tester.pumpAndSettle();
      expect(state, isTrue);

      await tester.tap(find.byType(FluxCheckbox));
      await tester.pumpAndSettle();
      expect(state, isNull);
      expect(find.byIcon(FluxIcons.minus.iconData), findsOneWidget);

      await tester.tap(find.byType(FluxCheckbox));
      await tester.pumpAndSettle();
      expect(state, isFalse);
    });

    testWidgets('renders disabled indeterminate checkbox without toggling', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FluxCheckbox(
            value: null,
            tristate: true,
          ),
        ),
      );

      expect(find.byIcon(FluxIcons.minus.iconData), findsOneWidget);
      await tester.tap(find.byType(FluxCheckbox));
      await tester.pumpAndSettle();
      expect(find.byIcon(FluxIcons.minus.iconData), findsOneWidget);
    });

    testWidgets('supports all FluxCheckboxSize presets and RTL layout', (
      tester,
    ) async {
      for (final size in FluxCheckboxSize.values) {
        await tester.pumpWidget(
          _wrap(
            FluxCheckbox(
              value: true,
              size: size,
              label: Text(size.name),
              padding: const EdgeInsetsDirectional.only(start: 12),
              onChanged: (_) {},
            ),
            textDirection: TextDirection.rtl,
          ),
        );
        expect(find.text(size.name), findsOneWidget);
      }
    });

    testWidgets('supports FocusNode, onFocusChange, and keyboard activation', (
      tester,
    ) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      bool? focused;
      bool? value = false;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxCheckbox(
                value: value,
                focusNode: focusNode,
                onFocusChange: (f) => focused = f,
                onChanged: (next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      focusNode.requestFocus();
      await tester.pumpAndSettle();
      expect(focused, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(value, isTrue);
    });

    testWidgets('exposes Semantics and debugFillProperties', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        _wrap(
          const FluxCheckbox(
            value: true,
            size: FluxCheckboxSize.lg,
            semanticLabel: 'Newsletter opt-in',
          ),
        ),
      );

      expect(find.bySemanticsLabel('Newsletter opt-in'), findsOneWidget);

      final widget = tester.widget<FluxCheckbox>(find.byType(FluxCheckbox));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'size'), isTrue);
      expect(builder.properties.any((p) => p.name == 'tristate'), isTrue);

      handle.dispose();
    });

    test('FluxCheckboxTheme supports copyWith, lerp, and equality', () {
      final a = FluxCheckboxTheme.regular();
      final b = a.copyWith(
        sizeMd: 24,
        activeColor: Colors.green,
      );
      expect(a, isNot(equals(b)));
      expect(a, equals(FluxCheckboxTheme.regular()));

      final mid = a.lerp(b, 0.5);
      expect(mid.sizeMd, 22);
    });
  });
}
