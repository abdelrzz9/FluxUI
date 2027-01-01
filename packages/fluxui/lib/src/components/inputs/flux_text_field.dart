import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/icons/flux_icon.dart';
import '../../core/icons/flux_icons.dart';
import '../../core/primitives/flux_focus_ring.dart';
import '../../core/primitives/flux_pressable.dart';

/// Surface style variants for [FluxTextField].
enum FluxTextFieldVariant {
  outlined,
  filled,
}

/// Size presets for [FluxTextField].
enum FluxTextFieldSize {
  sm,
  md,
  lg,
}

/// Semantic validation state for [FluxTextField].
enum FluxFieldValidationState {
  none,
  error,
  success,
  warning,
}

/// Token-driven text field supporting `outlined`/`filled` variants, multiline
/// textarea, `none`/`error`/`success`/`warning` validation states, `prefix` &
/// `suffix` widgets, character `counter`, password visibility toggle,
/// [FocusNode]/[onFocusChange], [FluxFocusRing], [restorationId], and
/// [Semantics].
class FluxTextField extends StatefulWidget {
  const FluxTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.variant = FluxTextFieldVariant.outlined,
    this.size = FluxTextFieldSize.md,
    this.validationState = FluxFieldValidationState.none,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefix,
    this.suffix,
    this.counter,
    this.showCounter = false,
    this.maxLength,
    this.obscureText = false,
    this.showPasswordToggle = false,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.minLines,
    this.maxLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.focusNode,
    this.onFocusChange,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.restorationId,
    this.semanticLabel,
  }) : assert(
          controller == null || initialValue == null,
          'Provide either controller or initialValue, not both.',
        );

  /// Multiline textarea convenience constructor.
  const FluxTextField.textarea({
    super.key,
    this.controller,
    this.initialValue,
    this.variant = FluxTextFieldVariant.outlined,
    this.size = FluxTextFieldSize.md,
    this.validationState = FluxFieldValidationState.none,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefix,
    this.suffix,
    this.counter,
    this.showCounter = false,
    this.maxLength,
    this.textCapitalization = TextCapitalization.sentences,
    this.inputFormatters,
    this.minLines = 3,
    this.maxLines = 6,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.focusNode,
    this.onFocusChange,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.restorationId,
    this.semanticLabel,
  })  : obscureText = false,
        showPasswordToggle = false,
        keyboardType = TextInputType.multiline,
        textInputAction = TextInputAction.newline,
        assert(
          controller == null || initialValue == null,
          'Provide either controller or initialValue, not both.',
        );

  /// Password field convenience constructor with built-in visibility toggle.
  const FluxTextField.password({
    super.key,
    this.controller,
    this.initialValue,
    this.variant = FluxTextFieldVariant.outlined,
    this.size = FluxTextFieldSize.md,
    this.validationState = FluxFieldValidationState.none,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefix,
    this.suffix,
    this.counter,
    this.showCounter = false,
    this.maxLength,
    this.textInputAction,
    this.inputFormatters,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.focusNode,
    this.onFocusChange,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.restorationId,
    this.semanticLabel,
  })  : obscureText = true,
        showPasswordToggle = true,
        keyboardType = TextInputType.visiblePassword,
        textCapitalization = TextCapitalization.none,
        minLines = 1,
        maxLines = 1,
        assert(
          controller == null || initialValue == null,
          'Provide either controller or initialValue, not both.',
        );

  final TextEditingController? controller;
  final String? initialValue;
  final FluxTextFieldVariant variant;
  final FluxTextFieldSize size;
  final FluxFieldValidationState validationState;
  final Widget? label;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final Widget? prefix;
  final Widget? suffix;
  final Widget? counter;
  final bool showCounter;
  final int? maxLength;
  final bool obscureText;
  final bool showPasswordToggle;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final int? minLines;
  final int? maxLines;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final FocusNode? focusNode;
  final ValueChanged<bool>? onFocusChange;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final String? restorationId;
  final String? semanticLabel;

  @override
  State<FluxTextField> createState() => _FluxTextFieldState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<FluxTextFieldVariant>('variant', variant));
    properties.add(EnumProperty<FluxTextFieldSize>('size', size));
    properties.add(
      EnumProperty<FluxFieldValidationState>(
        'validationState',
        validationState,
      ),
    );
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties
        .add(FlagProperty('readOnly', value: readOnly, ifTrue: 'readOnly'));
    properties.add(
        FlagProperty('obscureText', value: obscureText, ifTrue: 'obscured'));
    properties.add(IntProperty('maxLength', maxLength, defaultValue: null));
    properties.add(
      StringProperty('restorationId', restorationId, defaultValue: null),
    );
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}

