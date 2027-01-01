import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/icons/flux_icon.dart';
import '../../core/icons/flux_icons.dart';
import '../../core/primitives/flux_animated_visibility.dart';
import '../../core/primitives/flux_portal.dart';
import '../../core/primitives/flux_pressable.dart';
import '../../core/theme/extensions/flux_dropdown_menu_theme.dart';
import '../feedback/flux_popover.dart';

/// Scope inherited by menu items to request closing the enclosing
/// [FluxDropdownMenu] after selection.
class _FluxDropdownMenuScope extends InheritedWidget {
  const _FluxDropdownMenuScope({
    required this.closeMenu,
    required this.theme,
    required super.child,
  });

  final VoidCallback closeMenu;
  final FluxDropdownMenuTheme theme;

  static _FluxDropdownMenuScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_FluxDropdownMenuScope>();
  }

  @override
  bool updateShouldNotify(covariant _FluxDropdownMenuScope oldWidget) {
    return oldWidget.theme != theme;
  }
}

/// Idiomatic Flutter dropdown menu built on [FluxPortal] + [OverlayEntry] +
/// [CompositedTransformFollower], with [FocusScope] traversal, arrow/Escape
/// keyboard navigation, [FluxPopover] nested submenus, and full [Semantics].
class FluxDropdownMenu extends StatefulWidget {
  const FluxDropdownMenu({
    super.key,
    required this.trigger,
    required this.items,
    this.open,
    this.onOpenChange,
    this.targetAnchor = Alignment.bottomLeft,
    this.followerAnchor = Alignment.topLeft,
    this.offset = const Offset(0, 6),
    this.theme,
    this.zIndex = 10,
    this.enabled = true,
    this.semanticLabel,
  });

  /// Creates a standard clickable dropdown menu item.
  static Widget item({
    Key? key,
    required Widget child,
    VoidCallback? onTap,
    Widget? leading,
    Widget? trailing,
    bool enabled = true,
    bool destructive = false,
    bool closeOnTap = true,
    String? semanticLabel,
  }) {
    return FluxDropdownMenuItem(
      key: key,
      onTap: onTap,
      leading: leading,
      trailing: trailing,
      enabled: enabled,
      destructive: destructive,
      closeOnTap: closeOnTap,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  /// Creates a horizontal divider between menu sections.
  static Widget separator({Key? key}) {
    return FluxDropdownMenuSeparator(key: key);
  }

  /// Creates a labeled group of menu items.
  static Widget group({
    Key? key,
    Widget? label,
    required List<Widget> children,
  }) {
    return FluxDropdownMenuGroup(
      key: key,
      label: label,
      children: children,
    );
  }

  /// Creates a toggleable checkbox menu item.
  static Widget checkboxItem({
    Key? key,
    required Widget child,
    required bool value,
    ValueChanged<bool>? onChanged,
    Widget? trailing,
    bool enabled = true,
    bool closeOnTap = false,
    String? semanticLabel,
  }) {
    return FluxDropdownMenuCheckboxItem(
      key: key,
      value: value,
      onChanged: onChanged,
      trailing: trailing,
      enabled: enabled,
      closeOnTap: closeOnTap,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  /// Creates a radio selection menu item.
  static Widget radioItem<T>({
    Key? key,
    required Widget child,
    required T value,
    required T? groupValue,
    ValueChanged<T>? onChanged,
    Widget? trailing,
    bool enabled = true,
    bool closeOnTap = true,
    String? semanticLabel,
  }) {
    return FluxDropdownMenuRadioItem<T>(
      key: key,
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      trailing: trailing,
      enabled: enabled,
      closeOnTap: closeOnTap,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  /// Creates a nested hover-triggered submenu powered by [FluxPopover].
  static Widget submenu({
    Key? key,
    required Widget label,
    required List<Widget> items,
    Widget? leading,
    bool enabled = true,
  }) {
    return FluxDropdownSubmenu(
      key: key,
      label: label,
      items: items,
      leading: leading,
      enabled: enabled,
    );
  }

  /// Trigger widget wrapped by the menu anchor. Tapping it toggles the menu.
  final Widget trigger;

  /// Menu entries (items, separators, groups, checkbox/radio items, submenus).
  final List<Widget> items;

  /// Optional controlled open state.
  final bool? open;

  /// Called whenever the menu opens or closes.
  final ValueChanged<bool>? onOpenChange;

  /// Anchor point on [trigger].
  final Alignment targetAnchor;

  /// Anchor point on the dropdown surface.
  final Alignment followerAnchor;

  /// Offset between [targetAnchor] and [followerAnchor].
  final Offset offset;

  /// Optional per-instance [FluxDropdownMenuTheme] override.
  final FluxDropdownMenuTheme? theme;

  /// Portal z-index priority.
  final int zIndex;

  /// Whether the dropdown trigger is interactive.
  final bool enabled;

  /// Optional accessibility label for the menu container.
  final String? semanticLabel;

  @override
  State<FluxDropdownMenu> createState() => _FluxDropdownMenuState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(FlagProperty('open', value: open, ifTrue: 'open'));
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(IntProperty('itemCount', items.length));
    properties.add(IntProperty('zIndex', zIndex, defaultValue: 10));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}

class _FluxDropdownMenuState extends State<FluxDropdownMenu> {
  final LayerLink _layerLink = LayerLink();
  final FocusScopeNode _menuFocusScopeNode =
      FocusScopeNode(debugLabel: 'FluxDropdownMenuScope');
  bool _internalOpen = false;

  bool get _isControlled => widget.open != null;
  bool get _isOpen =>
      widget.enabled && (_isControlled ? widget.open! : _internalOpen);

  @override
  void initState() {
    super.initState();
    if (_isOpen) {
      _requestMenuFocus();
    }
  }

  @override
  void didUpdateWidget(covariant FluxDropdownMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isOpen && !(oldWidget.enabled && (oldWidget.open ?? _internalOpen))) {
      _requestMenuFocus();
    }
  }

  void _requestMenuFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _isOpen) {
        _menuFocusScopeNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _menuFocusScopeNode.dispose();
    super.dispose();
  }

  void _setOpen(bool next) {
    if (!widget.enabled && next) {
      return;
    }
    if (_isOpen == next) {
      return;
    }
    if (!_isControlled) {
      setState(() => _internalOpen = next);
    }
    widget.onOpenChange?.call(next);
    if (next) {
      _requestMenuFocus();
    }
  }

  KeyEventResult _handleMenuKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.escape) {
      _setOpen(false);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      _menuFocusScopeNode.nextFocus();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      _menuFocusScopeNode.previousFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final effectiveTheme = widget.theme ?? context.fluxDropdownMenuTheme;

    return FluxPortal(
      visible: _isOpen,
      zIndex: widget.zIndex,
      barrierDismissible: true,
      onTapOutside: () => _setOpen(false),
      enter: const FluxVisibilityTransition.fadeScale(),
      exit: const FluxVisibilityTransition.fadeScale(),
      portalBuilder: (portalContext) {
        if (!_menuFocusScopeNode.hasFocus) {
          _requestMenuFocus();
        }
        return Align(
          alignment: Alignment.topLeft,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            targetAnchor: widget.targetAnchor,
            followerAnchor: widget.followerAnchor,
            offset: widget.offset,
            child: FocusScope(
              node: _menuFocusScopeNode,
              autofocus: true,
              onKeyEvent: _handleMenuKeyEvent,
              child: _FluxDropdownMenuScope(
                closeMenu: () => _setOpen(false),
                theme: effectiveTheme,
                child: _FluxDropdownMenuSurface(
                  theme: effectiveTheme,
                  semanticLabel: widget.semanticLabel,
                  items: widget.items,
                ),
              ),
            ),
          ),
        );
      },
      child: CompositedTransformTarget(
        link: _layerLink,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: widget.enabled ? () => _setOpen(!_isOpen) : null,
          child: widget.trigger,
        ),
      ),
    );
  }
}

class _FluxDropdownMenuSurface extends StatelessWidget {
  const _FluxDropdownMenuSurface({
    required this.theme,
    required this.items,
    this.semanticLabel,
  });

