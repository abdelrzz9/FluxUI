import 'package:flutter_test/flutter_test.dart';
import 'package:fluxui_kit/fluxui_kit.dart';

void main() {
  group('FluxTypographyTheme <-> Material 3 TextTheme mapping', () {
    test('toTextTheme maps all 10 header and paragraph tokens', () {
      final typo = FluxTypographyTheme.regular(
        monospaceFontFamily: 'Fira Code',
      );
      final textTheme = typo.toTextTheme();

      expect(textTheme.displayLarge, typo.headerXl);
      expect(textTheme.displayMedium, typo.headerLg);
      expect(textTheme.displaySmall, typo.headerMd);
      expect(textTheme.headlineLarge, typo.headerSm);
      expect(textTheme.headlineMedium, typo.headerXs);
      expect(textTheme.titleLarge, typo.paragraphXl);
      expect(textTheme.titleMedium, typo.paragraphLg);
      expect(textTheme.bodyLarge, typo.paragraphMd);
      expect(textTheme.bodyMedium, typo.paragraphSm);
      expect(textTheme.bodySmall, typo.paragraphXs);
      expect(typo.code.fontFamily, 'Fira Code');
    });

    test('fromTextTheme adapts Material 3 TextTheme cleanly', () {
      final original = FluxTypographyTheme.regular();
      final roundTrip = FluxTypographyTheme.fromTextTheme(
        original.toTextTheme(),
      );

      expect(roundTrip.headerXl, original.headerXl);
      expect(roundTrip.paragraphMd, original.paragraphMd);
      expect(roundTrip.paragraphXs, original.paragraphXs);
    });
  });
}
