import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/primitives/flux_focus_ring.dart';

/// Builder for custom per-slot accessibility labels in [FluxInputOtp].
typedef FluxOtpSlotLabelBuilder = String Function(int index, int length);

/// Builder for optional visual separators between [FluxInputOtp] slots.
typedef FluxOtpSeparatorBuilder = Widget? Function(
    BuildContext context, int index);

/// Token-driven one-time passcode (OTP) input supporting [FluxInputOtpTheme],
/// clipboard paste, RTL layout, per-slot [Semantics], [RestorationMixin] state
/// preservation, and [FluxFocusRing].
class FluxInputOtp extends StatefulWidget {
  const FluxInputOtp({
    super.key,
    this.length = 6,
    this.initialValue,
    this.onChanged,
    this.onCompleted,
    this.enabled = true,
    this.autofocus = false,
    this.obscureText = false,
    this.obscuringCharacter = '•',
    this.keyboardType = TextInputType.number,
    this.hasError = false,
    this.inputFormatters,
    this.separatorBuilder,
    this.semanticLabelBuilder,
    this.restorationId,
    this.textDirection,
  }) : assert(length > 0, 'FluxInputOtp length must be greater than zero.');

  /// Number of OTP slots.
  final int length;

  /// Optional initial OTP value.
  final String? initialValue;

  /// Invoked whenever any slot value changes.
  final ValueChanged<String>? onChanged;

  /// Invoked when all [length] slots are filled.
  final ValueChanged<String>? onCompleted;

  /// Whether user interaction is enabled.
  final bool enabled;

  /// Whether the first slot requests focus automatically.
  final bool autofocus;

  /// Whether entered characters should be masked.
  final bool obscureText;

  /// Character used when [obscureText] is `true`.
  final String obscuringCharacter;

  /// Soft keyboard type for each slot (e.g., [TextInputType.number] or
  /// [TextInputType.text]).
  final TextInputType keyboardType;

  /// Whether the OTP slots should display error styling.
  final bool hasError;

  /// Optional custom input formatters applied to each slot.
  final List<TextInputFormatter>? inputFormatters;

  /// Optional separator widget builder rendered after slot `index`
  /// (`0 <= index < length - 1`).
  final FluxOtpSeparatorBuilder? separatorBuilder;

  /// Optional accessibility label builder for each slot.
  final FluxOtpSlotLabelBuilder? semanticLabelBuilder;

  /// Restoration ID for saving and restoring the OTP value across app restarts.
  final String? restorationId;

  /// Optional explicit text direction override. Defaults to the ambient
  /// [Directionality].
  final TextDirection? textDirection;

  @override
  State<FluxInputOtp> createState() => FluxInputOtpState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('length', length));
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(
      FlagProperty('obscureText', value: obscureText, ifTrue: 'obscured'),
    );
    properties.add(
      DiagnosticsProperty<TextInputType>('keyboardType', keyboardType),
    );
    properties.add(FlagProperty('hasError', value: hasError, ifTrue: 'error'));
    properties.add(
      StringProperty('restorationId', restorationId, defaultValue: null),
    );
    properties.add(
      EnumProperty<TextDirection?>(
        'textDirection',
        textDirection,
        defaultValue: null,
      ),
    );
  }
}

class FluxInputOtpState extends State<FluxInputOtp> with RestorationMixin {
  late final RestorableString _restoredValue;
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  bool _restored = false;

  @override
  String? get restorationId => widget.restorationId;

  /// Current concatenated OTP value across all slots.
  String get value => _controllers.map((c) => c.text).join();

  @override
  void initState() {
    super.initState();
    _restoredValue = RestorableString(widget.initialValue ?? '');
    _initSlots();
    _populateFromValue(widget.initialValue ?? '');
  }

  void _initSlots() {
    _controllers = List<TextEditingController>.generate(
      widget.length,
      (_) => TextEditingController(),
    );
    _focusNodes = List<FocusNode>.generate(widget.length, (index) {
      final node = FocusNode(debugLabel: 'FluxInputOtpSlot[$index]');
      node.addListener(() {
        if (mounted) {
          setState(() {});
        }
      });
      return node;
    });
  }

