import 'package:flutter/material.dart';

import 'flux_icon_data.dart';

/// Curated, tree-shakeable semantic icon catalog for FluxUI components.
///
/// Every entry wraps a `const` rounded Material [IconData] with a default
/// accessibility label, guaranteeing accurate glyphs and full icon font
/// tree-shaking.
abstract final class FluxIcons {
  // ── Actions & Controls ────────────────────────────────────────────────────
  static const FluxIconData search = FluxIconData(
    Icons.search_rounded,
    defaultSemanticLabel: 'Search',
  );
  static const FluxIconData close = FluxIconData(
    Icons.close_rounded,
    defaultSemanticLabel: 'Close',
  );
  static const FluxIconData check = FluxIconData(
    Icons.check_rounded,
    defaultSemanticLabel: 'Check',
  );
  static const FluxIconData minus = FluxIconData(
    Icons.remove_rounded,
    defaultSemanticLabel: 'Remove',
  );
  static const FluxIconData plus = FluxIconData(
    Icons.add_rounded,
    defaultSemanticLabel: 'Add',
  );
  static const FluxIconData edit = FluxIconData(
    Icons.edit_rounded,
    defaultSemanticLabel: 'Edit',
  );
  static const FluxIconData trash = FluxIconData(
    Icons.delete_outline_rounded,
    defaultSemanticLabel: 'Delete',
  );
  static const FluxIconData copy = FluxIconData(
    Icons.content_copy_rounded,
    defaultSemanticLabel: 'Copy',
  );
  static const FluxIconData refresh = FluxIconData(
    Icons.refresh_rounded,
    defaultSemanticLabel: 'Refresh',
  );
  static const FluxIconData filter = FluxIconData(
    Icons.filter_list_rounded,
    defaultSemanticLabel: 'Filter',
  );
  static const FluxIconData sort = FluxIconData(
    Icons.sort_rounded,
    defaultSemanticLabel: 'Sort',
  );

  // ── Navigation & Chevrons ─────────────────────────────────────────────────
  static const FluxIconData chevronDown = FluxIconData(
    Icons.keyboard_arrow_down_rounded,
    defaultSemanticLabel: 'Expand',
  );
  static const FluxIconData chevronUp = FluxIconData(
    Icons.keyboard_arrow_up_rounded,
    defaultSemanticLabel: 'Collapse',
  );
  static const FluxIconData chevronLeft = FluxIconData(
    Icons.chevron_left_rounded,
    defaultSemanticLabel: 'Previous',
  );
  static const FluxIconData chevronRight = FluxIconData(
    Icons.chevron_right_rounded,
    defaultSemanticLabel: 'Next',
  );
  static const FluxIconData arrowLeft = FluxIconData(
    Icons.arrow_back_rounded,
    defaultSemanticLabel: 'Back',
  );
  static const FluxIconData arrowRight = FluxIconData(
    Icons.arrow_forward_rounded,
    defaultSemanticLabel: 'Forward',
  );
  static const FluxIconData menu = FluxIconData(
    Icons.menu_rounded,
    defaultSemanticLabel: 'Menu',
  );
  static const FluxIconData moreVertical = FluxIconData(
    Icons.more_vert_rounded,
    defaultSemanticLabel: 'More options',
  );
  static const FluxIconData moreHorizontal = FluxIconData(
    Icons.more_horiz_rounded,
    defaultSemanticLabel: 'More options',
  );
  static const FluxIconData externalLink = FluxIconData(
    Icons.open_in_new_rounded,
    defaultSemanticLabel: 'Open in new window',
  );

  // ── Visibility & Security ─────────────────────────────────────────────────
  static const FluxIconData eye = FluxIconData(
    Icons.visibility_rounded,
    defaultSemanticLabel: 'Show',
  );
  static const FluxIconData eyeOff = FluxIconData(
    Icons.visibility_off_rounded,
    defaultSemanticLabel: 'Hide',
  );
  static const FluxIconData lock = FluxIconData(
    Icons.lock_rounded,
    defaultSemanticLabel: 'Locked',
  );
  static const FluxIconData unlock = FluxIconData(
    Icons.lock_open_rounded,
    defaultSemanticLabel: 'Unlocked',
  );

  // ── Status & Feedback ─────────────────────────────────────────────────────
  static const FluxIconData info = FluxIconData(
    Icons.info_outline_rounded,
    defaultSemanticLabel: 'Information',
  );
  static const FluxIconData success = FluxIconData(
    Icons.check_circle_outline_rounded,
    defaultSemanticLabel: 'Success',
  );
  static const FluxIconData warning = FluxIconData(
    Icons.warning_amber_rounded,
    defaultSemanticLabel: 'Warning',
  );
  static const FluxIconData error = FluxIconData(
    Icons.error_outline_rounded,
    defaultSemanticLabel: 'Error',
  );

  // ── Common Entities ───────────────────────────────────────────────────────
  static const FluxIconData user = FluxIconData(
    Icons.person_outline_rounded,
    defaultSemanticLabel: 'User',
  );
  static const FluxIconData settings = FluxIconData(
    Icons.settings_rounded,
    defaultSemanticLabel: 'Settings',
  );
  static const FluxIconData home = FluxIconData(
    Icons.home_rounded,
    defaultSemanticLabel: 'Home',
  );
  static const FluxIconData bell = FluxIconData(
    Icons.notifications_none_rounded,
    defaultSemanticLabel: 'Notifications',
  );
  static const FluxIconData mail = FluxIconData(
    Icons.mail_outline_rounded,
    defaultSemanticLabel: 'Mail',
  );
  static const FluxIconData calendar = FluxIconData(
    Icons.calendar_today_rounded,
    defaultSemanticLabel: 'Calendar',
  );
  static const FluxIconData clock = FluxIconData(
    Icons.access_time_rounded,
    defaultSemanticLabel: 'Time',
  );
  static const FluxIconData star = FluxIconData(
    Icons.star_rounded,
    defaultSemanticLabel: 'Star',
  );
  static const FluxIconData heart = FluxIconData(
    Icons.favorite_rounded,
    defaultSemanticLabel: 'Favorite',
  );
  static const FluxIconData download = FluxIconData(
    Icons.download_rounded,
    defaultSemanticLabel: 'Download',
  );
  static const FluxIconData upload = FluxIconData(
    Icons.upload_rounded,
    defaultSemanticLabel: 'Upload',
  );
  static const FluxIconData sun = FluxIconData(
    Icons.wb_sunny_rounded,
    defaultSemanticLabel: 'Light mode',
  );
  static const FluxIconData moon = FluxIconData(
    Icons.dark_mode_rounded,
    defaultSemanticLabel: 'Dark mode',
  );

  /// Wraps any [IconData] into a [FluxIconData] with an optional semantic label.
  static FluxIconData custom(IconData icon, {String? semanticLabel}) =>
      FluxIconData(icon, defaultSemanticLabel: semanticLabel);
}
