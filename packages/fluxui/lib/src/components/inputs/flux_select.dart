import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/icons/flux_icon.dart';
import '../../core/icons/flux_icons.dart';
import '../../core/primitives/flux_pressable.dart';
import '../navigation/flux_dropdown_menu.dart';
import 'flux_text_field.dart';

/// Typed option entry for [FluxSelect].
@immutable
final class FluxSelectOption<T> {
  const FluxSelectOption({
    required this.value,
    required this.label,
    this.description,
    this.leading,
    this.enabled = true,
  });

  final T value;
  final String label;
  final String? description;
  final Widget? leading;
  final bool enabled;
}

/// Token-driven select/combobox built on [FluxTextField] and
/// [FluxDropdownMenu], supporting single and multiple selection, in-dropdown
/// search/filter, custom option creation ([onCreate]), clearable selection,
/// and [FluxSelectTheme].
class FluxSelect<T> extends StatefulWidget {
  /// Single-selection constructor.
  const FluxSelect({
    super.key,
    required this.options,
    this.value,
    this.onChanged,
    this.label,
    this.hintText = 'Select an option',
    this.searchHintText = 'Search...',
    this.emptyText = 'No options found',
    this.searchable = false,
    this.clearable = false,
    this.onCreate,
    this.enabled = true,
    this.variant = FluxTextFieldVariant.outlined,
    this.size = FluxTextFieldSize.md,
    this.validationState = FluxFieldValidationState.none,
    this.helperText,
    this.errorText,
    this.semanticLabel,
  })  : isMultiple = false,
        values = const [],
        onMultipleChanged = null;

  /// Multi-selection constructor.
  const FluxSelect.multiple({
    super.key,
    required this.options,
    required this.values,
    ValueChanged<List<T>>? onChanged,
    this.label,
    this.hintText = 'Select options',
    this.searchHintText = 'Search...',
    this.emptyText = 'No options found',
    this.searchable = false,
    this.clearable = false,
    this.onCreate,
    this.enabled = true,
    this.variant = FluxTextFieldVariant.outlined,
    this.size = FluxTextFieldSize.md,
    this.validationState = FluxFieldValidationState.none,
    this.helperText,
    this.errorText,
    this.semanticLabel,
  })  : isMultiple = true,
        value = null,
        onChanged = null,
        onMultipleChanged = onChanged;

  final List<FluxSelectOption<T>> options;
  final bool isMultiple;
  final T? value;
  final List<T> values;
  final ValueChanged<T?>? onChanged;
  final ValueChanged<List<T>>? onMultipleChanged;
  final Widget? label;
  final String hintText;
  final String searchHintText;
  final String emptyText;
  final bool searchable;
  final bool clearable;

  /// Optional callback invoked when the user creates a custom option from the
  /// current search query.
  final ValueChanged<String>? onCreate;

  final bool enabled;
  final FluxTextFieldVariant variant;
  final FluxTextFieldSize size;
  final FluxFieldValidationState validationState;
  final String? helperText;
  final String? errorText;
  final String? semanticLabel;

  @override
  State<FluxSelect<T>> createState() => _FluxSelectState<T>();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
        .add(FlagProperty('isMultiple', value: isMultiple, ifTrue: 'multiple'));
    properties.add(IntProperty('optionCount', options.length));
    properties.add(
      FlagProperty('searchable', value: searchable, ifTrue: 'searchable'),
    );
    properties.add(
      FlagProperty('clearable', value: clearable, ifTrue: 'clearable'),
    );
    properties
        .add(FlagProperty('enabled', value: enabled, ifFalse: 'disabled'));
  }
}