  void _disposeSlots() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
  }

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_restoredValue, 'otp_value');
    if (!_restored) {
      _restored = true;
      if (_restoredValue.value.isNotEmpty) {
        _populateFromValue(_restoredValue.value);
      }
    }
  }

  @override
  void didUpdateWidget(covariant FluxInputOtp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.length != widget.length) {
      final current = value;
      _disposeSlots();
      _initSlots();
      _populateFromValue(current);
    } else if (oldWidget.initialValue != widget.initialValue &&
        widget.initialValue != null) {
      _populateFromValue(widget.initialValue!);
      _restoredValue.value = value;
    }
  }

  @override
  void dispose() {
    _restoredValue.dispose();
    _disposeSlots();
    super.dispose();
  }

  /// Reads plain text from the system clipboard and pastes it starting at
  /// [startIndex].
  Future<void> pasteFromClipboard({int startIndex = 0}) async {
    if (!widget.enabled) {
      return;
    }
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text == null || text.isEmpty || !mounted) {
      return;
    }
    final sanitized = _sanitize(text);
    if (sanitized.isNotEmpty) {
      _applyPastedValue(sanitized, startIndex);
    }
  }

  /// Clears all OTP slots and optionally focuses the first slot.
  void clear({bool focusFirst = false}) {
    for (var i = 0; i < widget.length; i++) {
      _setControllerValue(i, '');
    }
    if (focusFirst && widget.enabled && _focusNodes.isNotEmpty) {
      _focusNodes.first.requestFocus();
    }
    _emitValue();
  }

  String _sanitize(String raw) {
    final noSpaces = raw.replaceAll(RegExp(r'\s+'), '');
    if (widget.keyboardType == TextInputType.number) {
      return noSpaces.replaceAll(RegExp('[^0-9]'), '');
    }
    return noSpaces.replaceAll(RegExp('[^A-Za-z0-9]'), '');
  }

  KeyEventResult _handleKeyEvent(
    KeyEvent event,
    int index,
    TextDirection direction,
  ) {
    if (event is! KeyDownEvent || !widget.enabled) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;
    final isControlOrMeta = HardwareKeyboard.instance.isControlPressed ||
        HardwareKeyboard.instance.isMetaPressed;

    if (isControlOrMeta && key == LogicalKeyboardKey.keyV) {
      pasteFromClipboard(startIndex: index);
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _setControllerValue(index - 1, '');
      _focusNodes[index - 1].requestFocus();
      _emitValue();
      return KeyEventResult.handled;
    }

    final movePrevious = direction == TextDirection.rtl
        ? LogicalKeyboardKey.arrowRight
        : LogicalKeyboardKey.arrowLeft;
    final moveNext = direction == TextDirection.rtl
        ? LogicalKeyboardKey.arrowLeft
        : LogicalKeyboardKey.arrowRight;

    if (key == movePrevious && index > 0) {
      _focusNodes[index - 1].requestFocus();
      return KeyEventResult.handled;
    }
    if (key == moveNext && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  void _handleChanged(String rawValue, int index) {
    final sanitized = _sanitize(rawValue);

    if (sanitized.length > 1) {
      _applyPastedValue(sanitized, index);
      return;
    }

    final nextChar =
        sanitized.isEmpty ? '' : sanitized.substring(sanitized.length - 1);
    _setControllerValue(index, nextChar);

    if (nextChar.isNotEmpty) {
      if (index < widget.length - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    }

    _emitValue();
  }

  void _applyPastedValue(String sanitized, int startIndex) {
    final chars = sanitized.split('');
    for (var offset = 0; offset < widget.length; offset++) {
      final target = startIndex + offset;
      if (target >= widget.length) {
        break;
      }
      final char = offset < chars.length ? chars[offset] : '';
      _setControllerValue(target, char);
    }

    final filled = math.min(chars.length, widget.length - startIndex);
    final lastFilled = startIndex + filled - 1;
    if (_isComplete) {
      _focusNodes.last.unfocus();
    } else if (lastFilled >= 0 && lastFilled < widget.length - 1) {
      _focusNodes[lastFilled + 1].requestFocus();
    }

    _emitValue();
  }

  void _populateFromValue(String raw) {
    final sanitized = _sanitize(raw);
    final chars = sanitized.split('');
    for (var i = 0; i < widget.length; i++) {
      _setControllerValue(i, i < chars.length ? chars[i] : '');
    }
  }

  void _setControllerValue(int index, String text) {
    _controllers[index].value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  bool get _isComplete => _controllers.every((c) => c.text.isNotEmpty);

  void _emitValue() {
    final current = value;
    _restoredValue.value = current;
    widget.onChanged?.call(current);
    if (_isComplete) {
      widget.onCompleted?.call(current);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final theme = context.fluxInputOtpTheme;
    final typography = context.fluxTypography;
    final effectiveDirection =
        widget.textDirection ?? Directionality.of(context);

    final radius = BorderRadius.circular(theme.borderRadius);
    final fillColor = theme.fillColor ??
        (widget.enabled
            ? colors.surface
            : colors.disabled.withValues(alpha: 0.4));
    final borderColor = widget.hasError
        ? (theme.errorBorderColor ?? colors.destructive)
        : (theme.borderColor ?? colors.borderStrong);
    final focusedBorderColor = widget.hasError
        ? (theme.errorBorderColor ?? colors.destructive)
        : (theme.focusedBorderColor ?? colors.primary);
    final textColor = widget.enabled
        ? (theme.textColor ?? colors.foreground)
        : colors.disabledForeground;

    final effectiveFormatters = widget.inputFormatters ??
        <TextInputFormatter>[
          LengthLimitingTextInputFormatter(widget.length),
          FilteringTextInputFormatter.allow(
            widget.keyboardType == TextInputType.number
                ? RegExp('[0-9]')
                : RegExp('[A-Za-z0-9]'),
          ),
        ];

    final children = <Widget>[];
    for (var index = 0; index < widget.length; index++) {
      final isFocused = _focusNodes[index].hasFocus;
      final slotLabel =
          widget.semanticLabelBuilder?.call(index, widget.length) ??
              'OTP slot ${index + 1} of ${widget.length}';

      children.add(
        Semantics(
          container: true,
          label: slotLabel,
          textField: true,
          enabled: widget.enabled,
          obscured: widget.obscureText,
          child: Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: (_, event) =>
                _handleKeyEvent(event, index, effectiveDirection),
            child: FluxFocusRing(
              focused: isFocused,
              enabled: widget.enabled,
              borderRadius: radius,
              child: SizedBox(
                width: theme.slotWidth,
                height: theme.slotHeight,
                child: TextField(
                  controller: _controllers[index],
                  focusNode: _focusNodes[index],
                  enabled: widget.enabled,
                  autofocus: widget.autofocus && index == 0,
                  keyboardType: widget.keyboardType,
                  textAlign: TextAlign.center,
                  textAlignVertical: TextAlignVertical.center,
                  obscureText: widget.obscureText,
                  obscuringCharacter: widget.obscuringCharacter,
                  inputFormatters: effectiveFormatters,
                  style: typography.headerSm.copyWith(color: textColor),
                  cursorColor: focusedBorderColor,
                  decoration: InputDecoration(
                    counterText: '',
                    isDense: true,
                    filled: true,
                    fillColor: fillColor,
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(
                      borderRadius: radius,
                      borderSide: BorderSide(
                        color: borderColor,
                        width: theme.borderWidth,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: radius,
                      borderSide: BorderSide(
                        color: borderColor,
                        width: theme.borderWidth,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: radius,
                      borderSide: BorderSide(
                        color: colors.disabled,
                        width: theme.borderWidth,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: radius,
                      borderSide: BorderSide(
                        color: focusedBorderColor,
                        width: theme.focusedBorderWidth,
                      ),
                    ),
                  ),
                  onChanged: (val) => _handleChanged(val, index),
                ),
              ),
            ),
          ),
        ),
      );

      if (index < widget.length - 1 && widget.separatorBuilder != null) {
        final separator = widget.separatorBuilder!(context, index);
        if (separator != null) {
          children.add(separator);
        }
      }
    }

    return Directionality(
      textDirection: effectiveDirection,
      child: Wrap(
        spacing: theme.slotGap,
        runSpacing: theme.slotGap,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: children,
      ),
    );
  }
}
