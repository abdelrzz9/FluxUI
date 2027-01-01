import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/primitives/flux_animated_visibility.dart';
import '../../core/primitives/flux_portal.dart';

/// How [FluxPopover] is triggered.
enum FluxPopoverTrigger {
  /// Opens/closes on pointer hover (used by nested submenus and hover cards).
  hover,

  /// Opens/closes on tap.
  tap,

  /// Controlled externally via [FluxPopover.open].
  manual,
}

/// Anchored overlay popover built on [FluxPortal] and
/// [CompositedTransformFollower]. Supports hover-triggered and tap-triggered
/// popovers with optional controlled [open] state.
class FluxPopover extends StatefulWidget {
  const FluxPopover({
    super.key,
    required this.child,
    required this.contentBuilder,
    this.trigger = FluxPopoverTrigger.hover,
    this.open,
    this.onOpenChange,
    this.targetAnchor = Alignment.topRight,
    this.followerAnchor = Alignment.topLeft,
    this.offset = const Offset(4, 0),
    this.hoverCloseDelay = const Duration(milliseconds: 120),
    this.barrierDismissible = false,
    this.zIndex = 20,
    this.enabled = true,
  });

  /// Anchor widget that triggers or positions the popover.
  final Widget child;

  /// Builds the popover surface rendered inside [FluxPortal].
  final WidgetBuilder contentBuilder;

  /// Interaction mode for opening/closing the popover.
  final FluxPopoverTrigger trigger;

  /// Optional controlled open state.
  final bool? open;

  /// Called when the popover opens or closes.
  final ValueChanged<bool>? onOpenChange;

  /// Anchor point on [child].
  final Alignment targetAnchor;

  /// Anchor point on the popover content.
  final Alignment followerAnchor;

  /// Pixel offset relative to the aligned anchors.
  final Offset offset;

  /// Delay before closing after pointer leaves hover trigger/content.
  final Duration hoverCloseDelay;

  /// Whether tapping outside dismisses the popover.
  final bool barrierDismissible;

  /// Portal z-index priority.
  final int zIndex;

  /// Whether the popover can be opened.
  final bool enabled;

  @override
  State<FluxPopover> createState() => _FluxPopoverState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<FluxPopoverTrigger>('trigger', trigger));
    properties.add(FlagProperty('open', value: open, ifTrue: 'open'));
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(IntProperty('zIndex', zIndex, defaultValue: 20));
  }
}

class _FluxPopoverState extends State<FluxPopover> {
  final LayerLink _layerLink = LayerLink();
  bool _internalOpen = false;
  bool _hoveringTarget = false;
  bool _hoveringContent = false;
  Timer? _closeTimer;

  bool get _isControlled => widget.open != null;
  bool get _isOpen =>
      widget.enabled && (_isControlled ? widget.open! : _internalOpen);

  @override
  void dispose() {
    _closeTimer?.cancel();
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
  }

  void _scheduleHoverClose() {
    _closeTimer?.cancel();
    _closeTimer = Timer(widget.hoverCloseDelay, () {
      if (mounted && !_hoveringTarget && !_hoveringContent) {
        _setOpen(false);
      }
    });
  }

  void _handleTargetHover(bool entered) {
    _hoveringTarget = entered;
    if (entered) {
      _closeTimer?.cancel();
      _setOpen(true);
    } else {
      _scheduleHoverClose();
    }
  }

  void _handleContentHover(bool entered) {
    _hoveringContent = entered;
    if (entered) {
      _closeTimer?.cancel();
    } else {
      _scheduleHoverClose();
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget anchor = CompositedTransformTarget(
      link: _layerLink,
      child: widget.child,
    );

    if (widget.trigger == FluxPopoverTrigger.hover && widget.enabled) {
      anchor = MouseRegion(
        onEnter: (_) => _handleTargetHover(true),
        onExit: (_) => _handleTargetHover(false),
        child: anchor,
      );
    } else if (widget.trigger == FluxPopoverTrigger.tap && widget.enabled) {
      anchor = GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => _setOpen(!_isOpen),
        child: anchor,
      );
    }

    return FluxPortal(
      visible: _isOpen,
      zIndex: widget.zIndex,
      barrierDismissible: widget.barrierDismissible,
      onTapOutside: widget.barrierDismissible ? () => _setOpen(false) : null,
      enter: const FluxVisibilityTransition.fadeScale(),
      exit: const FluxVisibilityTransition.fadeScale(),
      portalBuilder: (portalContext) {
        Widget surface = widget.contentBuilder(portalContext);
        if (widget.trigger == FluxPopoverTrigger.hover) {
          surface = MouseRegion(
            onEnter: (_) => _handleContentHover(true),
            onExit: (_) => _handleContentHover(false),
            child: surface,
          );
        }

        return Align(
          alignment: Alignment.topLeft,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            targetAnchor: widget.targetAnchor,
            followerAnchor: widget.followerAnchor,
            offset: widget.offset,
            child: surface,
          ),
        );
      },
      child: anchor,
    );
  }
}
