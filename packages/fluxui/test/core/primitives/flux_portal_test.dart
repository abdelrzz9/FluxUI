import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: FluxThemeData.light().toThemeData(),
    home: Scaffold(body: child),
  );
}

void main() {
  group('FluxPortal', () {
    testWidgets('inserts and removes overlay entry with animations', (
      tester,
    ) async {
      var exited = false;

      await tester.pumpWidget(
        _wrap(
          FluxPortal(
            visible: true,
            onExited: () => exited = true,
            portalBuilder: (_) => const Center(child: Text('Portal Body')),
            child: const Text('Anchor'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Anchor'), findsOneWidget);
      expect(find.text('Portal Body'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          FluxPortal(
            visible: false,
            onExited: () => exited = true,
            portalBuilder: (_) => const Center(child: Text('Portal Body')),
            child: const Text('Anchor'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Portal Body'), findsNothing);
      expect(exited, isTrue);
    });

    testWidgets('invokes onTapOutside when barrier is tapped', (tester) async {
      var dismissed = false;

      await tester.pumpWidget(
        _wrap(
          FluxPortal(
            visible: true,
            onTapOutside: () => dismissed = true,
            portalBuilder: (_) => const Align(
              alignment: Alignment.topLeft,
              child: SizedBox(width: 100, height: 100, child: Text('Menu')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tapAt(const Offset(400, 400));
      await tester.pump();

      expect(dismissed, isTrue);
    });

    testWidgets('supports nested portals and cleans up on dispose', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          FluxPortal(
            visible: true,
            zIndex: 1,
            portalBuilder: (_) => FluxPortal(
              visible: true,
              zIndex: 10,
              portalBuilder: (_) => const Center(child: Text('Nested Portal')),
              child: const Center(child: Text('Outer Portal')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Outer Portal'), findsOneWidget);
      expect(find.text('Nested Portal'), findsOneWidget);

      await tester.pumpWidget(_wrap(const SizedBox.shrink()));
      await tester.pumpAndSettle();

      expect(find.text('Outer Portal'), findsNothing);
      expect(find.text('Nested Portal'), findsNothing);
    });
  });
}
