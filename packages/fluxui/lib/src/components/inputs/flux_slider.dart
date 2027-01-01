import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/primitives/flux_focus_ring.dart';
import '../../core/primitives/flux_pressable.dart';

/// Formatter for [FluxSlider] thumb value tooltips and semantic values.
typedef FluxSliderValueFormatter = String Function(double value);

/// Token-driven slider supporting single-thumb and dual-thumb range modes,
/// continuous and discrete snapping (`step` / `divisions`), RTL reversal,
/// keyboard adjustment with [FluxFocusRing], [FluxPressable] thumbs, value
/// tooltips, and full `Semantics(slider: true)` accessibility.
class FluxSlider extends StatefulWidget {
  /// Single-thumb slider constructor.
  const FluxSlider({
    super.key,
    required double this.value,
    this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.min = 0.0,
    this.max = 1.0,
    this.step,
    this.divisions,
    this.enabled = true,
    this.showTooltip = true,
    this.labelBuilder,
    this.semanticLabel,
    this.focusNode,
  })  : isRange = false,
        values = null,
        onRangeChanged = null,
        onRangeChangeStart = null,
        onRangeChangeEnd = null,
        assert(min < max, 'FluxSlider min must be less than max.'),
        assert(step == null || step > 0, 'FluxSlider step must be > 0.'),
        assert(
          divisions == null || divisions > 0,
          'FluxSlider divisions must be > 0.',
        );

  /// Dual-thumb range slider constructor.
  const FluxSlider.range({
    super.key,
    required RangeValues this.values,
    ValueChanged<RangeValues>? onChanged,
    ValueChanged<RangeValues>? onChangeStart,
    ValueChanged<RangeValues>? onChangeEnd,
    this.min = 0.0,
    this.max = 1.0,
    this.step,
    this.divisions,
    this.enabled = true,
    this.showTooltip = true,
    this.labelBuilder,
    this.semanticLabel,
    this.focusNode,
  })  : isRange = true,
        value = null,
        onChanged = null,
        onChangeStart = null,
        onChangeEnd = null,
        onRangeChanged = onChanged,
        onRangeChangeStart = onChangeStart,
        onRangeChangeEnd = onChangeEnd,
        assert(min < max, 'FluxSlider min must be less than max.'),
        assert(step == null || step > 0, 'FluxSlider step must be > 0.'),
        assert(
          divisions == null || divisions > 0,
          'FluxSlider divisions must be > 0.',
        );

  /// Whether this slider is in dual-thumb range mode.
  final bool isRange;

  /// Current value in single-thumb mode.
  final double? value;

  /// Current range in dual-thumb mode.
  final RangeValues? values;

  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;

  final ValueChanged<RangeValues>? onRangeChanged;
  final ValueChanged<RangeValues>? onRangeChangeStart;
  final ValueChanged<RangeValues>? onRangeChangeEnd;

  final double min;
  final double max;

  /// Optional discrete step increment.
  final double? step;

  /// Optional number of discrete intervals between [min] and [max].
  final int? divisions;

  final bool enabled;
  final bool showTooltip;
  final FluxSliderValueFormatter? labelBuilder;
  final String? semanticLabel;
  final FocusNode? focusNode;

  @override
  State<FluxSlider> createState() => _FluxSliderState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(FlagProperty('isRange', value: isRange, ifTrue: 'range'));
    properties.add(DoubleProperty('value', value, defaultValue: null));
    properties.add(
      DiagnosticsProperty<RangeValues?>('values', values, defaultValue: null),
    );
    properties.add(DoubleProperty('min', min));
    properties.add(DoubleProperty('max', max));
    properties.add(DoubleProperty('step', step, defaultValue: null));
    properties.add(IntProperty('divisions', divisions, defaultValue: null));
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}

class _FluxSliderState extends State<FluxSlider> {
  int? _activeThumb; // 0 = single or start thumb, 1 = end thumb
  bool _isDragging = false;
  double? _lastSingleValue;
  RangeValues? _lastRangeValues;
  final Set<int> _hoveredThumbs = <int>{};
  final Set<int> _focusedThumbs = <int>{};

  bool get _isInteractive =>
      widget.enabled &&
      (widget.isRange
          ? widget.onRangeChanged != null
          : widget.onChanged != null);

