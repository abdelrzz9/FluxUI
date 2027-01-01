import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: FluxThemeData.light().toThemeData(),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('FluxDropdownMenu', () {
    testWidgets('opens via trigger, invokes item onTap, and closes', (
      tester,
    ) async {
      var opened = false;
      var tapped = false;

      await tester.pumpWidget(
        _wrap(
          FluxDropdownMenu(
            onOpenChange: (v) => opened = v,
            trigger: const Text('Open Menu'),
            items: <Widget>[
              FluxDropdownMenu.group(
                label: const Text('Actions'),
                children: <Widget>[
                  FluxDropdownMenu.item(
                    onTap: () => tapped = true,
                    child: const Text('Profile'),
                  ),
                ],
              ),
              FluxDropdownMenu.separator(),
              FluxDropdownMenu.item(
                destructive: true,
                onTap: () {},
                child: const Text('Delete'),
              ),
            ],
          ),
        ),
      );

      expect(find.text('Profile'), findsNothing);

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();
      expect(opened, isTrue);
      expect(find.text('Actions'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
      expect(opened, isFalse);
      expect(find.text('Profile'), findsNothing);
    });

    testWidgets('supports checkboxItem and radioItem state updates', (
      tester,
    ) async {
      var showGrid = false;
      var sortBy = 'name';

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxDropdownMenu(
                open: true,
                trigger: const Text('Options'),
                items: <Widget>[
                  FluxDropdownMenu.checkboxItem(
                    value: showGrid,
                    onChanged: (v) => setState(() => showGrid = v),
                    child: const Text('Show Grid'),
                  ),
                  FluxDropdownMenu.radioItem<String>(
                    value: 'date',
                    groupValue: sortBy,
                    onChanged: (v) => setState(() => sortBy = v),
                    child: const Text('Sort by Date'),
                  ),
                ],
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Show Grid'));
      await tester.pumpAndSettle();
      expect(showGrid, isTrue);

      await tester.tap(find.text('Sort by Date'));
      await tester.pumpAndSettle();
      expect(sortBy, 'date');
    });

    testWidgets('closes on Escape key and opens hover submenu via FluxPopover',
        (tester) async {
      var isOpen = true;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return FluxDropdownMenu(
                open: isOpen,
                onOpenChange: (v) => setState(() => isOpen = v),
                trigger: const Text('File'),
                items: <Widget>[
                  FluxDropdownMenu.submenu(
                    label: const Text('Share'),
                    items: <Widget>[
                      FluxDropdownMenu.item(
                        onTap: () {},
                        child: const Text('Copy Link'),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(tester.getCenter(find.text('Share')));
      await tester.pumpAndSettle();
      expect(find.text('Copy Link'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(isOpen, isFalse);
    });

    testWidgets('exposes debugFillProperties and FluxDropdownMenuTheme lerp', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          FluxDropdownMenu(
            semanticLabel: 'Account menu',
            trigger: const Text('Account'),
            items: <Widget>[
              FluxDropdownMenu.item(
                onTap: () {},
                child: const Text('Settings'),
              ),
            ],
          ),
        ),
      );

      final widget =
          tester.widget<FluxDropdownMenu>(find.byType(FluxDropdownMenu));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'itemCount'), isTrue);
      expect(builder.properties.any((p) => p.name == 'semanticLabel'), isTrue);

      final a = FluxDropdownMenuTheme.regular();
      final b = a.copyWith(minWidth: 220, elevation: 12);
      expect(a, isNot(equals(b)));
      expect(a.lerp(b, 0.5).minWidth, 200);
    });
  });
}
