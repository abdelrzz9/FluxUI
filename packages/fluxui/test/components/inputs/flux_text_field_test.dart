import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

Widget _wrap(Widget child, {String? restorationScopeId}) {
  return MaterialApp(
    restorationScopeId: restorationScopeId,
    theme: FluxThemeData.light().toThemeData(),
    home: Scaffold(
      body: Center(
        child: SizedBox(width: 320, child: child),
      ),
    ),
  );
}

void main() {
  group('FluxTextField', () {
    testWidgets('supports outlined/filled variants, counter, and onSubmitted', (
      tester,
    ) async {
      String? submitted;

      await tester.pumpWidget(
        _wrap(
          FluxTextField(
            variant: FluxTextFieldVariant.filled,
            label: const Text('Username'),
            hintText: 'Enter username',
            maxLength: 10,
            prefix: const FluxIcon(FluxIcons.search, size: 16),
            onSubmitted: (v) => submitted = v,
          ),
        ),
      );

      expect(find.text('Username'), findsOneWidget);
      expect(find.text('0/10'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'alice');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(find.text('5/10'), findsOneWidget);
      expect(submitted, 'alice');
    });

    testWidgets('supports FluxTextField.password visibility toggle', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FluxTextField.password(
            hintText: 'Password',
          ),
        ),
      );

      var field = tester.widget<TextField>(find.byType(TextField));
      expect(field.obscureText, isTrue);

      await tester.tap(find.byIcon(FluxIcons.eye.iconData));
      await tester.pumpAndSettle();

      field = tester.widget<TextField>(find.byType(TextField));
      expect(field.obscureText, isFalse);
    });

    testWidgets('supports textarea, validation states, FocusNode, and restore',
        (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      bool? focused;

      await tester.pumpWidget(
        _wrap(
          FluxTextField.textarea(
            focusNode: focusNode,
            onFocusChange: (v) => focused = v,
            validationState: FluxFieldValidationState.success,
            helperText: 'Looks great!',
            restorationId: 'bio_field',
          ),
          restorationScopeId: 'app',
        ),
      );

      focusNode.requestFocus();
      await tester.pumpAndSettle();
      expect(focused, isTrue);
      expect(find.text('Looks great!'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Flutter engineer');
      await tester.pumpAndSettle();

      await tester.restartAndRestore();
      final restoredField = tester.widget<TextField>(find.byType(TextField));
      expect(restoredField.controller?.text, 'Flutter engineer');
    });

    testWidgets('exposes debugFillProperties and FluxTextFieldTheme lerp', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FluxTextField(
            validationState: FluxFieldValidationState.warning,
            semanticLabel: 'Email',
          ),
        ),
      );

      final widget = tester.widget<FluxTextField>(find.byType(FluxTextField));
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      expect(
          builder.properties.any((p) => p.name == 'validationState'), isTrue);
      expect(builder.properties.any((p) => p.name == 'variant'), isTrue);

      final a = FluxTextFieldTheme.regular();
      final b = a.copyWith(borderRadius: 16);
      expect(a, isNot(equals(b)));
      expect(a.lerp(b, 0.5).borderRadius, 13);
    });
  });
}