  double get _effectiveStep {
    if (widget.step != null) {
      return widget.step!;
    }
    if (widget.divisions != null) {
      return (widget.max - widget.min) / widget.divisions!;
    }
    return (widget.max - widget.min) / 20;
  }

  double _snap(double raw) {
    final clamped = raw.clamp(widget.min, widget.max).toDouble();
    final double? discreteStep = widget.step ??
        (widget.divisions != null
            ? (widget.max - widget.min) / widget.divisions!
            : null);
    if (discreteStep == null || discreteStep <= 0) {
      return clamped;
    }
    final steps = ((clamped - widget.min) / discreteStep).round();
    return (widget.min + steps * discreteStep)
        .clamp(widget.min, widget.max)
        .toDouble();
  }

  double _toFraction(double v) {
    final span = widget.max - widget.min;
    if (span <= 0) {
      return 0;
    }
    return ((v - widget.min) / span).clamp(0.0, 1.0);
  }

  double _fromLocalX(double dx, double width, TextDirection direction) {
    if (width <= 0) {
      return widget.min;
    }
    var fraction = (dx / width).clamp(0.0, 1.0);
    if (direction == TextDirection.rtl) {
      fraction = 1.0 - fraction;
    }
    return _snap(widget.min + fraction * (widget.max - widget.min));
  }

  String _format(double v) {
    if (widget.labelBuilder != null) {
      return widget.labelBuilder!(v);
    }
    if (widget.step != null && widget.step! >= 1) {
      return v.round().toString();
    }
    if (widget.divisions != null && (widget.max - widget.min) >= 10) {
      return v.round().toString();
    }
    return v.toStringAsFixed(1);
  }

  void _emitSingle(double next, {bool start = false, bool end = false}) {
    final snapped = _snap(next);
    _lastSingleValue = snapped;
    if (start) {
      widget.onChangeStart?.call(snapped);
    }
    widget.onChanged?.call(snapped);
    if (end) {
      widget.onChangeEnd?.call(snapped);
    }
  }

  void _emitRange(
    RangeValues next, {
    bool start = false,
    bool end = false,
  }) {
    final startVal = _snap(math.min(next.start, next.end));
    final endVal = _snap(math.max(next.start, next.end));
    final clamped = RangeValues(startVal, endVal);
    _lastRangeValues = clamped;
    if (start) {
      widget.onRangeChangeStart?.call(clamped);
    }
    widget.onRangeChanged?.call(clamped);
    if (end) {
      widget.onRangeChangeEnd?.call(clamped);
    }
  }

  void _adjustByDelta(int thumbIndex, double delta) {
    if (!_isInteractive) {
      return;
    }
    if (!widget.isRange) {
      final current = widget.value ?? widget.min;
      _emitSingle(current + delta, start: true, end: true);
    } else {
      final current = widget.values!;
      if (thumbIndex == 0) {
        final nextStart =
            (current.start + delta).clamp(widget.min, current.end).toDouble();
        _emitRange(
          RangeValues(nextStart, current.end),
          start: true,
          end: true,
        );
      } else {
        final nextEnd =
            (current.end + delta).clamp(current.start, widget.max).toDouble();
        _emitRange(
          RangeValues(current.start, nextEnd),
          start: true,
          end: true,
        );
      }
    }
  }

