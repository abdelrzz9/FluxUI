import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/icons/flux_icon.dart';
import '../../core/icons/flux_icons.dart';
import '../../core/primitives/flux_pressable.dart';
import 'flux_text_field.dart';

/// Search input built on top of [FluxTextField] with an automatic search icon,
/// conditional clear button, debounced [onSearch] callback, and [onClear].
class FluxSearchField extends StatefulWidget {
  const FluxSearchField({
    super.key,
    this.controller,
    this.initialValue,
    this.hintText = 'Search',
    this.variant = FluxTextFieldVariant.outlined,
    this.size = FluxTextFieldSize.md,
    this.onChanged,
    this.onSearch,
    this.onSubmitted,
    this.onClear,
    this.debounceDuration = const Duration(milliseconds: 300),
    this.enabled = true,
    this.autofocus = false,
    this.focusNode,
    this.onFocusChange,
    this.restorationId,
    this.semanticLabel = 'Search',
  }) : assert(
          controller == null || initialValue == null,
          'Provide either controller or initialValue, not both.',
        );

  final TextEditingController? controller;
  final String? initialValue;
  final String hintText;
  final FluxTextFieldVariant variant;
  final FluxTextFieldSize size;

  /// Invoked immediately on every keystroke.
  final ValueChanged<String>? onChanged;

  /// Invoked after [debounceDuration] of inactivity (and immediately on clear
  /// or submit).
  final ValueChanged<String>? onSearch;

  /// Invoked when the user submits via the keyboard search action.
  final ValueChanged<String>? onSubmitted;

  /// Invoked when the user taps the clear button.
  final VoidCallback? onClear;

  /// Debounce window applied to [onSearch].
  final Duration debounceDuration;

  final bool enabled;
  final bool autofocus;
  final FocusNode? focusNode;
  final ValueChanged<bool>? onFocusChange;
  final String? restorationId;
  final String? semanticLabel;

  @override
  State<FluxSearchField> createState() => _FluxSearchFieldState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('hintText', hintText));
    properties.add(EnumProperty<FluxTextFieldVariant>('variant', variant));
    properties.add(EnumProperty<FluxTextFieldSize>('size', size));
    properties.add(
      DiagnosticsProperty<Duration>('debounceDuration', debounceDuration),
    );
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}

class _FluxSearchFieldState extends State<FluxSearchField> {
  TextEditingController? _internalController;
  Timer? _debounceTimer;
  bool _hasText = false;

  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController =
          TextEditingController(text: widget.initialValue ?? '');
    }
    _hasText = _effectiveController.text.isNotEmpty;
    _effectiveController.addListener(_syncHasText);
  }

  @override
  void didUpdateWidget(covariant FluxSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _internalController)
          ?.removeListener(_syncHasText);
      if (widget.controller == null) {
        _internalController ??=
            TextEditingController(text: widget.initialValue ?? '');
      } else {
        _internalController?.dispose();
        _internalController = null;
      }
      _effectiveController.addListener(_syncHasText);
      _hasText = _effectiveController.text.isNotEmpty;
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _effectiveController.removeListener(_syncHasText);
    _internalController?.dispose();
    super.dispose();
  }

  void _syncHasText() {
    final next = _effectiveController.text.isNotEmpty;
    if (next != _hasText && mounted) {
      setState(() => _hasText = next);
    }
  }

  void _handleChanged(String value) {
    widget.onChanged?.call(value);
    if (widget.onSearch == null) {
      return;
    }
    _debounceTimer?.cancel();
    if (widget.debounceDuration == Duration.zero) {
      widget.onSearch!(value);
    } else {
      _debounceTimer = Timer(widget.debounceDuration, () {
        if (mounted) {
          widget.onSearch?.call(value);
        }
      });
    }
  }

  void _handleSubmitted(String value) {
    _debounceTimer?.cancel();
    widget.onSearch?.call(value);
    widget.onSubmitted?.call(value);
  }

  void _handleClear() {
    _debounceTimer?.cancel();
    _effectiveController.clear();
    widget.onClear?.call();
    widget.onChanged?.call('');
    widget.onSearch?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;

    return FluxTextField(
      controller: _effectiveController,
      variant: widget.variant,
      size: widget.size,
      hintText: widget.hintText,
      enabled: widget.enabled,
      autofocus: widget.autofocus,
      focusNode: widget.focusNode,
      onFocusChange: widget.onFocusChange,
      restorationId: widget.restorationId,
      semanticLabel: widget.semanticLabel,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      onChanged: _handleChanged,
      onSubmitted: _handleSubmitted,
      prefix: ExcludeSemantics(
        child: FluxIcon(
          FluxIcons.search,
          size: 18,
          color: colors.mutedForeground,
        ),
      ),
      suffix: _hasText && widget.enabled
          ? FluxPressable(
              semanticLabel: 'Clear search',
              onTap: _handleClear,
              padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                EdgeInsets.all(4),
              ),
              child: ExcludeSemantics(
                child: FluxIcon(
                  FluxIcons.close,
                  size: 16,
                  color: colors.mutedForeground,
                ),
              ),
            )
          : null,
    );
  }
}