class _FluxSelectState<T> extends State<FluxSelect<T>> {
  final TextEditingController _displayController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  bool _open = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _syncDisplayText();
  }

  @override
  void didUpdateWidget(covariant FluxSelect<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncDisplayText();
  }

  @override
  void dispose() {
    _displayController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  String _labelFor(T val) {
    for (final option in widget.options) {
      if (option.value == val) {
        return option.label;
      }
    }
    return val.toString();
  }

  void _syncDisplayText() {
    final text = widget.isMultiple
        ? widget.values.map(_labelFor).join(', ')
        : (widget.value != null ? _labelFor(widget.value as T) : '');
    if (_displayController.text != text) {
      _displayController.text = text;
    }
  }

  bool get _hasSelection =>
      widget.isMultiple ? widget.values.isNotEmpty : widget.value != null;

  void _handleClear() {
    if (widget.isMultiple) {
      widget.onMultipleChanged?.call(<T>[]);
    } else {
      widget.onChanged?.call(null);
    }
  }

  void _toggleMultiple(T val) {
    final next = List<T>.of(widget.values);
    if (next.contains(val)) {
      next.remove(val);
    } else {
      next.add(val);
    }
    widget.onMultipleChanged?.call(next);
  }

  List<FluxSelectOption<T>> get _filteredOptions {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) {
      return widget.options;
    }
    return widget.options.where((o) {
      final hay = '${o.label} ${o.description ?? ''}'.toLowerCase();
      return hay.contains(q);
    }).toList();
  }

  bool get _canCreate {
    if (widget.onCreate == null) {
      return false;
    }
    final q = _query.trim();
    if (q.isEmpty) {
      return false;
    }
    return !widget.options.any((o) => o.label.toLowerCase() == q.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final selectTheme = context.fluxSelectTheme;
    final typography = context.fluxTypography;

    final filtered = _filteredOptions;
    final menuItems = <Widget>[
      if (widget.searchable)
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 6, 6, 4),
          child: FluxTextField(
            controller: _searchController,
            size: FluxTextFieldSize.sm,
            hintText: widget.searchHintText,
            prefix: ExcludeSemantics(
              child: FluxIcon(
                FluxIcons.search,
                size: 14,
                color: colors.mutedForeground,
              ),
            ),
            onChanged: (val) => setState(() => _query = val),
          ),
        ),
      if (filtered.isEmpty && !_canCreate)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Text(
            widget.emptyText,
            style:
                typography.paragraphSm.copyWith(color: colors.mutedForeground),
          ),
        ),
      for (final option in filtered)
        if (widget.isMultiple)
          FluxDropdownMenu.checkboxItem(
            value: widget.values.contains(option.value),
            enabled: option.enabled,
            closeOnTap: false,
            onChanged: (_) => _toggleMultiple(option.value),
            child: Text(option.label),
          )
        else
          FluxDropdownMenu.radioItem<T>(
            value: option.value,
            groupValue: widget.value,
            enabled: option.enabled,
            closeOnTap: true,
            onChanged: (val) => widget.onChanged?.call(val),
            child: Text(option.label),
          ),
      if (_canCreate) ...<Widget>[
        if (filtered.isNotEmpty) FluxDropdownMenu.separator(),
        FluxDropdownMenu.item(
          leading: ExcludeSemantics(
            child: FluxIcon(FluxIcons.plus, size: 14, color: colors.primary),
          ),
          onTap: () {
            final trimmed = _query.trim();
            widget.onCreate?.call(trimmed);
            _searchController.clear();
            setState(() => _query = '');
          },
          child: Text('Create "${_query.trim()}"'),
        ),
      ],
    ];

    final suffix = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (widget.clearable && _hasSelection && widget.enabled)
          FluxPressable(
            semanticLabel: 'Clear selection',
            onTap: _handleClear,
            padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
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
        ExcludeSemantics(
          child: FluxIcon(
            _open ? FluxIcons.chevronUp : FluxIcons.chevronDown,
            size: 18,
            color: colors.mutedForeground,
          ),
        ),
      ],
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        FluxDropdownMenu(
          open: _open,
          enabled: widget.enabled,
          theme: context.fluxDropdownMenuTheme.copyWith(
            maxHeight: selectTheme.maxMenuHeight,
            borderRadius: selectTheme.borderRadius,
          ),
          onOpenChange: (next) {
            setState(() {
              _open = next;
              if (!next) {
                _query = '';
                _searchController.clear();
              }
            });
          },
          trigger: FluxTextField(
            controller: _displayController,
            readOnly: true,
            enabled: widget.enabled,
            variant: widget.variant,
            size: widget.size,
            validationState: widget.validationState,
            label: widget.label,
            hintText: widget.hintText,
            helperText: widget.helperText,
            errorText: widget.errorText,
            semanticLabel: widget.semanticLabel,
            suffix: suffix,
            onTap: widget.enabled ? () => setState(() => _open = !_open) : null,
          ),
          items: menuItems,
        ),
        if (widget.isMultiple && widget.values.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 6),
            child: Wrap(
              spacing: selectTheme.chipSpacing,
              runSpacing: selectTheme.chipSpacing,
              children: widget.values.map((val) {
                final chipBg =
                    selectTheme.chipBackgroundColor ?? colors.secondary;
                final chipFg = selectTheme.chipForegroundColor ??
                    colors.secondaryForeground;
                return Container(
                  padding: const EdgeInsetsDirectional.fromSTEB(8, 3, 4, 3),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        _labelFor(val),
                        style: typography.labelSm.copyWith(color: chipFg),
                      ),
                      if (widget.enabled) ...<Widget>[
                        const SizedBox(width: 4),
                        FluxPressable(
                          semanticLabel: 'Remove ${_labelFor(val)}',
                          onTap: () => _toggleMultiple(val),
                          child: ExcludeSemantics(
                            child: FluxIcon(
                              FluxIcons.close,
                              size: 12,
                              color: chipFg,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