  KeyEventResult _handleThumbKey(
    KeyEvent event,
    int thumbIndex,
    TextDirection direction,
  ) {
    if (event is! KeyDownEvent || !_isInteractive) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    final step = _effectiveStep;
    final isRtl = direction == TextDirection.rtl;

    if (key == LogicalKeyboardKey.arrowRight) {
      _adjustByDelta(thumbIndex, isRtl ? -step : step);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft) {
      _adjustByDelta(thumbIndex, isRtl ? step : -step);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      _adjustByDelta(thumbIndex, step);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      _adjustByDelta(thumbIndex, -step);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home) {
      if (!widget.isRange) {
        _emitSingle(widget.min, start: true, end: true);
      } else if (thumbIndex == 0) {
        _emitRange(
          RangeValues(widget.min, widget.values!.end),
          start: true,
          end: true,
        );
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end) {
      if (!widget.isRange) {
        _emitSingle(widget.max, start: true, end: true);
      } else if (thumbIndex == 1) {
        _emitRange(
          RangeValues(widget.values!.start, widget.max),
          start: true,
          end: true,
        );
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _handleDragStart(
    double localX,
    double trackWidth,
    TextDirection direction,
  ) {
    if (!_isInteractive) {
      return;
    }
    final target = _fromLocalX(localX, trackWidth, direction);
    setState(() => _isDragging = true);
    if (!widget.isRange) {
      _activeThumb = 0;
      _emitSingle(target, start: true);
    } else {
      final current = widget.values!;
      final distStart = (target - current.start).abs();
      final distEnd = (target - current.end).abs();
      _activeThumb = distStart <= distEnd ? 0 : 1;
      final next = _activeThumb == 0
          ? RangeValues(math.min(target, current.end), current.end)
          : RangeValues(current.start, math.max(target, current.start));
      _emitRange(next, start: true);
    }
  }

  void _handleDragUpdate(
    double localX,
    double trackWidth,
    TextDirection direction,
  ) {
    if (!_isInteractive) {
      return;
    }
    final target = _fromLocalX(localX, trackWidth, direction);
    if (!widget.isRange) {
      _emitSingle(target);
    } else {
      final current = widget.values!;
      final next = _activeThumb == 0
          ? RangeValues(math.min(target, current.end), current.end)
          : RangeValues(current.start, math.max(target, current.start));
      _emitRange(next);
    }
  }

  void _handleDragEnd() {
    if (!_isDragging) {
      return;
    }
    setState(() => _isDragging = false);
    if (!widget.isRange) {
      widget.onChangeEnd
          ?.call(_lastSingleValue ?? _snap(widget.value ?? widget.min));
    } else if (_lastRangeValues != null || widget.values != null) {
      widget.onRangeChangeEnd?.call(_lastRangeValues ?? widget.values!);
    }
    _activeThumb = null;
  }

  Widget _buildThumb({
    required BuildContext context,
    required int thumbIndex,
    required double thumbValue,
    required double centerX,
    required double thumbSize,
    required FocusNode? focusNode,
    required TextDirection direction,
  }) {
    final colors = context.fluxColors;
    final theme = context.fluxSliderTheme;
    final typography = context.fluxTypography;
    final showTip = widget.showTooltip &&
        ((_isDragging && _activeThumb == thumbIndex) ||
            _hoveredThumbs.contains(thumbIndex) ||
            _focusedThumbs.contains(thumbIndex));

    final thumbColor = theme.thumbColor ?? colors.background;
    final thumbBorder = theme.thumbBorderColor ??
        (_isInteractive ? colors.primary : colors.disabled);
    final tipBg = theme.tooltipBackgroundColor ?? colors.foreground;
    final tipFg = theme.tooltipTextColor ?? colors.background;

    final thumb = Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (_, event) => _handleThumbKey(event, thumbIndex, direction),
      child: FluxPressable(
        enabled: _isInteractive,
        focusNode: focusNode,
        excludeFromSemantics: true,
        onTap: _isInteractive ? () {} : null,
        onHover: (hovered) {
          setState(() {
            if (hovered) {
              _hoveredThumbs.add(thumbIndex);
            } else {
              _hoveredThumbs.remove(thumbIndex);
            }
          });
        },
        onFocusChange: (focused) {
          setState(() {
            if (focused) {
              _focusedThumbs.add(thumbIndex);
            } else {
              _focusedThumbs.remove(thumbIndex);
            }
          });
        },
        builder: (context, states, _) {
          final isPressed = states.contains(WidgetState.pressed) ||
              (_isDragging && _activeThumb == thumbIndex);
          return FluxFocusRing(
            states: states,
            borderRadius: BorderRadius.circular(thumbSize),
            child: AnimatedScale(
              duration: context.fluxAnimation.fast,
              scale: isPressed ? 1.12 : 1.0,
              child: Container(
                width: thumbSize,
                height: thumbSize,
                decoration: BoxDecoration(
                  color: thumbColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: thumbBorder, width: 2),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: colors.shadow.withValues(alpha: 0.16),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );

    return Positioned(
      left: centerX - thumbSize / 2,
      top: 0,
      bottom: 0,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          thumb,
          if (showTip)
            Positioned(
              top: -28,
              child: ExcludeSemantics(
                child: IgnorePointer(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: tipBg,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      _format(thumbValue),
                      style: typography.labelSm.copyWith(color: tipFg),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final theme = context.fluxSliderTheme;
    final direction = Directionality.of(context);
    final isRtl = direction == TextDirection.rtl;

    final activeColor = theme.activeTrackColor ??
        (_isInteractive ? colors.primary : colors.disabled);
    final inactiveColor = theme.inactiveTrackColor ?? colors.muted;
    final radius = BorderRadius.circular(theme.borderRadius);

    final startVal = widget.isRange
        ? widget.values!.start.clamp(widget.min, widget.max).toDouble()
        : widget.min;
    final endVal = widget.isRange
        ? widget.values!.end.clamp(widget.min, widget.max).toDouble()
        : (widget.value ?? widget.min).clamp(widget.min, widget.max).toDouble();

    final fStart = _toFraction(startVal);
    final fEnd = _toFraction(endVal);

    final semanticValue = widget.isRange
        ? '${_format(startVal)} to ${_format(endVal)}'
        : _format(endVal);

    return Semantics(
      container: true,
      slider: true,
      enabled: _isInteractive,
      label: widget.semanticLabel,
      value: semanticValue,
      increasedValue: !widget.isRange
          ? _format((endVal + _effectiveStep).clamp(widget.min, widget.max))
          : null,
      decreasedValue: !widget.isRange
          ? _format((endVal - _effectiveStep).clamp(widget.min, widget.max))
          : null,
      onIncrease: _isInteractive && !widget.isRange
          ? () => _adjustByDelta(0, _effectiveStep)
          : null,
      onDecrease: _isInteractive && !widget.isRange
          ? () => _adjustByDelta(0, -_effectiveStep)
          : null,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final totalWidth =
              constraints.maxWidth.isFinite ? constraints.maxWidth : 240.0;
          final thumbSize = theme.thumbSize;
          final usableWidth = math.max(1.0, totalWidth - thumbSize);
          final halfThumb = thumbSize / 2;

          double posForFraction(double f) {
            final visual = isRtl ? (1.0 - f) : f;
            return halfThumb + visual * usableWidth;
          }

          final startX = posForFraction(fStart);
          final endX = posForFraction(fEnd);
          final activeLeft = math.min(startX, endX);
          final activeWidth = (endX - startX).abs();

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: _isInteractive
                ? (d) {
                    _handleDragStart(
                      d.localPosition.dx - halfThumb,
                      usableWidth,
                      direction,
                    );
                    _handleDragEnd();
                  }
                : null,
            onHorizontalDragStart: _isInteractive
                ? (d) => _handleDragStart(
                      d.localPosition.dx - halfThumb,
                      usableWidth,
                      direction,
                    )
                : null,
            onHorizontalDragUpdate: _isInteractive
                ? (d) => _handleDragUpdate(
                      d.localPosition.dx - halfThumb,
                      usableWidth,
                      direction,
                    )
                : null,
            onHorizontalDragEnd:
                _isInteractive ? (_) => _handleDragEnd() : null,
            onHorizontalDragCancel: _isInteractive ? _handleDragEnd : null,
            child: SizedBox(
              width: totalWidth,
              height: math.max(thumbSize + 12, 36),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: <Widget>[
                  // Inactive track
                  Positioned(
                    left: halfThumb,
                    right: halfThumb,
                    child: Container(
                      height: theme.trackHeight,
                      decoration: BoxDecoration(
                        color: inactiveColor,
                        borderRadius: radius,
                      ),
                    ),
                  ),
                  // Active track
                  Positioned(
                    left: activeLeft,
                    width: activeWidth,
                    child: Container(
                      height: theme.trackHeight,
                      decoration: BoxDecoration(
                        color: activeColor,
                        borderRadius: radius,
                      ),
                    ),
                  ),
                  if (widget.isRange)
                    _buildThumb(
                      context: context,
                      thumbIndex: 0,
                      thumbValue: startVal,
                      centerX: startX,
                      thumbSize: thumbSize,
                      focusNode: widget.focusNode,
                      direction: direction,
                    ),
                  _buildThumb(
                    context: context,
                    thumbIndex: widget.isRange ? 1 : 0,
                    thumbValue: endVal,
                    centerX: endX,
                    thumbSize: thumbSize,
                    focusNode: widget.isRange ? null : widget.focusNode,
                    direction: direction,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
