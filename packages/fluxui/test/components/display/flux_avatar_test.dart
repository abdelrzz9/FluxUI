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
  group('FluxAvatar & FluxBadge', () {
    testWidgets('derives initials from name and supports fallback icon', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const FluxAvatar(name: 'Ada Lovelace', size: FluxAvatarSize.lg)),
      );
      expect(find.text('AL'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(const FluxAvatar(size: FluxAvatarSize.sm)),
      );
      expect(find.byIcon(Icons.person_rounded), findsOneWidget);
    });

    testWidgets('supports FluxBadge overlay, onTap, Hero, and Semantics', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      var tapped = 0;

      await tester.pumpWidget(
        _wrap(
          FluxAvatar(
            name: 'Grace Hopper',
            size: FluxAvatarSize.xl,
            heroTag: 'avatar-hero',
            badge: const FluxBadge.dot(variant: FluxBadgeVariant.success),
            onTap: () => tapped++,
          ),
        ),
      );

      expect(find.byType(FluxBadge), findsOneWidget);
      expect(find.byType(Hero), findsOneWidget);
      expect(find.bySemanticsLabel('Grace Hopper'), findsOneWidget);

      await tester.tap(find.byType(FluxAvatar));
      await tester.pumpAndSettle();
      expect(tapped, 1);

      final widget = tester.widget<FluxAvatar>(find.byType(FluxAvatar));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'size'), isTrue);
      expect(builder.properties.any((p) => p.name == 'heroTag'), isTrue);

      handle.dispose();
    });

    test('FluxAvatarTheme supports copyWith, lerp, and equality', () {
      final a = FluxAvatarTheme.regular();
      final b = a.copyWith(sizeMd: 48, borderWidth: 4);
      expect(a, isNot(equals(b)));
      expect(a.lerp(b, 0.5).sizeMd, 44);
    });
  });
}
