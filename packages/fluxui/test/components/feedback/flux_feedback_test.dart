import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: FluxThemeData.light().toThemeData(),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('FluxAlert, FluxDialog, and FluxToast', () {
    testWidgets('FluxAlert renders all variants and supports onDismiss', (
      tester,
    ) async {
      var dismissed = false;

      for (final variant in FluxAlertVariant.values) {
        await tester.pumpWidget(
          _wrap(
            FluxAlert(
              variant: variant,
              title: Text(variant.name),
              description: const Text('Alert body'),
              onDismiss: () => dismissed = true,
            ),
          ),
        );
        expect(find.text(variant.name), findsOneWidget);
      }

      await tester.tap(find.byIcon(FluxIcons.close.iconData).last);
      await tester.pumpAndSettle();
      expect(dismissed, isTrue);
    });

    testWidgets('FluxDialog.confirm resolves true when confirmed', (
      tester,
    ) async {
      bool? result;

      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (context) {
              return FluxButton(
                onPressed: () async {
                  result = await FluxDialog.confirm(
                    context: context,
                    title: 'Delete item?',
                    description: 'This cannot be undone.',
                    confirmLabel: 'Delete',
                    destructive: true,
                  );
                },
                child: const Text('Open Dialog'),
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('Open Dialog'));
      await tester.pumpAndSettle();
      expect(find.text('Delete item?'), findsOneWidget);

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(result, isTrue);
    });

    testWidgets('FluxToast.show displays toast and supports action + dismiss', (
      tester,
    ) async {
      var actionClicked = false;
      FluxToastHandle? handle;

      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (context) {
              return FluxButton(
                onPressed: () {
                  handle = FluxToast.show(
                    context,
                    title: 'Saved',
                    message: 'Changes published',
                    variant: FluxToastVariant.success,
                    actionLabel: 'Undo',
                    duration: Duration.zero,
                    onAction: () => actionClicked = true,
                  );
                },
                child: const Text('Show Toast'),
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('Show Toast'));
      await tester.pumpAndSettle();
      expect(find.text('Saved'), findsOneWidget);
      expect(find.text('Changes published'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(actionClicked, isTrue);
      expect(handle?.isDismissed, isTrue);
      expect(find.text('Changes published'), findsNothing);
    });
  });
}
