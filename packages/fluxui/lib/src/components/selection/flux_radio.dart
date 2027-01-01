import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/primitives/flux_focus_ring.dart';
import '../../core/primitives/flux_pressable.dart';

/// Size presets for [FluxRadio] and [FluxRadioGroup].
enum FluxRadioSize {
  sm,
  md,
  lg,
}

class _FluxRadioGroupScope<T> extends InheritedWidget {
  const _FluxRadioGroupScope({
    required this.groupValue,
    required this.onSelect,
    required this.enabled,
    required this.size,
    required super.child,
  });

  final T? groupValue;
  final ValueChanged<T> onSelect;
  final bool enabled;
  final FluxRadioSize size;

  static _FluxRadioGroupScope<T>? maybeOf<T>(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_FluxRadioGroupScope<T>>();
  }

  @override
  bool updateShouldNotify(covariant _FluxRadioGroupScope<T> oldWidget) {
    return oldWidget.groupValue != groupValue ||
        oldWidget.enabled != enabled ||
        oldWidget.size != size;
  }
}

/// Manages selection state for descendant [FluxRadio] widgets in either
/// controlled (`value != null`) or uncontrolled (`initialValue`) mode.
class FluxRadioGroup<T> extends StatefulWidget {
  const FluxRadioGroup({
    super.key,
    required this.children,
    this.value,
    this.initialValue,
    this.onChanged,
    this.direction = Axis.vertical,
    this.spacing,
    this.size = FluxRadioSize.md,
    this.enabled = true,
    this.semanticLabel,
  });

  final List<Widget> children;

  /// Controlled selected value. When `null` and [initialValue] is used (or
  /// uncontrolled), the group manages its own selection state internally.
  final T? value;

  /// Initial value for uncontrolled mode.
  final T? initialValue;

  /// Called when a radio option is selected.
  final ValueChanged<T>? onChanged;

  final Axis direction;
  final double? spacing;
  final FluxRadioSize size;
  final bool enabled;
  final String? semanticLabel;

  @override
  State<FluxRadioGroup<T>> createState() => _FluxRadioGroupState<T>();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<T?>('value', value, defaultValue: null));
    properties.add(EnumProperty<Axis>('direction', direction));
    properties.add(EnumProperty<FluxRadioSize>('size', size));
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}

class _FluxRadioGroupState<T> extends State<FluxRadioGroup<T>> {
  T? _uncontrolledValue;

  bool get _isControlled => widget.value != null;
  T? get _currentValue => _isControlled ? widget.value : _uncontrolledValue;

  @override
  void initState() {
    super.initState();
    _uncontrolledValue = widget.initialValue;
  }

  void _handleSelect(T next) {
    if (!widget.enabled) {
      return;
    }
    if (!_isControlled) {
      setState(() => _uncontrolledValue = next);
    }
    widget.onChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.fluxRadioTheme;
    final gap = widget.spacing ?? theme.groupSpacing;

    Widget layout;
    if (widget.direction == Axis.horizontal) {
      layout = Wrap(
        spacing: gap,
        runSpacing: gap,
        children: widget.children,
      );
    } else {
      layout = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          for (var i = 0; i < widget.children.length; i++) ...<Widget>[
            if (i > 0) SizedBox(height: gap),
            widget.children[i],
          ],
        ],
      );
    }

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: widget.semanticLabel,
      child: _FluxRadioGroupScope<T>(
        groupValue: _currentValue,
        onSelect: _handleSelect,
        enabled: widget.enabled,
        size: widget.size,
        child: layout,
      ),
    );
  }
}

/// Token-driven radio button built on [FluxPressable] and [FluxFocusRing],
/// working standalone or inside a [FluxRadioGroup].
class FluxRadio<T> extends StatelessWidget {
  const FluxRadio({
    super.key,
    required this.value,
    this.groupValue,
    this.onChanged,
    this.size,
    this.label,
    this.description,
    this.enabled = true,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.semanticLabel,
    this.padding = EdgeInsetsDirectional.zero,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T>? onChanged;
  final FluxRadioSize? size;
  final Widget? label;
  final Widget? description;
  final bool enabled;
  final FocusNode? focusNode;
  final bool autofocus;
  final ValueChanged<bool>? onFocusChange;
  final String? semanticLabel;
  final EdgeInsetsDirectional padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final theme = context.fluxRadioTheme;
    final anim = context.fluxAnimation;
    final typography = context.fluxTypography;
    final scope = _FluxRadioGroupScope.maybeOf<T>(context);

    final effectiveGroupValue = groupValue ?? scope?.groupValue;
    final effectiveSize = size ?? scope?.size ?? FluxRadioSize.md;
    final effectiveEnabled = enabled && (scope?.enabled ?? true);
    final isSelected = effectiveGroupValue == value;

    void handleSelect() {
      onChanged?.call(value);
      scope?.onSelect(value);
    }

    final isInteractive =
        effectiveEnabled && (onChanged != null || scope != null);

    final outerSize = switch (effectiveSize) {
      FluxRadioSize.sm => theme.sizeSm,
      FluxRadioSize.md => theme.sizeMd,
      FluxRadioSize.lg => theme.sizeLg,
    };
    final innerDotSize = outerSize * 0.48;
    final activeColor = theme.activeColor ?? colors.primary;
    final borderColor = theme.borderColor ?? colors.borderStrong;

    return Semantics(
      container: true,
      inMutuallyExclusiveGroup: true,
      checked: isSelected,
      enabled: isInteractive,
      label: semanticLabel,
      onTap: isInteractive ? handleSelect : null,
      child: FluxPressable(
        enabled: isInteractive,
        selected: isSelected,
        onTap: isInteractive ? handleSelect : null,
        focusNode: focusNode,
        autofocus: autofocus,
        onFocusChange: onFocusChange,
        excludeFromSemantics: true,
        builder: (context, states, _) {
          final disabled = states.contains(WidgetState.disabled);
          final resolvedBorder = disabled
              ? colors.disabled
              : isSelected
                  ? activeColor
                  : states.contains(WidgetState.hovered)
                      ? activeColor
                      : borderColor;
          final dotColor = disabled ? colors.disabled : activeColor;

          final indicator = FluxFocusRing(
            states: states,
            borderRadius: BorderRadius.circular(outerSize),
            child: AnimatedContainer(
              duration: anim.fast,
              curve: anim.standardCurve,
              width: outerSize,
              height: outerSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: resolvedBorder,
                  width: theme.borderWidth,
                ),
              ),
              child: Center(
                child: AnimatedScale(
                  duration: anim.fast,
                  curve: anim.standardCurve,
                  scale: isSelected ? 1.0 : 0.0,
                  child: Container(
                    width: innerDotSize,
                    height: innerDotSize,
                    decoration: BoxDecoration(
                      color: dotColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          );

          if (label == null && description == null) {
            return Padding(padding: padding, child: indicator);
          }

          return Padding(
            padding: padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: description != null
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
                      if (label != null)
                        DefaultTextStyle.merge(
                          style: typography.paragraphSm.copyWith(
                            color: disabled
                                ? colors.disabledForeground
                                : colors.foreground,
                          ),
                          child: label!,
                        ),
                      if (description != null)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(top: 2),
                          child: DefaultTextStyle.merge(
                            style: typography.paragraphXs.copyWith(
                              color: colors.mutedForeground,
                            ),
                            child: description!,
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

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<T>('value', value));
    properties.add(
      DiagnosticsProperty<T?>('groupValue', groupValue, defaultValue: null),
    );
    properties.add(
      EnumProperty<FluxRadioSize?>('size', size, defaultValue: null),
    );
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}
