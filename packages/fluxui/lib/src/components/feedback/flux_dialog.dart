import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../buttons/flux_button.dart';

/// Token-driven modal dialog reading surface, radius, and elevation from
/// [FluxOverlayTheme] and [FluxColorTheme], with [show] and [confirm] helpers.
class FluxDialog extends StatelessWidget {
  const FluxDialog({
    super.key,
    this.title,
    this.description,
    this.content,
    this.actions = const <Widget>[],
    this.maxWidth = 440,
    this.semanticLabel,
  });

  /// Displays a [FluxDialog] in the nearest [Navigator].
  static Future<T?> show<T>({
    required BuildContext context,
    Widget? title,
    Widget? description,
    Widget? content,
    List<Widget> actions = const <Widget>[],
    bool barrierDismissible = true,
    double maxWidth = 440,
    String? semanticLabel,
  }) {
    final overlayTheme = context.fluxOverlayTheme;
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: overlayTheme.scrimColor ?? Colors.black54,
      builder: (_) => FluxDialog(
        title: title,
        description: description,
        content: content,
        actions: actions,
        maxWidth: maxWidth,
        semanticLabel: semanticLabel,
      ),
    );
  }

  /// Displays a confirmation [FluxDialog] returning `true` on confirm, `false`
  /// on cancel, or `null` when dismissed.
  static Future<bool?> confirm({
    required BuildContext context,
    required String title,
    String? description,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    bool destructive = false,
    bool barrierDismissible = true,
  }) {
    return show<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      title: Text(title),
      description: description != null ? Text(description) : null,
      actions: <Widget>[
        FluxButton(
          variant: FluxButtonVariant.outline,
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        FluxButton(
          variant: destructive
              ? FluxButtonVariant.destructive
              : FluxButtonVariant.primary,
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    );
  }

  final Widget? title;
  final Widget? description;
  final Widget? content;
  final List<Widget> actions;
  final double maxWidth;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final overlayTheme = context.fluxOverlayTheme;
    final typography = context.fluxTypography;
    final radius = BorderRadius.circular(overlayTheme.borderRadius);

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Semantics(
        scopesRoute: true,
        namesRoute: true,
        explicitChildNodes: true,
        label: semanticLabel,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Material(
            color: colors.popover,
            elevation: overlayTheme.elevation,
            shadowColor: colors.shadow,
            shape: RoundedRectangleBorder(
              borderRadius: radius,
              side: BorderSide(color: colors.border),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  if (title != null)
                    DefaultTextStyle.merge(
                      style: typography.headerXs
                          .copyWith(color: colors.foreground),
                      child: title!,
                    ),
                  if (description != null)
                    Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: title != null ? 8 : 0,
                      ),
                      child: DefaultTextStyle.merge(
                        style: typography.paragraphSm
                            .copyWith(color: colors.mutedForeground),
                        child: description!,
                      ),
                    ),
                  if (content != null)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(top: 16),
                      child: content!,
                    ),
                  if (actions.isNotEmpty)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(top: 20),
                      child: Wrap(
                        alignment: WrapAlignment.end,
                        spacing: 8,
                        runSpacing: 8,
                        children: actions,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DoubleProperty('maxWidth', maxWidth));
    properties.add(IntProperty('actionCount', actions.length));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}
