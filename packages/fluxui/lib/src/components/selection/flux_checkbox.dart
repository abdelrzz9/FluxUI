import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/icons/flux_icon.dart';
import '../../core/icons/flux_icons.dart';
import '../../core/primitives/flux_focus_ring.dart';
import '../../core/primitives/flux_pressable.dart';

/// Size scale for [FluxCheckbox].
enum FluxCheckboxSize {
  sm,
  md,
  lg,
}

/// Idiomatic FluxUI checkbox supporting controlled and uncontrolled usage,
/// tristate (indeterminate dash), RTL `EdgeInsetsDirectional`, [FluxPressable],
/// [FluxFocusRing], and `Semantics(checked/mixed)`.
class FluxCheckbox extends StatefulWidget {
  const FluxCheckbox({
    super.key,
    this.value,
    this.initialValue,
    this.onChanged,
    this.tristate = false,
    this.size = FluxCheckboxSize.md,
    this.label,
    this.description,
    this.enabled = true,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.semanticLabel,
    this.padding = EdgeInsetsDirectional.zero,
  });

  /// Controlled value (`true`, `false`, or `null` when [tristate] is true).
  ///
  /// - When [tristate] is `false` and `value == null`, the checkbox operates in
  ///   uncontrolled mode starting from `initialValue ?? false`.
  /// - When [tristate] is `true`, pass [initialValue] (with `value == null`)
  ///   for uncontrolled tristate mode; otherwise `value == null` represents the
  ///   controlled indeterminate (mixed) state.
  final bool? value;

  /// Initial value used in uncontrolled mode.
  final bool? initialValue;

  /// Callback invoked with the next value.
  final ValueChanged<bool?>? onChanged;

  /// Whether `null` represents an indeterminate (mixed) third state.
  final bool tristate;

  final FluxCheckboxSize size;
  final Widget? label;
  final Widget? description;
  final bool enabled;
  final FocusNode? focusNode;
  final bool autofocus;
  final ValueChanged<bool>? onFocusChange;
  final String? semanticLabel;
  final EdgeInsetsDirectional padding;

  @override
  State<FluxCheckbox> createState() => _FluxCheckboxState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<bool?>('value', value, defaultValue: null),
    );
    properties
        .add(FlagProperty('tristate', value: tristate, ifTrue: 'tristate'));
    properties.add(EnumProperty<FluxCheckboxSize>('size', size));
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}

class _FluxCheckboxState extends State<FluxCheckbox> {
  late bool? _uncontrolledValue;

  bool get _isControlled =>
      widget.value != null || (widget.tristate && widget.initialValue == null);
  bool? get _currentValue => _isControlled ? widget.value : _uncontrolledValue;
  bool get _isInteractive =>
      widget.enabled && (widget.onChanged != null || !_isControlled);

  @override
  void initState() {
    super.initState();
    _uncontrolledValue = widget.initialValue ?? false;
  }

  void _toggle() {
    if (!_isInteractive) {
      return;
    }
    final current = _currentValue;
    final bool? next;
    if (widget.tristate) {
      next = switch (current) {
        false => true,
        true => null,
        null => false,
      };
    } else {
      next = !(current ?? false);
    }

    if (!_isControlled) {
      setState(() => _uncontrolledValue = next);
    }
    widget.onChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final theme = context.fluxCheckboxTheme;
    final anim = context.fluxAnimation;
    final typography = context.fluxTypography;

    final boxSize = switch (widget.size) {
      FluxCheckboxSize.sm => theme.sizeSm,
      FluxCheckboxSize.md => theme.sizeMd,
      FluxCheckboxSize.lg => theme.sizeLg,
    };

    final value = _currentValue;
    final isChecked = value == true;
    final isMixed = value == null && widget.tristate;
    final isActive = isChecked || isMixed;

    final activeColor = theme.activeColor ?? colors.primary;
    final checkColor = theme.checkColor ?? colors.primaryForeground;
    final borderColor = theme.borderColor ?? colors.borderStrong;
    final radius = BorderRadius.circular(theme.borderRadius);

    return Semantics(
      container: true,
      checked: isChecked,
      mixed: widget.tristate ? isMixed : null,
      enabled: _isInteractive,
      label: widget.semanticLabel,
      onTap: _isInteractive ? _toggle : null,
      child: FluxPressable(
        enabled: _isInteractive,
        selected: isActive,
        onTap: _isInteractive ? _toggle : null,
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        onFocusChange: widget.onFocusChange,
        excludeFromSemantics: true,
        builder: (context, states, _) {
          final disabled = states.contains(WidgetState.disabled);
          final fillColor = isActive
              ? (disabled ? colors.disabled : activeColor)
              : Colors.transparent;
          final effectiveBorder = isActive
              ? fillColor
              : (disabled
                  ? colors.disabled
                  : states.contains(WidgetState.hovered)
                      ? activeColor
                      : borderColor);

          final indicator = FluxFocusRing(
            states: states,
            borderRadius: radius,
            child: AnimatedContainer(
              duration: anim.fast,
              curve: anim.standardCurve,
              width: boxSize,
              height: boxSize,
              decoration: BoxDecoration(
                color: fillColor,
                borderRadius: radius,
                border: Border.all(
                  color: effectiveBorder,
                  width: theme.borderWidth,
                ),
              ),
              child: isActive
                  ? ExcludeSemantics(
                      child: Center(
                        child: FluxIcon(
                          isMixed ? FluxIcons.minus : FluxIcons.check,
                          size: boxSize * 0.72,
                          color:
                              disabled ? colors.disabledForeground : checkColor,
                        ),
                      ),
                    )
                  : null,
            ),
          );

          if (widget.label == null && widget.description == null) {
            return Padding(padding: widget.padding, child: indicator);
          }

          return Padding(
            padding: widget.padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: widget.description != null
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: <Widget>[
                indicator,
                SizedBox(width: theme.labelGap),
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      if (widget.label != null)
                        DefaultTextStyle.merge(
                          style: typography.paragraphSm.copyWith(
                            color: disabled
                                ? colors.disabledForeground
                                : colors.foreground,
                          ),
                          child: widget.label!,
                        ),
                      if (widget.description != null)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(top: 2),
                          child: DefaultTextStyle.merge(
                            style: typography.paragraphXs.copyWith(
                              color: colors.mutedForeground,
                            ),
                            child: widget.description!,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
