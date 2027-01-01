# fluxui_kit

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-%3E%3D3.24-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D3.4-0175C2?logo=dart)](https://dart.dev)

**A token-driven, accessible Flutter UI design system — zero hardcoded values, 21 focused Material 3 `ThemeExtension`s, and composable interaction primitives.**

Part of the [FluxUI](https://github.com/abdelrzz9/FluxUI) monorepo.

---

## Installation

```yaml
dependencies:
  fluxui_kit: ^0.3.0
```

---

## Quick start

```dart
import 'package:fluxui_kit/fluxui_kit.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: FluxThemeData.light().toThemeData(),
      darkTheme: FluxThemeData.dark().toThemeData(),
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              FluxButton(
                onPressed: () {},
                child: const Text('Primary'),
              ),
              const SizedBox(height: 12),
              const FluxTextField(
                label: Text('Email'),
                hintText: 'you@example.com',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## Theme API

`FluxThemeData` composes **21 focused `ThemeExtension`s** so every widget subscribes only to the tokens it reads:

| Factory | Description |
|---------|-------------|
| `FluxThemeData.light()` | Material 3 light theme with all 21 Flux extensions |
| `FluxThemeData.dark()` | Material 3 dark theme with all 21 Flux extensions |
| `FluxThemeData.dynamic(config)` | Material You dynamic color derived from `ColorScheme.fromSeed` |
| `FluxHighContrastTheme.light()` / `.dark()` | WCAG AAA high-contrast accessibility themes |

### Accessing tokens in widgets

```dart
final colors     = context.fluxColors;
final typography = context.fluxTypography;
final spacing    = context.fluxSpacing;
final shape      = context.fluxShape;
final shadows    = context.fluxShadows;
final animation  = context.fluxAnimation;
final icons      = context.fluxIcons;
```

Every component also has a dedicated extension (`context.fluxButtonTheme`, `context.fluxCardTheme`, `context.fluxCheckboxTheme`, `context.fluxSwitchTheme`, `context.fluxRadioTheme`, `context.fluxSliderTheme`, `context.fluxTextFieldTheme`, `context.fluxInputOtpTheme`, `context.fluxDropdownMenuTheme`, `context.fluxSelectTheme`, `context.fluxAvatarTheme`) with full `copyWith`, `merge`, and `lerp` support.

---

## Components & Primitives

| Category | Widgets |
|----------|---------|
| **Core Primitives** | `FluxPressable` · `FluxFocusRing` · `FluxPortal` · `FluxAnimatedVisibility` · `FluxProvider` · `FluxIcon` / `FluxIcons` · `FluxText` |
| **Buttons** | `FluxButton` (`primary`, `secondary`, `outline`, `ghost`, `destructive`; `styleFrom`, `Hero`, loading widget) |
| **Cards** | `FluxCard` (`elevated`, `outlined`, `tonal`, `ghost`; interactive `FluxPressable`, `Hero`) |
| **Display** | `FluxAvatar` (`image`, auto initials, fallback icon, `Hero`) · `FluxBadge` (`pill`, `.dot`) · `AppCarousel` |
| **Inputs** | `FluxTextField` (`.textarea`, `.password`, validation states, restoration) · `FluxSearchField` (debounced) · `FluxSelect` (single/multi, search, `onCreate`) · `FluxInputOtp` (clipboard paste, RTL, restoration) · `FluxSlider` (single & `.range`, tooltips, RTL) |
| **Navigation & Overlays** | `FluxDropdownMenu` (`.item`, `.separator`, `.group`, `.checkboxItem`, `.radioItem`, `.submenu`) · `FluxPopover` |
| **Selection** | `FluxCheckbox` (tristate, RTL) · `FluxSwitch` (`WidgetStateProperty`, RTL) · `FluxRadio` & `FluxRadioGroup` |
| **Layouts & Feedback** | `Gap` · `HStack` · `VStack` · `AppAlert` · `AppBottomSheet` · `AppDialog` · `AppProgress` · `AppSkeleton` · `AppToast` |

---

## Requirements

- Dart SDK `>=3.4.0 <4.0.0`
- Flutter `>=3.24.0`

## License

MIT — see [LICENSE](LICENSE).
