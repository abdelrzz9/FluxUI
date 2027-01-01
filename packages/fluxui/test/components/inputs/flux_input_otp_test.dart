import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(
  Widget child, {
  TextDirection textDirection = TextDirection.ltr,
  String? restorationScopeId,
}) {
  return MaterialApp(
    restorationScopeId: restorationScopeId,
    theme: FluxThemeData.light().toThemeData(),
    home: Directionality(
      textDirection: textDirection,
      child: Scaffold(body: Center(child: child)),
    ),
  );
}

void main() {
  group('FluxInputOtp', () {
    testWidgets('enters digits across slots and invokes onCompleted', (
      tester,
    ) async {
      final changes = <String>[];
      String? completed;

      await tester.pumpWidget(
        _wrap(
          FluxInputOtp(
            length: 4,
            onChanged: changes.add,
            onCompleted: (v) => completed = v,
          ),
        ),
      );

      final fields = find.byType(TextField);
      expect(fields, findsNWidgets(4));

      await tester.enterText(fields.at(0), '1');
      await tester.enterText(fields.at(1), '2');
      await tester.enterText(fields.at(2), '3');
      await tester.enterText(fields.at(3), '4');
      await tester.pumpAndSettle();

      expect(changes.last, '1234');
      expect(completed, '1234');
    });

    testWidgets('distributes multi-character paste and triggers onCompleted', (
      tester,
    ) async {
      String? completed;

      await tester.pumpWidget(
        _wrap(
          FluxInputOtp(
            length: 6,
            onCompleted: (v) => completed = v,
          ),
        ),
      );

      await tester.enterText(find.byType(TextField).first, '987654');
      await tester.pumpAndSettle();

      expect(completed, '987654');
    });

    testWidgets('pastes from system clipboard via pasteFromClipboard()', (
      tester,
    ) async {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.getData') {
            return <String, dynamic>{'text': '4321'};
          }
          return null;
        },
      );
      addTearDown(() {
        tester.binding.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null);
      });

      final key = GlobalKey<FluxInputOtpState>();
      String? completed;

      await tester.pumpWidget(
        _wrap(
          FluxInputOtp(
            key: key,
            length: 4,
            onCompleted: (v) => completed = v,
          ),
        ),
      );

      await key.currentState!.pasteFromClipboard();
      await tester.pumpAndSettle();

      expect(completed, '4321');
    });

    testWidgets('supports alphanumeric keyboardType and RTL layout', (
      tester,
    ) async {
      String? completed;

      await tester.pumpWidget(
        _wrap(
          FluxInputOtp(
            length: 4,
            keyboardType: TextInputType.text,
            onCompleted: (v) => completed = v,
          ),
          textDirection: TextDirection.rtl,
        ),
      );

      await tester.enterText(find.byType(TextField).first, 'A1B2');
      await tester.pumpAndSettle();
      expect(completed, 'A1B2');
    });

    testWidgets('restores state using restorationId', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const FluxInputOtp(
            length: 4,
            restorationId: 'login_otp',
          ),
          restorationScopeId: 'app',
        ),
      );

      await tester.enterText(find.byType(TextField).first, '5678');
      await tester.pumpAndSettle();

      await tester.restartAndRestore();

      final firstField = tester.widget<TextField>(find.byType(TextField).at(0));
      final lastField = tester.widget<TextField>(find.byType(TextField).at(3));
      expect(firstField.controller?.text, '5');
      expect(lastField.controller?.text, '8');
    });

    testWidgets('exposes per-slot Semantics and debugFillProperties', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        _wrap(
          const FluxInputOtp(
            length: 4,
            restorationId: 'otp_id',
            hasError: true,
          ),
        ),
      );

      expect(find.bySemanticsLabel('OTP slot 1 of 4'), findsOneWidget);
      expect(find.bySemanticsLabel('OTP slot 4 of 4'), findsOneWidget);

      final widget = tester.widget<FluxInputOtp>(find.byType(FluxInputOtp));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(builder.properties.any((p) => p.name == 'length'), isTrue);
      expect(builder.properties.any((p) => p.name == 'restorationId'), isTrue);
      expect(builder.properties.any((p) => p.name == 'hasError'), isTrue);

      handle.dispose();
    });

    test('FluxInputOtpTheme supports copyWith, lerp, and equality', () {
      final a = FluxInputOtpTheme.regular();
      final b = a.copyWith(slotWidth: 56, focusedBorderColor: Colors.blue);
      expect(a, isNot(equals(b)));
      expect(a, equals(FluxInputOtpTheme.regular()));
      expect(a.lerp(b, 0.5).slotWidth, 52);
    });
  });
}
