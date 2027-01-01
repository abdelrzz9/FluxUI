# Changelog

## 0.3.0

### Added

- **Composable Theme Architecture (`FluxThemeData`)** with 21 focused Material 3 `ThemeExtension`s (`FluxColorTheme`, `FluxTypographyTheme`, `FluxShapeTheme`, `FluxSpacingTheme`, `FluxShadowTheme`, `FluxAnimationTheme`, `FluxIconTheme`, and per-component theme extensions) with full `lerp`, `copyWith`, `merge`, and `BuildContext` accessors (`context.fluxColors`, `context.fluxButtonTheme`, etc.).
- **Accessibility & Material You:** `FluxHighContrastTheme` (WCAG AAA light/dark), `FluxDynamicColorConfig` (`FluxThemeData.dynamic`), and bidirectional Material 3 `ColorScheme` / `TextTheme` mapping.
- **Core Primitives:** `FluxPressable`, `FluxFocusRing`, `FluxPortal`, `FluxAnimatedVisibility`, `FluxProvider`, `FluxIcon` / `FluxIcons`, and `FluxText`.
- **Idiomatic `Flux*` Components:**
  - `FluxButton` (primary, secondary, outline, ghost, destructive; `styleFrom`, `Hero`, loading widget)
  - `FluxCheckbox` (tristate indeterminate dash, controlled/uncontrolled, RTL, `FluxCheckboxTheme`)
  - `FluxSwitch` (`WidgetStateProperty` track/thumb colors, RTL animated thumb, `FluxSwitchTheme`)
  - `FluxRadio` & `FluxRadioGroup` (generic `InheritedWidget` group, animated indicator, `FluxRadioTheme`)
  - `FluxSlider` & `FluxSlider.range` (single/dual thumb, continuous & discrete, tooltips, RTL, keyboard support, `FluxSliderTheme`)
  - `FluxTextField`, `FluxTextField.textarea`, `FluxTextField.password` (outlined/filled, validation states, counter, `RestorationMixin`, `FluxTextFieldTheme`)
  - `FluxSearchField` (built on `FluxTextField`, debounced `onSearch`, clear button)
  - `FluxInputOtp` (clipboard paste, RTL, per-slot semantics, `RestorationMixin`, `FluxInputOtpTheme`)
  - `FluxDropdownMenu` & `FluxPopover` (`FluxPortal` positioning, `FocusScope` keyboard navigation, `.item`, `.separator`, `.group`, `.checkboxItem`, `.radioItem`, `.submenu`, `FluxDropdownMenuTheme`)
  - `FluxSelect` & `FluxSelect.multiple` (built on `FluxTextField` + `FluxDropdownMenu`, search, `onCreate`, clearable, `FluxSelectTheme`)
  - `FluxCard` (elevated, outlined, tonal, ghost; `FluxPressable`, `Hero`, `FluxCardTheme`)
  - `FluxAvatar` & `FluxBadge` (image, auto initials, fallback icon, badge overlay, `Hero`, `FluxAvatarTheme`)

### Fixed

- Deferred `FluxFocusRing` overlay hide during `SchedulerPhase.persistentCallbacks` to prevent `OverlayPortal` assertions on rapid focus transitions.
- Deferred `FluxPortal` overlay insertion during `didUpdateWidget` to post-frame to prevent `OverlayState.setState` during build.

## 0.2.0

### Changed

- `AppTheme` — merged `FluxThemeData` into `AppTheme`, simplified API, removed `toMaterialTheme`.
- Theme resolution — hard-coded Material 3 as the default `ThemeData` factory.
- `BuildContext` extensions — simplified to direct delegation: `context.appColors`, `context.appSpacing`, etc.
- `flutter_ui` package — made a thin re-export of `fluxui_kit` (removed all duplicate source files).

### Added

- `AppTheme.light(seedColor:)` / `AppTheme.dark(seedColor:)` — Material You dynamic colour generation from a single seed colour.
- `AppTheme.light(overrides:)` / `AppTheme.dark(overrides:)` — inline partial token overrides via callback.
- `AppTheme.custom(tokens, brightness, seedColor, fontFamily, overrides)` — fully custom theme with all optional parameters.

## 0.1.0

Initial release of `fluxui_kit`.

### Added

- `AppTheme` — light, dark, and fully custom theme generation built on `AppDesignTokens`.
- `AppThemeTokens` — `ThemeExtension` carrying the full typed token set for use in widget trees.
- **30 production-ready widgets:**
  - `AppButton` (4 variants, 3 sizes, loading state)
  - `AppCard` (surface, outlined, muted)
  - `AppAvatar` (image, initials, icon fallback; 5 sizes)
  - `AppBadge` (label and dot; 5 semantic variants)
  - `AppCarousel` (paginated with controls and indicators)
  - `AppAlert` (info, success, warning, danger, neutral)
  - `AppProgress` (linear and circular)
  - `AppDialog` (with `show` and `confirm` static helpers)
  - `AppBottomSheet` (with `show` static helper and drag handle)
  - `AppToast` (5 variants via `ScaffoldMessenger`)
  - `AppSkeleton` (shimmer animation; text and circular variants)
  - `AppTextField` (outline and filled)
  - `AppCombobox` (searchable bottom-sheet picker)
  - `AppOtpField` (paste support, backspace navigation)
  - `AppSearchBar` (auto-clear button)
  - `AppSlider` (token-driven with live value label)
  - `Gap`, `HStack`, `VStack` (layout primitives)
  - `AppAppBar` (token-driven, `PreferredSizeWidget`)
  - `AppBottomNav` (badge support, safe-area aware)
  - `AppNavigationMenu` (tabbed panel navigation)
  - `AppPagination` (ellipsis, prev/next)
  - `AppTabs` (with optional panel content)
  - `AppRoadmapItem` (planned, active, completed states)
  - `AppCheckbox` (labeled, tristate)
  - `AppChip` (filter and removable variants)
  - `AppRadio` + `AppRadioGroup` (custom drawn, generic)
  - `AppSwitch` (labeled toggle)
  - `AppText` (15 type scale variants, 7 semantic tones)
- Full `AppDesignTokens` re-export (colors, spacing, radius, sizes, motion, typography).
- `BuildContext` extensions: `context.appColors`, `context.appSpacing`, `context.appRadius`, `context.appSizes`, `context.appMotion`, `context.appTypography`.
