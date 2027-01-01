/// FluxUI — A token-driven, accessible Flutter UI design system.
///
/// FluxUI provides production-ready widgets built on 21 focused Material 3
/// [ThemeExtension]s, shared interaction primitives ([FluxPressable],
/// [FluxFocusRing], [FluxPortal], [FluxAnimatedVisibility]), high-contrast
/// accessibility themes, and Material You dynamic color derivation.
///
/// ## Quick start
///
/// ```dart
/// import 'package:fluxui_kit/fluxui_kit.dart';
///
/// void main() => runApp(const MyApp());
///
/// class MyApp extends StatelessWidget {
///   const MyApp({super.key});
///
///   @override
///   Widget build(BuildContext context) {
///     return MaterialApp(
///       theme: FluxThemeData.light().toThemeData(),
///       darkTheme: FluxThemeData.dark().toThemeData(),
///       home: Scaffold(
///         body: Center(
///           child: FluxButton(
///             onPressed: () {},
///             child: const Text('Hello FluxUI'),
///           ),
///         ),
///       ),
///     );
///   }
/// }
/// ```
library fluxui_kit;

// ── Design system foundation ───────────────────────────────────────────────
export 'src/tokens/index.dart';
export 'src/core/icons/index.dart';
export 'src/core/primitives/index.dart';
export 'src/core/theme/app_theme.dart';
export 'src/core/theme/app_theme_tokens.dart';
export 'src/core/theme/extensions/index.dart';
export 'src/core/theme/flux_dynamic_color.dart';
export 'src/core/theme/flux_high_contrast_theme.dart';
export 'src/core/theme/flux_theme_data.dart';
export 'src/core/extensions/app_theme_context_extensions.dart';
export 'src/core/extensions/flux_theme_context_extensions.dart';

// ── Utilities (re-exported from flutter_ui_utils) ─────────────────────────
export 'package:flutter_ui_utils/index.dart';

// ── Typography ────────────────────────────────────────────────────────────
export 'src/core/widgets/app_text.dart';
export 'src/core/widgets/flux_text.dart';

// ── Buttons ───────────────────────────────────────────────────────────────
export 'src/components/buttons/app_button.dart';
export 'src/components/buttons/flux_button.dart';

// ── Cards ─────────────────────────────────────────────────────────────────
export 'src/components/cards/app_card.dart';
export 'src/components/cards/flux_card.dart';

// ── Display ───────────────────────────────────────────────────────────────
export 'src/components/display/app_avatar.dart';
export 'src/components/display/flux_avatar.dart';
export 'src/components/display/app_badge.dart';
export 'src/components/display/flux_badge.dart';
export 'src/components/display/app_carousel.dart';

// ── Feedback ──────────────────────────────────────────────────────────────
export 'src/components/feedback/app_alert.dart';
export 'src/components/feedback/flux_alert.dart';
export 'src/components/feedback/app_bottom_sheet.dart';
export 'src/components/feedback/app_dialog.dart';
export 'src/components/feedback/flux_dialog.dart';
export 'src/components/feedback/flux_popover.dart';
export 'src/components/feedback/app_progress.dart';
export 'src/components/feedback/app_skeleton.dart';
export 'src/components/feedback/app_toast.dart';
export 'src/components/feedback/flux_toast.dart';

// ── Inputs ────────────────────────────────────────────────────────────────
export 'src/components/inputs/app_combobox.dart';
export 'src/components/inputs/app_otp_field.dart';
export 'src/components/inputs/flux_input_otp.dart';
export 'src/components/inputs/app_search_bar.dart';
export 'src/components/inputs/flux_search_field.dart';
export 'src/components/inputs/flux_select.dart';
export 'src/components/inputs/app_slider.dart';
export 'src/components/inputs/flux_slider.dart';
export 'src/components/inputs/app_text_field.dart';
export 'src/components/inputs/flux_text_field.dart';

// ── Layouts ───────────────────────────────────────────────────────────────
export 'src/components/layouts/gap.dart';
export 'src/components/layouts/h_stack.dart';
export 'src/components/layouts/v_stack.dart';

// ── Navigation ────────────────────────────────────────────────────────────
export 'src/components/navigation/app_app_bar.dart';
export 'src/components/navigation/app_bottom_nav.dart';
export 'src/components/navigation/app_navigation_menu.dart';
export 'src/components/navigation/flux_dropdown_menu.dart';
export 'src/components/navigation/app_pagination.dart';
export 'src/components/navigation/app_tabs.dart';

// ── Roadmap ───────────────────────────────────────────────────────────────
export 'src/components/roadmap/app_roadmap_item.dart';

// ── Selection ─────────────────────────────────────────────────────────────
export 'src/components/selection/app_checkbox.dart';
export 'src/components/selection/flux_checkbox.dart';
export 'src/components/selection/app_chip.dart';
export 'src/components/selection/app_radio.dart';
export 'src/components/selection/flux_radio.dart';
export 'src/components/selection/app_switch.dart';
export 'src/components/selection/flux_switch.dart';