  final FluxDropdownMenuTheme theme;
  final List<Widget> items;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final bg = theme.backgroundColor ?? colors.popover;
    final border = theme.borderColor ?? colors.border;
    final radius = BorderRadius.circular(theme.borderRadius);

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: semanticLabel ?? 'Menu',
      child: Material(
        color: bg,
        elevation: theme.elevation,
        shadowColor: colors.shadow,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: border),
        ),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: theme.minWidth,
            maxWidth: theme.maxWidth,
            maxHeight: theme.maxHeight,
          ),
          child: SingleChildScrollView(
            padding: theme.menuPadding,
            child: IntrinsicWidth(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: items,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Standard interactive menu item inside [FluxDropdownMenu].
class FluxDropdownMenuItem extends StatelessWidget {
  const FluxDropdownMenuItem({
    super.key,
    required this.child,
    this.onTap,
    this.leading,
    this.trailing,
    this.enabled = true,
    this.destructive = false,
    this.closeOnTap = true,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget? trailing;
  final bool enabled;
  final bool destructive;
  final bool closeOnTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final typography = context.fluxTypography;
    final scope = _FluxDropdownMenuScope.maybeOf(context);
    final theme = scope?.theme ?? context.fluxDropdownMenuTheme;
    final isInteractive = enabled && onTap != null;

    final hoverBg = theme.hoverColor ?? colors.muted;
    final fg = !enabled
        ? colors.disabledForeground
        : destructive
            ? colors.destructive
            : colors.popoverForeground;

    return Semantics(
      container: true,
      button: true,
      enabled: isInteractive,
      label: semanticLabel,
      child: FluxPressable(
        enabled: isInteractive,
        excludeFromSemantics: true,
        onTap: isInteractive
            ? () {
                onTap?.call();
                if (closeOnTap) {
                  scope?.closeMenu();
                }
              }
            : null,
        backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.hovered) ||
              states.contains(WidgetState.focused)) {
            return hoverBg;
          }
          return Colors.transparent;
        }),
        borderRadius: WidgetStatePropertyAll<BorderRadiusGeometry>(
            BorderRadius.circular(6)),
        padding: WidgetStatePropertyAll<EdgeInsetsGeometry>(theme.itemPadding),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: theme.itemHeight - 12),
          child: DefaultTextStyle.merge(
            style: typography.paragraphSm.copyWith(color: fg),
            child: IconTheme.merge(
              data: IconThemeData(color: fg, size: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (leading != null) ...<Widget>[
                    leading!,
                    const SizedBox(width: 8),
                  ],
                  Expanded(child: child),
                  if (trailing != null) ...<Widget>[
                    const SizedBox(width: 12),
                    DefaultTextStyle.merge(
                      style: typography.labelSm
                          .copyWith(color: colors.mutedForeground),
                      child: trailing!,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Visual separator between [FluxDropdownMenu] items.
class FluxDropdownMenuSeparator extends StatelessWidget {
  const FluxDropdownMenuSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = _FluxDropdownMenuScope.maybeOf(context);
    final theme = scope?.theme ?? context.fluxDropdownMenuTheme;
    final dividerColor = theme.dividerColor ?? context.fluxColors.border;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Divider(height: 1, thickness: 1, color: dividerColor),
    );
  }
}

/// Labeled section grouping multiple [FluxDropdownMenu] items.
class FluxDropdownMenuGroup extends StatelessWidget {
  const FluxDropdownMenuGroup({
    super.key,
    this.label,
    required this.children,
  });

  final Widget? label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final typography = context.fluxTypography;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (label != null)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 10, 4),
            child: DefaultTextStyle.merge(
              style: typography.labelSm.copyWith(color: colors.mutedForeground),
              child: label!,
            ),
          ),
        ...children,
      ],
    );
  }
}

