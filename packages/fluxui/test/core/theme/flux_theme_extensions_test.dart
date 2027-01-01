import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

void main() {
  group('Flux Theme Extensions', () {
    test('FluxColorTheme supports equality, copyWith, merge, and lerp', () {
      final light = FluxColorTheme.light();
      final dark = FluxColorTheme.dark();

      expect(light, equals(FluxColorTheme.light()));
      expect(light.hashCode, equals(FluxColorTheme.light().hashCode));
      expect(light, isNot(equals(dark)));

      final modified = light.copyWith(primary: Colors.purple);
      expect(modified.primary, Colors.purple);
      expect(light.merge(modified), equals(modified));
      expect(light.merge(null), equals(light));

      final mid = light.lerp(dark, 0.5);
      expect(mid.primary, Color.lerp(light.primary, dark.primary, 0.5));
      expect(light.lerp(dark, 0.0), equals(light));
      expect(light.lerp(dark, 1.0), equals(dark));
    });

    test('FluxTypographyTheme supports equality, copyWith, and lerp', () {
      final a = FluxTypographyTheme.regular();
      final b = a.copyWith(
        headerXl: a.headerXl.copyWith(fontSize: 64),
        monospaceFontFamily: 'JetBrains Mono',
      );

      expect(a, isNot(equals(b)));
      expect(b.code.fontFamily, 'JetBrains Mono');

      final mid = a.lerp(b, 0.5);
      expect(mid.headerXl.fontSize, closeTo(56, 0.01));
    });

    test('FluxShapeTheme, FluxSpacingTheme, and FluxShadowTheme lerp cleanly',
        () {
      final shapeA = FluxShapeTheme.regular();
      final shapeB = shapeA.copyWith(md: 16, focusRingWidth: 4);
      expect(shapeA.lerp(shapeB, 0.5).md, closeTo(12, 0.01));
      expect(shapeA.lerp(shapeB, 0.5).focusRingWidth, closeTo(3, 0.01));

      final spacingA = FluxSpacingTheme.regular();
      final spacingB = spacingA.copyWith(md: 24);
      expect(spacingA.lerp(spacingB, 0.5).md, closeTo(20, 0.01));

      final shadowLight = FluxShadowTheme.light();
      final shadowDark = FluxShadowTheme.dark();
      expect(shadowLight, isNot(equals(shadowDark)));
      expect(
          shadowLight.lerp(shadowDark, 0.5).md.length, shadowLight.md.length);
    });

    test('FluxAnimationTheme and FluxIconTheme support copyWith and lerp', () {
      final animRegular = FluxAnimationTheme.regular();
      final animReduced = FluxAnimationTheme.reduced();
      expect(animRegular.lerp(animReduced, 0.5).fast.inMilliseconds, 75);

      final iconLight = FluxIconTheme.light();
      final iconDark = FluxIconTheme.dark().copyWith(md: 28);
      final iconMid = iconLight.lerp(iconDark, 0.5);
      expect(iconMid.md, closeTo(24, 0.01));
    });

    test('Component-scoped themes support copyWith, equality, and lerp', () {
      final btnA = FluxButtonTheme.regular();
      final btnB = btnA.copyWith(heightMd: 52);
      expect(btnA.lerp(btnB, 0.5).heightMd, closeTo(48, 0.01));

      final cardA = FluxCardTheme.regular();
      final cardB = cardA.copyWith(elevation: 8);
      expect(cardA.lerp(cardB, 0.5).elevation, closeTo(5, 0.01));

      final inputA = FluxInputTheme.regular();
      final inputB = inputA.copyWith(minHeight: 56);
      expect(inputA.lerp(inputB, 0.5).minHeight, closeTo(50, 0.01));

      final navA = FluxNavigationTheme.regular();
      final navB = navA.copyWith(indicatorHeight: 4);
      expect(navA.lerp(navB, 0.5).indicatorHeight, closeTo(3, 0.01));

      final overlayA = FluxOverlayTheme.regular();
      final overlayB = overlayA.copyWith(elevation: 16);
      expect(overlayA.lerp(overlayB, 0.5).elevation, closeTo(12, 0.01));
    });

    testWidgets('BuildContext extensions resolve registered extensions', (
      tester,
    ) async {
      late FluxColorTheme colors;
      late FluxTypographyTheme typography;
      late FluxButtonTheme buttonTheme;
      late FluxIconTheme iconTheme;

      final custom = FluxThemeData.light().copyWith(
        colors:
            FluxColorTheme.light().copyWith(primary: const Color(0xFF9333EA)),
        button: FluxButtonTheme.regular().copyWith(borderRadius: 16),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: custom.toThemeData(),
          home: Builder(
            builder: (context) {
              colors = context.fluxColors;
              typography = context.fluxTypography;
              buttonTheme = context.fluxButtonTheme;
              iconTheme = context.fluxIcons;
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(colors.primary, const Color(0xFF9333EA));
      expect(typography.headerXl.fontSize, 48);
      expect(buttonTheme.borderRadius, 16);
      expect(iconTheme.md, 20);
    });

    test('FluxThemeData registers and lerps all component ThemeExtensions', () {
      final a = FluxThemeData.light();
      final b = a.copyWith(
        avatar: FluxAvatarTheme.regular().copyWith(sizeMd: 48),
        checkbox: FluxCheckboxTheme.regular().copyWith(sizeMd: 24),
        dropdownMenu: FluxDropdownMenuTheme.regular().copyWith(minWidth: 220),
        inputOtp: FluxInputOtpTheme.regular().copyWith(slotWidth: 56),
        radio: FluxRadioTheme.regular().copyWith(sizeMd: 24),
        select: FluxSelectTheme.regular().copyWith(maxMenuHeight: 320),
        slider: FluxSliderTheme.regular().copyWith(trackHeight: 10),
        switchTheme: FluxSwitchTheme.regular().copyWith(trackWidthMd: 50),
        textField: FluxTextFieldTheme.regular().copyWith(borderRadius: 14),
      );

      final themeData = b.toThemeData();
      expect(themeData.extension<FluxAvatarTheme>()?.sizeMd, 48);
      expect(themeData.extension<FluxCheckboxTheme>()?.sizeMd, 24);
      expect(themeData.extension<FluxDropdownMenuTheme>()?.minWidth, 220);
      expect(themeData.extension<FluxInputOtpTheme>()?.slotWidth, 56);
      expect(themeData.extension<FluxRadioTheme>()?.sizeMd, 24);
      expect(themeData.extension<FluxSelectTheme>()?.maxMenuHeight, 320);
      expect(themeData.extension<FluxSliderTheme>()?.trackHeight, 10);
      expect(themeData.extension<FluxSwitchTheme>()?.trackWidthMd, 50);
      expect(themeData.extension<FluxTextFieldTheme>()?.borderRadius, 14);

      final mid = FluxThemeData.lerp(a, b, 0.5);
      expect(mid.avatar.sizeMd, 44);
      expect(mid.checkbox.sizeMd, 22);
      expect(mid.dropdownMenu.minWidth, 200);
      expect(mid.inputOtp.slotWidth, 52);
      expect(mid.radio.sizeMd, 22);
      expect(mid.select.maxMenuHeight, 300);
      expect(mid.slider.trackHeight, 8);
      expect(mid.switchTheme.trackWidthMd, 46);
      expect(mid.textField.borderRadius, 12);
    });
  });
}
