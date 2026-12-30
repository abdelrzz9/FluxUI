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

class _CounterBox extends StatefulWidget {
  const _CounterBox();

  @override
  State<_CounterBox> createState() => _CounterBoxState();
}

class _CounterBoxState extends State<_CounterBox> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => count++),
      child: Text('count:$count'),
    );
  }
}

void main() {
  group('FluxAnimatedVisibility', () {
    testWidgets('invokes onEntered and onExited callbacks', (tester) async {
      var entered = 0;
      var exited = 0;

      await tester.pumpWidget(
        _wrap(
          FluxAnimatedVisibility(
            visible: true,
            onEntered: () => entered++,
            onExited: () => exited++,
            child: const Text('Hello'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(entered, 1);
      expect(find.text('Hello'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          FluxAnimatedVisibility(
            visible: false,
            onEntered: () => entered++,
            onExited: () => exited++,
            child: const Text('Hello'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(exited, 1);
      expect(find.text('Hello'), findsNothing);
    });

    testWidgets('respects animateFirst: false on initial mount', (
      tester,
    ) async {
      var entered = 0;

      await tester.pumpWidget(
        _wrap(
          FluxAnimatedVisibility(
            visible: true,
            animateFirst: false,
            onEntered: () => entered++,
            child: const Text('Instant'),
          ),
        ),
      );

      expect(find.text('Instant'), findsOneWidget);
      expect(entered, 0);
    });

    testWidgets('preserves child state when keepAlive is true', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const FluxAnimatedVisibility(
            visible: true,
            keepAlive: true,
            animateFirst: false,
            child: _CounterBox(),
          ),
        ),
      );

      await tester.tap(find.text('count:0'));
      await tester.pump();
      expect(find.text('count:1'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          const FluxAnimatedVisibility(
            visible: false,
            keepAlive: true,
            child: _CounterBox(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('count:1'), findsNothing);

      await tester.pumpWidget(
        _wrap(
          const FluxAnimatedVisibility(
            visible: true,
            keepAlive: true,
            child: _CounterBox(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('count:1'), findsOneWidget);
    });

    testWidgets('supports fade, scale, slide, size and debugFillProperties', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FluxAnimatedVisibility(
            visible: true,
            enter: FluxVisibilityTransition(
              types: <FluxVisibilityAnimationType>{
                FluxVisibilityAnimationType.fade,
                FluxVisibilityAnimationType.scale,
                FluxVisibilityAnimationType.slideUp,
                FluxVisibilityAnimationType.size,
              },
            ),
            child: Text('Combo'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final root = find.byType(FluxAnimatedVisibility);
      expect(
        find.descendant(of: root, matching: find.byType(FadeTransition)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: root, matching: find.byType(ScaleTransition)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: root, matching: find.byType(SlideTransition)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: root, matching: find.byType(SizeTransition)),
        findsOneWidget,
      );

      final widget = tester.widget<FluxAnimatedVisibility>(
        find.byType(FluxAnimatedVisibility),
      );
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'visible'), isTrue);
    });
  });
}