/// Checkbox item inside [FluxDropdownMenu].
class FluxDropdownMenuCheckboxItem extends StatelessWidget {
  const FluxDropdownMenuCheckboxItem({
    super.key,
    required this.child,
    required this.value,
    this.onChanged,
    this.trailing,
    this.enabled = true,
    this.closeOnTap = false,
    this.semanticLabel,
  });

  final Widget child;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Widget? trailing;
  final bool enabled;
  final bool closeOnTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      child: FluxDropdownMenuItem(
        enabled: enabled && onChanged != null,
        closeOnTap: closeOnTap,
        semanticLabel: semanticLabel,
        onTap: onChanged != null ? () => onChanged!(!value) : null,
        leading: SizedBox(
          width: 16,
          height: 16,
          child: value
              ? ExcludeSemantics(
                  child: FluxIcon(
                    FluxIcons.check,
                    size: 14,
                    color: context.fluxColors.primary,
                  ),
                )
              : null,
        ),
        trailing: trailing,
        child: child,
      ),
    );
  }
}

/// Radio selection item inside [FluxDropdownMenu].
class FluxDropdownMenuRadioItem<T> extends StatelessWidget {
  const FluxDropdownMenuRadioItem({
    super.key,
    required this.child,
    required this.value,
    required this.groupValue,
    this.onChanged,
    this.trailing,
    this.enabled = true,
    this.closeOnTap = true,
    this.semanticLabel,
  });

  final Widget child;
  final T value;
  final T? groupValue;
  final ValueChanged<T>? onChanged;
  final Widget? trailing;
  final bool enabled;
  final bool closeOnTap;
  final String? semanticLabel;

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: _selected,
      child: FluxDropdownMenuItem(
        enabled: enabled && onChanged != null,
        closeOnTap: closeOnTap,
        semanticLabel: semanticLabel,
        onTap: onChanged != null ? () => onChanged!(value) : null,
        leading: SizedBox(
          width: 16,
          height: 16,
          child: _selected
              ? Center(
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
              : null,
        ),
        trailing: trailing,
        child: child,
      ),
    );
  }
}

/// Nested hover-triggered submenu powered by [FluxPopover].
class FluxDropdownSubmenu extends StatelessWidget {
  const FluxDropdownSubmenu({
    super.key,
    required this.label,
    required this.items,
    this.leading,
    this.enabled = true,
  });

  final Widget label;
  final List<Widget> items;
  final Widget? leading;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final scope = _FluxDropdownMenuScope.maybeOf(context);
    final theme = scope?.theme ?? context.fluxDropdownMenuTheme;

    return FluxPopover(
      trigger: FluxPopoverTrigger.hover,
      enabled: enabled,
      targetAnchor: Alignment.topRight,
      followerAnchor: Alignment.topLeft,
      offset: const Offset(4, -4),
      zIndex: 25,
      contentBuilder: (portalContext) {
        return _FluxDropdownMenuScope(
          closeMenu: scope?.closeMenu ?? () {},
          theme: theme,
          child: _FluxDropdownMenuSurface(
            theme: theme,
            items: items,
          ),
        );
      },
      child: FluxDropdownMenuItem(
        enabled: enabled,
        closeOnTap: false,
        onTap: enabled ? () {} : null,
        leading: leading,
        trailing: const ExcludeSemantics(
          child: FluxIcon(FluxIcons.chevronRight, size: 14),
        ),
        child: label,
      ),
    );
  }
}
