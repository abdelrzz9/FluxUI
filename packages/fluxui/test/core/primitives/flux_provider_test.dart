import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

void main() {
  group('FluxProvider', () {
    testWidgets('provides FluxThemeData and registers all ThemeExtensions', (
      tester,
    ) async {
      late FluxColorTheme colors;
      late FluxButtonTheme buttonTheme;
      late FluxThemeData data;

      await tester.pumpWidget(
        FluxProvider(
          colorTheme: FluxColorTheme.light().copyWith(
            primary: const Color(0xFF0D9488),
          ),
          buttonTheme: FluxButtonTheme.regular().copyWith(heightMd: 50),
          child: Builder(
            builder: (context) {
              colors = context.fluxColors;
              buttonTheme = context.fluxButtonTheme;
              data = FluxProvider.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(colors.primary, const Color(0xFF0D9488));
      expect(buttonTheme.heightMd, 50);
      expect(data.colors.primary, const Color(0xFF0D9488));
    });

    testWidgets('configures Directionality automatically for RTL locales', (
      tester,
    ) async {
      late TextDirection dir;

      await tester.pumpWidget(
        FluxProvider(
          locale: const Locale('ar'),
          child: Builder(
            builder: (context) {
              dir = Directionality.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(dir, TextDirection.rtl);
    });

    testWidgets('supports brightness override, MediaQuery, and copyWith', (
      tester,
    ) async {
      late Brightness brightness;
      late double width;
      late FluxBreakpoints bps;

      final provider = FluxProvider(
        brightness: Brightness.dark,
        breakpoints: const FluxBreakpoints(md: 800),
        mediaQueryData: (data) => data.copyWith(size: const Size(1024, 768)),
        child: Builder(
          builder: (context) {
            brightness = context.fluxColors.brightness;
            width = MediaQuery.of(context).size.width;
            bps = FluxProvider.breakpointsOf(context);
            return const SizedBox.shrink();
          },
        ),
      );

      await tester.pumpWidget(provider);
      expect(brightness, Brightness.dark);
      expect(width, 1024);
      expect(bps.md, 800);

      final updated = provider.copyWith(brightness: Brightness.light);
      await tester.pumpWidget(updated);
      expect(brightness, Brightness.light);
    });
  });
}
