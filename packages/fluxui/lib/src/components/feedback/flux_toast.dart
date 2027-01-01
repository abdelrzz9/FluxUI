import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/icons/flux_icon.dart';
import '../../core/icons/flux_icons.dart';
import '../../core/primitives/flux_pressable.dart';

/// Semantic variants for [FluxToast].
enum FluxToastVariant {
  neutral,
  info,
  success,
  warning,
  destructive,
}

/// Vertical anchor position for [FluxToast].
enum FluxToastPosition {
  top,
  bottom,
}

/// Handle returned by [FluxToast.show] allowing programmatic dismissal.
final class FluxToastHandle {
  FluxToastHandle._(this._dismiss);

  final VoidCallback _dismiss;
  bool _dismissed = false;

  bool get isDismissed => _dismissed;

  void dismiss() {
    if (_dismissed) {
      return;
    }
    _dismissed = true;
    _dismiss();
  }
}

/// Overlay-based toast notification service that works anywhere an [Overlay]
/// exists (without requiring `ScaffoldMessenger`).
abstract final class FluxToast {
  static FluxToastHandle show(
    BuildContext context, {
    required String message,
    String? title,
    FluxToastVariant variant = FluxToastVariant.neutral,
    FluxToastPosition position = FluxToastPosition.bottom,
    Duration duration = const Duration(seconds: 4),
    String? actionLabel,
    VoidCallback? onAction,
    bool dismissible = true,
  }) {
    final overlay = Overlay.of(context, rootOverlay: true);
    late final OverlayEntry entry;
    Timer? timer;

    void remove() {
      timer?.cancel();
      if (entry.mounted) {
        entry.remove();
      }
    }

    final handle = FluxToastHandle._(remove);

    entry = OverlayEntry(
      builder: (overlayContext) {
        return _FluxToastOverlay(
          title: title,
          message: message,
          variant: variant,
          position: position,
          actionLabel: actionLabel,
          onAction: onAction != null
              ? () {
                  onAction();
                  handle.dismiss();
                }
              : null,
          onDismiss: dismissible ? handle.dismiss : null,
        );
      },
    );

    overlay.insert(entry);
    if (duration > Duration.zero) {
      timer = Timer(duration, handle.dismiss);
    }

    return handle;
  }
}

class _FluxToastOverlay extends StatelessWidget {
  const _FluxToastOverlay({
    this.title,
    required this.message,
    required this.variant,
    required this.position,
    this.actionLabel,
    this.onAction,
    this.onDismiss,
  });

  final String? title;
  final String message;
  final FluxToastVariant variant;
  final FluxToastPosition position;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final typography = context.fluxTypography;
    final overlayTheme = context.fluxOverlayTheme;

    final accent = switch (variant) {
      FluxToastVariant.neutral => colors.foreground,
      FluxToastVariant.info => colors.info,
      FluxToastVariant.success => colors.success,
      FluxToastVariant.warning => colors.warning,
      FluxToastVariant.destructive => colors.destructive,
    };

    return SafeArea(
      child: Align(
        alignment: position == FluxToastPosition.top
            ? Alignment.topCenter
            : Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Semantics(
            liveRegion: true,
            container: true,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Material(
                color: colors.popover,
                elevation: overlayTheme.elevation,
                shadowColor: colors.shadow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                    color: variant == FluxToastVariant.neutral
                        ? colors.border
                        : accent.withValues(alpha: 0.45),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 4,
                        height: title != null ? 36 : 20,
                        decoration: BoxDecoration(
                          color: accent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            if (title != null)
                              Text(
                                title!,
                                style: typography.labelMd
                                    .copyWith(color: colors.foreground),
                              ),
                            Text(
                              message,
                              style: typography.paragraphSm.copyWith(
                                color: title != null
                                    ? colors.mutedForeground
                                    : colors.foreground,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (actionLabel != null && onAction != null) ...<Widget>[
                        const SizedBox(width: 10),
                        FluxPressable(
                          onTap: onAction,
                          padding:
                              const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          ),
                          child: Text(
                            actionLabel!,
                            style: typography.labelMd.copyWith(color: accent),
                          ),
                        ),
                      ],
                      if (onDismiss != null) ...<Widget>[
                        const SizedBox(width: 6),
                        FluxPressable(
                          semanticLabel: 'Dismiss toast',
                          onTap: onDismiss,
                          padding:
                              const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                            EdgeInsets.all(4),
                          ),
                          child: ExcludeSemantics(
                            child: FluxIcon(
                              FluxIcons.close,
                              size: 14,
                              color: colors.mutedForeground,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