class _FluxTextFieldState extends State<FluxTextField> with RestorationMixin {
  RestorableTextEditingController? _restorableController;
  FocusNode? _internalFocusNode;
  late bool _obscured;
  bool _isFocused = false;

  @override
  String? get restorationId => widget.restorationId;

  TextEditingController get _effectiveController =>
      widget.controller ?? _restorableController!.value;

  FocusNode get _effectiveFocusNode => widget.focusNode ?? _internalFocusNode!;

  @override
  void initState() {
    super.initState();
    _obscured = widget.obscureText;
    if (widget.controller == null) {
      _restorableController = RestorableTextEditingController(
        text: widget.initialValue ?? '',
      );
    } else {
      widget.controller!.addListener(_handleTextChanged);
    }
    if (widget.focusNode == null) {
      _internalFocusNode = FocusNode(debugLabel: 'FluxTextField');
    }
    _effectiveFocusNode.addListener(_handleFocusChanged);
  }

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    if (_restorableController != null) {
      registerForRestoration(_restorableController!, 'text_controller');
      _restorableController!.value
        ..removeListener(_handleTextChanged)
        ..addListener(_handleTextChanged);
    }
  }

  @override
  void didUpdateWidget(covariant FluxTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.obscureText != widget.obscureText) {
      _obscured = widget.obscureText;
    }
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)
          ?.removeListener(_handleFocusChanged);
      if (widget.focusNode == null) {
        _internalFocusNode ??= FocusNode(debugLabel: 'FluxTextField');
      } else {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      _effectiveFocusNode.addListener(_handleFocusChanged);
    }
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _restorableController?.value)
          ?.removeListener(_handleTextChanged);
      if (widget.controller == null) {
        _restorableController ??= RestorableTextEditingController(
          text: widget.initialValue ?? '',
        );
      } else {
        _restorableController?.dispose();
        _restorableController = null;
      }
      _effectiveController.addListener(_handleTextChanged);
    }
  }

  @override
  void dispose() {
    _effectiveFocusNode.removeListener(_handleFocusChanged);
    _internalFocusNode?.dispose();
    _effectiveController.removeListener(_handleTextChanged);
    _restorableController?.dispose();
    super.dispose();
  }

  void _handleFocusChanged() {
    final focused = _effectiveFocusNode.hasFocus;
    if (_isFocused != focused) {
      setState(() => _isFocused = focused);
      widget.onFocusChange?.call(focused);
    }
  }

  void _handleTextChanged() {
    if (widget.showCounter || widget.maxLength != null) {
      if (mounted) {
        setState(() {});
      }
    }
  }

  FluxFieldValidationState get _effectiveValidationState {
    if (widget.errorText != null && widget.errorText!.isNotEmpty) {
      return FluxFieldValidationState.error;
    }
    return widget.validationState;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final theme = context.fluxTextFieldTheme;
    final typography = context.fluxTypography;
    final validation = _effectiveValidationState;

    final radius = BorderRadius.circular(theme.borderRadius);
    final contentPadding = switch (widget.size) {
      FluxTextFieldSize.sm => theme.paddingSm,
      FluxTextFieldSize.md => theme.paddingMd,
      FluxTextFieldSize.lg => theme.paddingLg,
    };

    final validationColor = switch (validation) {
      FluxFieldValidationState.none => null,
      FluxFieldValidationState.error => theme.errorColor ?? colors.destructive,
      FluxFieldValidationState.success => theme.successColor ?? colors.success,
      FluxFieldValidationState.warning => theme.warningColor ?? colors.warning,
    };

    final baseBorderColor =
        validationColor ?? theme.borderColor ?? colors.borderStrong;
    final focusedBorderColor =
        validationColor ?? theme.focusedBorderColor ?? colors.primary;

    final fillColor = switch (widget.variant) {
      FluxTextFieldVariant.outlined =>
        theme.fillColor ?? (widget.enabled ? colors.background : colors.muted),
      FluxTextFieldVariant.filled =>
        theme.fillColor ?? (widget.enabled ? colors.muted : colors.disabled),
    };

    final border = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
        color: widget.variant == FluxTextFieldVariant.filled &&
                validation == FluxFieldValidationState.none
            ? Colors.transparent
            : baseBorderColor,
        width: theme.borderWidth,
      ),
    );

    final focusedBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
        color: focusedBorderColor,
        width: theme.focusedBorderWidth,
      ),
    );

    final disabledBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
        color: colors.disabled,
        width: theme.borderWidth,
      ),
    );

    Widget? trailingWidget;
    if (widget.showPasswordToggle || widget.suffix != null) {
      trailingWidget = Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (widget.suffix != null) widget.suffix!,
          if (widget.showPasswordToggle)
            FluxPressable(
              enabled: widget.enabled,
              semanticLabel: _obscured ? 'Show password' : 'Hide password',
              onTap: widget.enabled
                  ? () => setState(() => _obscured = !_obscured)
                  : null,
              padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                EdgeInsets.all(6),
              ),
              child: ExcludeSemantics(
                child: FluxIcon(
                  _obscured ? FluxIcons.eye : FluxIcons.eyeOff,
                  size: 18,
                  color: colors.mutedForeground,
                ),
              ),
            ),
        ],
      );
    }

    final textStyle = switch (widget.size) {
      FluxTextFieldSize.sm => typography.paragraphXs,
      FluxTextFieldSize.md => typography.paragraphSm,
      FluxTextFieldSize.lg => typography.paragraphMd,
    };

    final messageText = widget.errorText ?? widget.helperText;
    final messageColor = validationColor ?? colors.mutedForeground;

    Widget? resolvedCounter = widget.counter;
    if (resolvedCounter == null &&
        (widget.showCounter || widget.maxLength != null)) {
      final len = _effectiveController.text.length;
      final text =
          widget.maxLength != null ? '$len/${widget.maxLength}' : '$len';
      resolvedCounter = Text(
        text,
        style: typography.labelSm.copyWith(color: colors.mutedForeground),
      );
    }

    return Semantics(
      container: true,
      label: widget.semanticLabel,
      textField: true,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      obscured: _obscured,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (widget.label != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 6),
              child: DefaultTextStyle.merge(
                style: typography.labelMd.copyWith(
                  color: widget.enabled
                      ? colors.foreground
                      : colors.disabledForeground,
                ),
                child: widget.label!,
              ),
            ),
          FluxFocusRing(
            focused: _isFocused,
            enabled: widget.enabled,
            borderRadius: radius,
            color: validationColor ?? colors.ring,
            child: TextField(
              controller: _effectiveController,
              focusNode: _effectiveFocusNode,
              restorationId: widget.restorationId != null
                  ? '${widget.restorationId}_inner'
                  : null,
              enabled: widget.enabled,
              readOnly: widget.readOnly,
              autofocus: widget.autofocus,
              obscureText: _obscured,
              keyboardType: widget.keyboardType,
              textInputAction: widget.textInputAction,
              textCapitalization: widget.textCapitalization,
              inputFormatters: widget.inputFormatters,
              minLines: widget.minLines,
              maxLines: _obscured ? 1 : widget.maxLines,
              maxLength: widget.maxLength,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              onTap: widget.onTap,
              style: textStyle.copyWith(
                color: widget.enabled
                    ? colors.foreground
                    : colors.disabledForeground,
              ),
              cursorColor: focusedBorderColor,
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: fillColor,
                hintText: widget.hintText,
                hintStyle: textStyle.copyWith(color: colors.mutedForeground),
                counterText: '',
                contentPadding: contentPadding,
                prefixIcon: widget.prefix != null
                    ? Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: 10,
                          end: 6,
                        ),
                        child: widget.prefix,
                      )
                    : null,
                prefixIconConstraints:
                    const BoxConstraints(minWidth: 0, minHeight: 0),
                suffixIcon: trailingWidget != null
                    ? Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: 6,
                          end: 10,
                        ),
                        child: trailingWidget,
                      )
                    : null,
                suffixIconConstraints:
                    const BoxConstraints(minWidth: 0, minHeight: 0),
                border: border,
                enabledBorder: border,
                focusedBorder: focusedBorder,
                disabledBorder: disabledBorder,
              ),
            ),
          ),
          if (messageText != null || resolvedCounter != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: messageText != null
                        ? Text(
                            messageText,
                            style: typography.paragraphXs
                                .copyWith(color: messageColor),
                          )
                        : const SizedBox.shrink(),
                  ),
                  if (resolvedCounter != null) ...<Widget>[
                    const SizedBox(width: 8),
                    resolvedCounter,
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}
