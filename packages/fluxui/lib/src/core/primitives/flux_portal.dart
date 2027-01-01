import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'flux_animated_visibility.dart';

/// Tracks z-index ordering of active [FluxPortal] entries per [OverlayState].
final class _FluxPortalZIndexRegistry {
  static final Expando<List<_PortalEntryRecord>> _byOverlay =
      Expando<List<_PortalEntryRecord>>('flux_portal_z_index');

  static List<_PortalEntryRecord> _listFor(OverlayState overlay) {
    return _byOverlay[overlay] ??= <_PortalEntryRecord>[];
  }

  static void insert(OverlayState overlay, OverlayEntry entry, int zIndex) {
    final records = _listFor(overlay);
    final record = _PortalEntryRecord(entry: entry, zIndex: zIndex);

    OverlayEntry? below;
    OverlayEntry? above;
    var insertAt = records.length;

    for (var i = 0; i < records.length; i++) {
      if (records[i].zIndex > zIndex) {
        insertAt = i;
        below = records[i].entry;
        break;
      }
      above = records[i].entry;
    }

    records.insert(insertAt, record);
    overlay.insert(entry, below: below, above: below == null ? above : null);
  }

  static void remove(OverlayState? overlay, OverlayEntry entry) {
    if (overlay != null) {
      final records = _byOverlay[overlay];
      records?.removeWhere((r) => identical(r.entry, entry));
    }
    if (entry.mounted) {
      entry.remove();
    }
  }
}

final class _PortalEntryRecord {
  const _PortalEntryRecord({
    required this.entry,
    required this.zIndex,
  });

  final OverlayEntry entry;
  final int zIndex;
}

/// Renders [portalBuilder] / [portalChild] inside the nearest [Overlay] (or
/// root overlay), mirroring React's `createPortal` with built-in z-index
/// ordering, outside-tap dismissal, nested portal support, and
/// [FluxAnimatedVisibility] enter/exit transitions.
class FluxPortal extends StatefulWidget {
  const FluxPortal({
    super.key,
    required this.visible,
    required this.portalBuilder,
    this.child,
    this.rootOverlay = false,
    this.opaque = false,
    this.maintainState = false,
    this.canSizeOverlay = false,
    this.zIndex = 0,
    this.barrierColor,
    this.barrierDismissible = true,
    this.onTapOutside,
    this.enter = const FluxVisibilityTransition.fadeScale(),
    this.exit = const FluxVisibilityTransition.fadeScale(),
    this.onEntered,
    this.onExited,
  });

  /// Whether the portal content is currently open/visible.
  final bool visible;

  /// Builds the widget rendered inside the [Overlay].
  final WidgetBuilder portalBuilder;

  /// Optional anchor child rendered in place in the normal widget tree.
  final Widget? child;

  /// Whether to insert into the root [Overlay] rather than the nearest one.
  final bool rootOverlay;

  /// Forwarded to [OverlayEntry.opaque].
  final bool opaque;

  /// Forwarded to [OverlayEntry.maintainState].
  final bool maintainState;

  /// Forwarded to [OverlayEntry.canSizeOverlay].
  final bool canSizeOverlay;

  /// Z-index priority relative to other active [FluxPortal] instances in the
  /// same [Overlay]. Higher values paint on top.
  final int zIndex;

  /// Optional backdrop barrier tint painted behind the portal content.
  final Color? barrierColor;

  /// Whether tapping outside the portal content invokes [onTapOutside].
  final bool barrierDismissible;

  /// Callback invoked when the user taps outside the portal content.
  final VoidCallback? onTapOutside;

  /// Enter transition applied via [FluxAnimatedVisibility].
  final FluxVisibilityTransition enter;

  /// Exit transition applied via [FluxAnimatedVisibility].
  final FluxVisibilityTransition exit;

  /// Called when the portal enter transition completes.
  final VoidCallback? onEntered;

  /// Called when the portal exit transition completes and the entry is removed.
  final VoidCallback? onExited;

  @override
  State<FluxPortal> createState() => _FluxPortalState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(FlagProperty('visible', value: visible, ifFalse: 'hidden'));
    properties.add(IntProperty('zIndex', zIndex, defaultValue: 0));
    properties.add(FlagProperty('opaque', value: opaque, ifTrue: 'opaque'));
    properties.add(
      FlagProperty(
        'maintainState',
        value: maintainState,
        ifTrue: 'maintainState',
      ),
    );
    properties.add(
      FlagProperty('rootOverlay', value: rootOverlay, ifTrue: 'rootOverlay'),
    );
  }
}

class _FluxPortalState extends State<FluxPortal> {
  OverlayEntry? _entry;
  OverlayState? _overlay;
  bool _showing = false;

  @override
  void initState() {
    super.initState();
    if (widget.visible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.visible) {
          _insertEntry();
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant FluxPortal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.visible && !oldWidget.visible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.visible) {
          _insertEntry();
        }
      });
    } else if (!widget.visible && oldWidget.visible) {
      _showing = false;
      _markEntryDirty();
    } else if (widget.zIndex != oldWidget.zIndex && _entry != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _removeEntry();
        if (widget.visible) {
          _insertEntry();
        }
      });
    } else if (_entry != null) {
      _markEntryDirty();
    }
  }

  @override
  void dispose() {
    _removeEntry();
    super.dispose();
  }

  void _markEntryDirty() {
    if (_entry?.mounted ?? false) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && (_entry?.mounted ?? false)) {
          _entry!.markNeedsBuild();
        }
      });
    }
  }

  void _insertEntry() {
    if (_entry != null) {
      _showing = true;
      _markEntryDirty();
      return;
    }

    final overlay = Overlay.maybeOf(context, rootOverlay: widget.rootOverlay);
    if (overlay == null) {
      return;
    }

    _overlay = overlay;
    _showing = true;

    final entry = OverlayEntry(
      opaque: widget.opaque,
      maintainState: widget.maintainState,
      canSizeOverlay: widget.canSizeOverlay,
      builder: _buildOverlayContent,
    );

    _entry = entry;
    _FluxPortalZIndexRegistry.insert(overlay, entry, widget.zIndex);
  }

  void _removeEntry() {
    final entry = _entry;
    if (entry == null) {
      return;
    }
    _entry = null;
    _FluxPortalZIndexRegistry.remove(_overlay, entry);
    _overlay = null;
  }

  void _handleExited() {
    if (!widget.visible) {
      _removeEntry();
      widget.onExited?.call();
    }
  }

  Widget _buildOverlayContent(BuildContext overlayContext) {
    final content = FluxAnimatedVisibility(
      visible: _showing && widget.visible,
      enter: widget.enter,
      exit: widget.exit,
      onEntered: widget.onEntered,
      onExited: _handleExited,
      child: Builder(builder: widget.portalBuilder),
    );

    final needsBarrier = widget.barrierColor != null ||
        (widget.barrierDismissible && widget.onTapOutside != null);

    if (!needsBarrier) {
      return content;
    }

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: widget.barrierDismissible ? widget.onTapOutside : null,
            child: ColoredBox(
              color: widget.barrierColor ?? Colors.transparent,
            ),
          ),
        ),
        content,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.child ?? const SizedBox.shrink();
  }
}
