import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/primitives/flux_focus_ring.dart';
import '../../core/primitives/flux_pressable.dart';

/// Size presets for [FluxSwitch].
enum FluxSwitchSize {
  sm,
  md,
  lg,
}

/// Token-driven toggle switch built on [FluxPressable] and [FluxFocusRing],
/// supporting [FluxSwitchSize], [WidgetStateProperty] track/thumb colors,
/// animated thumb & track transitions, RTL alignment, `Semantics(toggled: ...)`,
/// and controlled/uncontrolled usage.
class FluxSwitch extends StatefulWidget {
  const FluxSwitch({
    super.key,
    this.value,
    this.initialValue = false,
    this.onChanged,
    this.size = FluxSwitchSize.md,
    this.label,
    this.description,
    this.trackColor,
    this.thumbColor,
    this.enabled = true,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.semanticLabel,
    this.padding = EdgeInsetsDirectional.zero,
  });

  /// Controlled value. When `null`, the switch operates in uncontrolled mode
  /// starting from [initialValue].
  final bool? value;

  /// Initial value for uncontrolled mode.
  final bool initialValue;

  /// Callback invoked with the toggled value.
  final ValueChanged<bool>? onChanged;

  final FluxSwitchSize size;
  final Widget? label;
  final Widget? description;

  /// Optional per-instance track color resolver.
  final WidgetStateProperty<Color?>? trackColor;

  /// Optional per-instance thumb color resolver.
  final WidgetStateProperty<Color?>? thumbColor;

  final bool enabled;
  final FocusNode? focusNode;
  final bool autofocus;
  final ValueChanged<bool>? onFocusChange;
  final String? semanticLabel;
  final EdgeInsetsDirectional padding;

  @override
  State<FluxSwitch> createState() => _FluxSwitchState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<bool?>('value', value, defaultValue: null),
    );
    properties.add(EnumProperty<FluxSwitchSize>('size', size));
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}

class _FluxSwitchState extends State<FluxSwitch> {
  late bool _uncontrolledValue;

  bool get _isControlled => widget.value != null;
  bool get _currentValue => _isControlled ? widget.value! : _uncontrolledValue;
  bool get _isInteractive =>
      widget.enabled && (widget.onChanged != null || !_isControlled);

  @override
  void initState() {
    super.initState();
    _uncontrolledValue = widget.initialValue;
  }

  void _toggle() {
    if (!_isInteractive) {
      return;
    }
    final next = !_currentValue;
    if (!_isControlled) {
      setState(() => _uncontrolledValue = next);
    }
    widget.onChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final theme = context.fluxSwitchTheme;
    final anim = context.fluxAnimation;
    final typography = context.fluxTypography;

    final (trackW, trackH) = switch (widget.size) {
      FluxSwitchSize.sm => (theme.trackWidthSm, theme.trackHeightSm),
      FluxSwitchSize.md => (theme.trackWidthMd, theme.trackHeightMd),
      FluxSwitchSize.lg => (theme.trackWidthLg, theme.trackHeightLg),
    };
    final thumbDiameter = trackH - (theme.thumbPadding * 2);
    final isOn = _currentValue;
    final pillRadius = BorderRadius.circular(trackH / 2);

    final effectiveTrackColor = widget.trackColor ??
        theme.trackColor ??
        WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabled;
          }
          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }
          return colors.borderStrong;
        });

    final effectiveThumbColor = widget.thumbColor ??
        theme.thumbColor ??
        WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabledForeground;
          }
          return colors.background;
        });

    return Semantics(
      container: true,
      toggled: isOn,
      enabled: _isInteractive,
      label: widget.semanticLabel,
      onTap: _isInteractive ? _toggle : null,
      child: FluxPressable(
        enabled: _isInteractive,
        selected: isOn,
        onTap: _isInteractive ? _toggle : null,
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        onFocusChange: widget.onFocusChange,
        excludeFromSemantics: true,
        builder: (context, states, _) {
          final disabled = states.contains(WidgetState.disabled);
          final resolvedTrack =
              effectiveTrackColor.resolve(states) ?? colors.borderStrong;
          final resolvedThumb =
              effectiveThumbColor.resolve(states) ?? colors.background;

          final control = FluxFocusRing(
            states: states,
            borderRadius: pillRadius,
            child: AnimatedContainer(
              duration: anim.fast,
              curve: anim.standardCurve,
              width: trackW,
              height: trackH,
              padding: EdgeInsets.all(theme.thumbPadding),
              decoration: BoxDecoration(
                color: resolvedTrack,
                borderRadius: pillRadius,
              ),
              child: AnimatedAlign(
                duration: anim.fast,
                curve: anim.standardCurve,
                alignment: isOn
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Container(
                  width: thumbDiameter,
                  height: thumbDiameter,
                  decoration: BoxDecoration(
                    color: resolvedThumb,
                    shape: BoxShape.circle,
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: colors.shadow.withValues(alpha: 0.16),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );

          if (widget.label == null && widget.description == null) {
            return Padding(padding: widget.padding, child: control);
          }

          return Padding(
            padding: widget.padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: widget.description != null
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: <Widget>[
                control,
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
