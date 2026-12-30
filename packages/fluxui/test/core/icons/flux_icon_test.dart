import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child, {FluxThemeData? theme, double textScale = 1.0}) {
  return MaterialApp(
    theme: (theme ?? FluxThemeData.light()).toThemeData(),
    home: MediaQuery(
      data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
      child: Scaffold(body: Center(child: child)),
    ),
  );
}

void main() {
  group('FluxIcon & FluxIcons', () {
    testWidgets('accepts both FluxIconData and standard IconData', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const Row(
            children: <Widget>[
              FluxIcon(FluxIcons.search),
              FluxIcon(Icons.star),
            ],
          ),
        ),
      );

      final icons = tester.widgetList<Icon>(find.byType(Icon)).toList();
      expect(icons.length, 2);
      expect(icons[0].icon, FluxIcons.search.iconData);
      expect(icons[0].semanticLabel, 'Search');
      expect(icons[1].icon, Icons.star);
    });

    testWidgets('reads size and color from FluxIconTheme and FluxColorTheme', (
      tester,
    ) async {
      final theme = FluxThemeData.light().copyWith(
        icons: FluxIconTheme.light().copyWith(lg: 30),
        colors: FluxColorTheme.light().copyWith(destructive: Colors.redAccent),
      );

      await tester.pumpWidget(
        _wrap(
          const FluxIcon(
            FluxIcons.trash,
            sizeToken: FluxIconSize.lg,
            tone: FluxIconTone.destructive,
          ),
          theme: theme,
        ),
      );

      final icon = tester.widget<Icon>(find.byType(Icon));
      expect(icon.size, 30);
      expect(icon.color, Colors.redAccent);
    });

    testWidgets('supports WidgetStateProperty dynamic coloring and sizing', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          FluxIcon(
            FluxIcons.check,
            states: const <WidgetState>{WidgetState.hovered},
            colorProperty: WidgetStateProperty.resolveWith<Color?>(
              (states) => states.contains(WidgetState.hovered)
                  ? Colors.teal
                  : Colors.grey,
            ),
            sizeProperty: WidgetStateProperty.resolveWith<double?>(
              (states) => states.contains(WidgetState.hovered) ? 28 : 20,
            ),
          ),
        ),
      );

      final icon = tester.widget<Icon>(find.byType(Icon));
      expect(icon.color, Colors.teal);
      expect(icon.size, 28);
    });

    testWidgets('respects applyTextScaleFactor and debugFillProperties', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FluxIcon(
            FluxIcons.info,
            size: 20,
            applyTextScaleFactor: true,
            semanticLabel: 'Custom info',
          ),
          textScale: 1.5,
        ),
      );

      final icon = tester.widget<Icon>(find.byType(Icon));
      expect(icon.size, closeTo(30, 0.01));
      expect(icon.semanticLabel, 'Custom info');

      final widget = tester.widget<FluxIcon>(find.byType(FluxIcon));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'sizeToken'), isTrue);
    });
  });
}
