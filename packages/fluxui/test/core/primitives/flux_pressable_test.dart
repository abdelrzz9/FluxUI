import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: AppTheme.light(),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('FluxPressableStyle', () {
    test('supports equality, copyWith, merge, and all factory', () {
      final a = FluxPressableStyle.all(
        backgroundColor: Colors.blue,
        elevation: 2,
      );
      final b = a.copyWith(elevation: const WidgetStatePropertyAll<double?>(4));
      final merged = a.merge(
        FluxPressableStyle.all(foregroundColor: Colors.white),
      );

      expect(a, isNot(equals(b)));
      expect(a.backgroundColor?.resolve(const <WidgetState>{}), Colors.blue);
      expect(b.elevation?.resolve(const <WidgetState>{}), 4);
      expect(
          merged.backgroundColor?.resolve(const <WidgetState>{}), Colors.blue);
      expect(
        merged.foregroundColor?.resolve(const <WidgetState>{}),
        Colors.white,
      );
    });

    test('debugFillProperties includes style fields', () {
      final style = FluxPressableStyle.all(backgroundColor: Colors.red);
      final builder = DiagnosticPropertiesBuilder();
      style.debugFillProperties(builder);

      expect(
        builder.properties.any((p) => p.name == 'backgroundColor'),
        isTrue,
      );
    });
  });

  group('FluxPressable', () {
    testWidgets('handles tap, longPress, pressIn, and pressOut callbacks', (
      tester,
    ) async {
      var tapped = 0;
      var longPressed = 0;
      var pressIn = 0;
      var pressOut = 0;

      await tester.pumpWidget(
        _wrap(
          FluxPressable(
            onTap: () => tapped++,
            onLongPress: () => longPressed++,
            onPressIn: () => pressIn++,
            onPressOut: () => pressOut++,
            child: const Text('Press me'),
          ),
        ),
      );

      await tester.tap(find.text('Press me'));
      await tester.pump();
      expect(tapped, 1);
      expect(pressIn, 1);
      expect(pressOut, 1);

      await tester.longPress(find.text('Press me'));
      await tester.pump();
      expect(longPressed, 1);
    });

    testWidgets('tracks hover state and exposes WidgetState set to builder', (
      tester,
    ) async {
      bool? lastHover;
      Set<WidgetState> latestStates = const <WidgetState>{};

      await tester.pumpWidget(
        _wrap(
          FluxPressable(
            onTap: () {},
            onHover: (hovered) => lastHover = hovered,
            builder: (context, states, child) {
              latestStates = states;
              return Container(
                width: 120,
                height: 48,
                color: states.contains(WidgetState.hovered)
                    ? Colors.green
                    : Colors.grey,
                child: child,
              );
            },
            child: const Text('Hover me'),
          ),
        ),
      );

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);

      await gesture.moveTo(tester.getCenter(find.text('Hover me')));
      await tester.pump();

      expect(lastHover, isTrue);
      expect(latestStates.contains(WidgetState.hovered), isTrue);

      await gesture.moveTo(const Offset(500, 500));
      await tester.pump();

      expect(lastHover, isFalse);
      expect(latestStates.contains(WidgetState.hovered), isFalse);
    });

    testWidgets('handles focus changes and keyboard activation (Enter/Space)', (
      tester,
    ) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      bool? focused;
      var activations = 0;

      await tester.pumpWidget(
        _wrap(
          FluxPressable(
            focusNode: focusNode,
            onFocusChange: (value) => focused = value,
            onTap: () => activations++,
            child: const Text('Focus me'),
          ),
        ),
      );

      focusNode.requestFocus();
      await tester.pump();
      expect(focused, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(activations, 1);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(activations, 2);
    });

    testWidgets('respects disabled state and prevents callbacks', (
      tester,
    ) async {
      var tapped = 0;
      Set<WidgetState> latestStates = const <WidgetState>{};

      await tester.pumpWidget(
        _wrap(
          FluxPressable(
            enabled: false,
            onTap: () => tapped++,
            builder: (context, states, child) {
              latestStates = states;
              return child!;
            },
            child: const Text('Disabled'),
          ),
        ),
      );

      expect(latestStates.contains(WidgetState.disabled), isTrue);
      await tester.tap(find.text('Disabled'));
      await tester.pump();
      expect(tapped, 0);
    });

    testWidgets('resolves WidgetStateProperty style properties and cursor', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          FluxPressable(
            onTap: () {},
            backgroundColor: WidgetStateProperty.resolveWith<Color?>(
              (states) => states.contains(WidgetState.pressed)
                  ? Colors.red
                  : Colors.blue,
            ),
            foregroundColor: const WidgetStatePropertyAll<Color?>(Colors.white),
            elevation: const WidgetStatePropertyAll<double?>(4),
            borderRadius: const WidgetStatePropertyAll<BorderRadiusGeometry?>(
              BorderRadius.all(Radius.circular(12)),
            ),
            padding: const WidgetStatePropertyAll<EdgeInsetsGeometry?>(
              EdgeInsets.all(16),
            ),
            child: const Text('Styled'),
          ),
        ),
      );

      final mouseRegion = tester.widget<MouseRegion>(
        find
            .descendant(
              of: find.byType(FluxPressable),
              matching: find.byType(MouseRegion),
            )
            .first,
      );
      expect(mouseRegion.cursor, SystemMouseCursors.click);
    });

    testWidgets('exposes Semantics and debugFillProperties', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        _wrap(
          FluxPressable(
            onTap: () {},
            semanticLabel: 'Submit order',
            child: const Text('Submit'),
          ),
        ),
      );

      expect(find.bySemanticsLabel('Submit order'), findsOneWidget);

      final widget = tester.widget<FluxPressable>(find.byType(FluxPressable));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(
        builder.properties.any((p) => p.name == 'semanticLabel'),
        isTrue,
      );

      handle.dispose();
    });
  });
}
