import 'package:flutter/material.dart';

import '../primitives/flux_provider.dart';
import '../theme/extensions/index.dart';

/// Direct [ThemeData] accessors for each focused FluxUI [ThemeExtension],
/// returning sensible light/dark defaults when an extension has not been
/// explicitly registered.
extension FluxThemeDataExtensions on ThemeData {
  bool get _isDark => brightness == Brightness.dark;

  FluxColorTheme get fluxColors =>
      extension<FluxColorTheme>() ??
      (_isDark ? FluxColorTheme.dark() : FluxColorTheme.light());

  FluxTypographyTheme get fluxTypography =>
      extension<FluxTypographyTheme>() ?? FluxTypographyTheme.regular();

  FluxShapeTheme get fluxShape =>
      extension<FluxShapeTheme>() ?? FluxShapeTheme.regular();

  FluxSpacingTheme get fluxSpacing =>
      extension<FluxSpacingTheme>() ?? FluxSpacingTheme.regular();

  FluxShadowTheme get fluxShadows =>
      extension<FluxShadowTheme>() ??
      (_isDark ? FluxShadowTheme.dark() : FluxShadowTheme.light());

  FluxAnimationTheme get fluxAnimation =>
      extension<FluxAnimationTheme>() ?? FluxAnimationTheme.regular();

  FluxAvatarTheme get fluxAvatarTheme =>
      extension<FluxAvatarTheme>() ?? FluxAvatarTheme.regular();

  FluxIconTheme get fluxIcons =>
      extension<FluxIconTheme>() ??
      (_isDark ? FluxIconTheme.dark() : FluxIconTheme.light());

  FluxButtonTheme get fluxButtonTheme =>
      extension<FluxButtonTheme>() ?? FluxButtonTheme.regular();

  FluxCardTheme get fluxCardTheme =>
      extension<FluxCardTheme>() ?? FluxCardTheme.regular();

  FluxCheckboxTheme get fluxCheckboxTheme =>
      extension<FluxCheckboxTheme>() ?? FluxCheckboxTheme.regular();

  FluxDropdownMenuTheme get fluxDropdownMenuTheme =>
      extension<FluxDropdownMenuTheme>() ?? FluxDropdownMenuTheme.regular();

  FluxInputOtpTheme get fluxInputOtpTheme =>
      extension<FluxInputOtpTheme>() ?? FluxInputOtpTheme.regular();

  FluxInputTheme get fluxInputTheme =>
      extension<FluxInputTheme>() ?? FluxInputTheme.regular();

  FluxNavigationTheme get fluxNavigationTheme =>
      extension<FluxNavigationTheme>() ?? FluxNavigationTheme.regular();

  FluxOverlayTheme get fluxOverlayTheme =>
      extension<FluxOverlayTheme>() ?? FluxOverlayTheme.regular();

  FluxRadioTheme get fluxRadioTheme =>
      extension<FluxRadioTheme>() ?? FluxRadioTheme.regular();

  FluxSelectTheme get fluxSelectTheme =>
      extension<FluxSelectTheme>() ?? FluxSelectTheme.regular();

  FluxSliderTheme get fluxSliderTheme =>
      extension<FluxSliderTheme>() ?? FluxSliderTheme.regular();

  FluxSwitchTheme get fluxSwitchTheme =>
      extension<FluxSwitchTheme>() ?? FluxSwitchTheme.regular();

  FluxTextFieldTheme get fluxTextFieldTheme =>
      extension<FluxTextFieldTheme>() ?? FluxTextFieldTheme.regular();
}

/// Ergonomic [BuildContext] accessors for each focused FluxUI [ThemeExtension].
extension FluxBuildContextThemeExtensions on BuildContext {
  FluxColorTheme get fluxColors => Theme.of(this).fluxColors;

  FluxTypographyTheme get fluxTypography => Theme.of(this).fluxTypography;

  FluxShapeTheme get fluxShape => Theme.of(this).fluxShape;

  FluxSpacingTheme get fluxSpacing => Theme.of(this).fluxSpacing;

  FluxShadowTheme get fluxShadows => Theme.of(this).fluxShadows;

  FluxAnimationTheme get fluxAnimation => Theme.of(this).fluxAnimation;

  FluxAvatarTheme get fluxAvatarTheme => Theme.of(this).fluxAvatarTheme;

  FluxIconTheme get fluxIcons => Theme.of(this).fluxIcons;

  FluxButtonTheme get fluxButtonTheme => Theme.of(this).fluxButtonTheme;

  FluxCardTheme get fluxCardTheme => Theme.of(this).fluxCardTheme;

  FluxCheckboxTheme get fluxCheckboxTheme => Theme.of(this).fluxCheckboxTheme;

  FluxDropdownMenuTheme get fluxDropdownMenuTheme =>
      Theme.of(this).fluxDropdownMenuTheme;

  FluxInputOtpTheme get fluxInputOtpTheme => Theme.of(this).fluxInputOtpTheme;

  FluxInputTheme get fluxInputTheme => Theme.of(this).fluxInputTheme;

  FluxNavigationTheme get fluxNavigationTheme =>
      Theme.of(this).fluxNavigationTheme;

  FluxOverlayTheme get fluxOverlayTheme => Theme.of(this).fluxOverlayTheme;

  FluxRadioTheme get fluxRadioTheme => Theme.of(this).fluxRadioTheme;

  FluxSelectTheme get fluxSelectTheme => Theme.of(this).fluxSelectTheme;

  FluxSliderTheme get fluxSliderTheme => Theme.of(this).fluxSliderTheme;

  FluxSwitchTheme get fluxSwitchTheme => Theme.of(this).fluxSwitchTheme;

  FluxTextFieldTheme get fluxTextFieldTheme =>
      Theme.of(this).fluxTextFieldTheme;

  /// Whether high-contrast mode is active via [FluxProvider] or the platform
  /// [MediaQuery.highContrastOf].
  bool get isHighContrast =>
      (FluxProvider.maybeOf(this)?.isHighContrast ?? false) ||
      (MediaQuery.maybeHighContrastOf(this) ?? false);
}
