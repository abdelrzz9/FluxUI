import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../extensions/app_theme_context_extensions.dart';
import 'flux_pressable_style.dart';

/// Builder callback invoked by [FluxPressable] whenever its [WidgetState] set
/// changes.
typedef FluxPressableBuilder = Widget Function(
  BuildContext context,
  Set<WidgetState> states,
  Widget? child,
);

/// Base interaction primitive that unifies hover, press, focus, selected, and
/// disabled states through Flutter's [WidgetState] pattern.
///
/// Unlike Material's [InkWell], [FluxPressable] is completely decoupled from
/// Material splash/ripple effects so design-system components can compose their
/// own visual feedback (color fills, borders, scale, focus rings, or ripples).
class FluxPressable extends StatefulWidget {
  const FluxPressable({
    super.key,
    this.child,
    this.builder,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onSecondaryTap,
    this.onHover,
    this.onPressIn,
    this.onPressOut,
    this.onFocusChange,
    this.onStatesChanged,
    this.enabled = true,
    this.selected = false,
    this.focusNode,
    this.autofocus = false,
    this.canRequestFocus = true,
    this.skipTraversal = false,
    this.statesController,
    this.style,
    this.backgroundColor,
    this.foregroundColor,
    this.overlayColor,
    this.shadowColor,
    this.border,
    this.borderRadius,
    this.elevation,
    this.padding,
    this.mouseCursor,
    this.scale,
    this.opacity,
    this.clipBehavior = Clip.none,
    this.hitTestBehavior = HitTestBehavior.opaque,
    this.animationDuration,
    this.animationCurve = Curves.easeOutCubic,
    this.enableKeyboardActivation = true,
    this.semanticLabel,
    this.semanticHint,
    this.semanticButton = true,
    this.semanticChecked,
    this.excludeFromSemantics = false,
  }) : assert(
          child != null || builder != null,
          'FluxPressable requires either a child or a builder.',
        );

  /// Optional static child subtree. When [builder] is also provided, [child] is
  /// passed through untouched to avoid unnecessary rebuilds.
  final Widget? child;

  /// Optional state-aware builder receiving the active [WidgetState] set.
  final FluxPressableBuilder? builder;

  /// Called when the user taps the pressable or activates it via keyboard.
  final VoidCallback? onTap;

  /// Called when the user double-taps the pressable.
  final VoidCallback? onDoubleTap;

  /// Called when the user long-presses the pressable.
  final VoidCallback? onLongPress;

  /// Called on secondary pointer tap (e.g., right-click).
  final VoidCallback? onSecondaryTap;

  /// Called when pointer hover state changes.
  final ValueChanged<bool>? onHover;

  /// Called immediately when a press gesture begins.
  final VoidCallback? onPressIn;

  /// Called when a press gesture ends (completed or cancelled).
  final VoidCallback? onPressOut;

  /// Called when keyboard focus state changes.
  final ValueChanged<bool>? onFocusChange;

  /// Called whenever the resolved [WidgetState] set changes.
  final ValueChanged<Set<WidgetState>>? onStatesChanged;

  /// Whether interaction is enabled. When `false`, or when all gesture
  /// callbacks are null, [WidgetState.disabled] is active.
  final bool enabled;

  /// Whether [WidgetState.selected] is active.
  final bool selected;

  /// Optional external [FocusNode].
  final FocusNode? focusNode;

  /// Whether this widget should request focus when first mounted.
  final bool autofocus;

  /// Whether this widget can receive keyboard focus when enabled.
  final bool canRequestFocus;

  /// Whether to skip this node during focus traversal.
  final bool skipTraversal;

  /// Optional external [WidgetStatesController] for observing or driving state.
  final WidgetStatesController? statesController;

  /// Base [FluxPressableStyle] resolved against the current [WidgetState] set.
  final FluxPressableStyle? style;

  /// Convenience override for [FluxPressableStyle.backgroundColor].
  final WidgetStateProperty<Color?>? backgroundColor;

  /// Convenience override for [FluxPressableStyle.foregroundColor].
  final WidgetStateProperty<Color?>? foregroundColor;

  /// Convenience override for [FluxPressableStyle.overlayColor].
  final WidgetStateProperty<Color?>? overlayColor;

  /// Convenience override for [FluxPressableStyle.shadowColor].
  final WidgetStateProperty<Color?>? shadowColor;

  /// Convenience override for [FluxPressableStyle.border].
  final WidgetStateProperty<BoxBorder?>? border;

  /// Convenience override for [FluxPressableStyle.borderRadius].
  final WidgetStateProperty<BorderRadiusGeometry?>? borderRadius;

  /// Convenience override for [FluxPressableStyle.elevation].
  final WidgetStateProperty<double?>? elevation;

  /// Convenience override for [FluxPressableStyle.padding].
  final WidgetStateProperty<EdgeInsetsGeometry?>? padding;

  /// Convenience override for [FluxPressableStyle.mouseCursor].
  final WidgetStateProperty<MouseCursor?>? mouseCursor;

  /// Convenience override for [FluxPressableStyle.scale].
  final WidgetStateProperty<double?>? scale;

  /// Convenience override for [FluxPressableStyle.opacity].
  final WidgetStateProperty<double?>? opacity;

  /// Clip behavior for the decorated container.
  final Clip clipBehavior;

  /// Hit test behavior forwarded to [GestureDetector].
  final HitTestBehavior hitTestBehavior;

  /// Transition duration for animated style changes. Defaults to the theme's
  /// fast motion token (`150ms`).
  final Duration? animationDuration;

  /// Transition curve for animated style changes.
  final Curve animationCurve;

  /// Whether pressing Enter or Space triggers [onTap] while focused.
  final bool enableKeyboardActivation;

  /// Accessibility label exposed via [Semantics].
  final String? semanticLabel;

  /// Accessibility hint exposed via [Semantics].
  final String? semanticHint;

  /// Whether to announce this widget with the button semantics role.
  final bool semanticButton;

  /// Optional checked state exposed via [Semantics].
  final bool? semanticChecked;

  /// Whether to omit the built-in [Semantics] wrapper.
  final bool excludeFromSemantics;

  bool get _hasInteractiveCallback =>
      onTap != null ||
      onDoubleTap != null ||
      onLongPress != null ||
      onSecondaryTap != null;

  bool get _isInteractive => enabled && _hasInteractiveCallback;

  @override
  State<FluxPressable> createState() => _FluxPressableState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      FlagProperty('enabled', value: enabled, ifFalse: 'disabled'),
    );
    properties.add(
      FlagProperty('selected', value: selected, ifTrue: 'selected'),
    );
    properties.add(
      FlagProperty('autofocus', value: autofocus, ifTrue: 'autofocus'),
    );
    properties.add(
      DiagnosticsProperty<FluxPressableStyle?>('style', style,
          defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<FocusNode?>('focusNode', focusNode,
          defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<WidgetStatesController?>(
        'statesController',
        statesController,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<Duration?>(
        'animationDuration',
        animationDuration,
        defaultValue: null,
      ),
    );
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}

class _FluxPressableState extends State<FluxPressable> {
  WidgetStatesController? _internalStatesController;
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;

  WidgetStatesController get _statesController =>
      widget.statesController ?? _internalStatesController!;

  @override
  void initState() {
    super.initState();
    if (widget.statesController == null) {
      _internalStatesController = WidgetStatesController();
    }
    _syncStaticStates(notify: false);
    _statesController.addListener(_handleStatesControllerChanged);
  }

  @override
  void didUpdateWidget(covariant FluxPressable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.statesController != oldWidget.statesController) {
      oldWidget.statesController
          ?.removeListener(_handleStatesControllerChanged);
      _internalStatesController?.removeListener(_handleStatesControllerChanged);
      if (widget.statesController == null) {
        _internalStatesController ??= WidgetStatesController();
      } else {
        _internalStatesController?.dispose();
        _internalStatesController = null;
      }
      _statesController.addListener(_handleStatesControllerChanged);
    }

    if (!widget._isInteractive && _isPressed) {
      _isPressed = false;
      widget.onPressOut?.call();
    }
    if (!widget._isInteractive && _isHovered) {
      _isHovered = false;
    }

    _syncStaticStates(notify: false);
  }

  @override
  void dispose() {
    _statesController.removeListener(_handleStatesControllerChanged);
    _internalStatesController?.dispose();
    super.dispose();
  }

  void _handleStatesControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _syncStaticStates({bool notify = true}) {
    final controller = _statesController;
    final previous = Set<WidgetState>.of(controller.value);
    controller.update(WidgetState.disabled, !widget._isInteractive);
    controller.update(WidgetState.selected, widget.selected);
    controller.update(WidgetState.pressed, _isPressed && widget._isInteractive);
    controller.update(WidgetState.hovered, _isHovered && widget._isInteractive);
    controller.update(WidgetState.focused, _isFocused && widget._isInteractive);

    if (notify && !setEquals(previous, controller.value)) {
      widget.onStatesChanged
          ?.call(Set<WidgetState>.unmodifiable(controller.value));
    }
  }

  void _setHover(bool value) {
    if (_isHovered == value) {
      return;
    }
    _isHovered = value;
    _syncStaticStates();
    widget.onHover?.call(value);
  }

  void _setPressed(bool value) {
    if (_isPressed == value) {
      return;
    }
    _isPressed = value;
    _syncStaticStates();
    if (value) {
      widget.onPressIn?.call();
    } else {
      widget.onPressOut?.call();
    }
  }

  void _setFocused(bool value) {
    if (_isFocused == value) {
      return;
    }
    _isFocused = value;
    _syncStaticStates();
    widget.onFocusChange?.call(value);
  }

  void _handleActivate() {
    if (!widget._isInteractive) {
      return;
    }
    widget.onTap?.call();
  }

  FluxPressableStyle _effectiveStyle() {
    final base = widget.style ?? const FluxPressableStyle();
    return base.copyWith(
      backgroundColor: widget.backgroundColor,
      foregroundColor: widget.foregroundColor,
      overlayColor: widget.overlayColor,
      shadowColor: widget.shadowColor,
      border: widget.border,
      borderRadius: widget.borderRadius,
      elevation: widget.elevation,
      padding: widget.padding,
      mouseCursor: widget.mouseCursor,
      scale: widget.scale,
      opacity: widget.opacity,
    );
  }

  MouseCursor _resolveCursor(
    FluxPressableStyle style,
    Set<WidgetState> states,
  ) {
    final resolved = style.mouseCursor?.resolve(states);
    if (resolved != null) {
      return resolved;
    }
    return widget._isInteractive
        ? SystemMouseCursors.click
        : SystemMouseCursors.basic;
  }

  Color? _compositeBackground(Color? background, Color? overlay) {
    if (overlay == null) {
      return background;
    }
    if (background == null) {
      return overlay;
    }
    return Color.alphaBlend(overlay, background);
  }

  List<BoxShadow>? _resolveShadows(double? elevation, Color shadowColor) {
    if (elevation == null || elevation <= 0) {
      return null;
    }
    return <BoxShadow>[
      BoxShadow(
        color: shadowColor,
        blurRadius: elevation * 2.5,
        offset: Offset(0, elevation * 0.75),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final states = Set<WidgetState>.unmodifiable(_statesController.value);
    final style = _effectiveStyle();
    final duration = widget.animationDuration ?? context.appMotion.fast;
    final curve = widget.animationCurve;

    final backgroundColor = style.backgroundColor?.resolve(states);
    final foregroundColor = style.foregroundColor?.resolve(states);
    final overlayColor = style.overlayColor?.resolve(states);
    final shadowColor =
        style.shadowColor?.resolve(states) ?? context.appColors.shadow;
    final border = style.border?.resolve(states);
    final borderRadius = style.borderRadius?.resolve(states);
    final elevation = style.elevation?.resolve(states);
    final padding = style.padding?.resolve(states);
    final scale = style.scale?.resolve(states);
    final opacity = style.opacity?.resolve(states);
    final cursor = _resolveCursor(style, states);

    Widget content = widget.builder != null
        ? widget.builder!(context, states, widget.child)
        : widget.child!;

    if (foregroundColor != null) {
      content = DefaultTextStyle.merge(
        style: TextStyle(color: foregroundColor),
        child: IconTheme.merge(
          data: IconThemeData(color: foregroundColor),
          child: content,
        ),
      );
    }

    final compositeBg = _compositeBackground(backgroundColor, overlayColor);
    final shadows = _resolveShadows(elevation, shadowColor);
    final hasDecoration = compositeBg != null ||
        border != null ||
        borderRadius != null ||
        shadows != null;

    if (hasDecoration || padding != null) {
      content = AnimatedContainer(
        duration: duration,
        curve: curve,
        padding: padding,
        clipBehavior: borderRadius != null ? widget.clipBehavior : Clip.none,
        decoration: hasDecoration
            ? BoxDecoration(
                color: compositeBg,
                border: border,
                borderRadius: borderRadius,
                boxShadow: shadows,
              )
            : null,
        child: content,
      );
    }

    if (scale != null) {
      content = AnimatedScale(
        scale: scale,
        duration: duration,
        curve: curve,
        child: content,
      );
    }

    if (opacity != null) {
      content = AnimatedOpacity(
        opacity: opacity.clamp(0.0, 1.0),
        duration: duration,
        curve: curve,
        child: content,
      );
    }

    final interactive = widget._isInteractive;

    content = GestureDetector(
      behavior: widget.hitTestBehavior,
      onTapDown: interactive ? (_) => _setPressed(true) : null,
      onTapUp: interactive ? (_) => _setPressed(false) : null,
      onTapCancel: interactive ? () => _setPressed(false) : null,
      onTap: interactive ? widget.onTap : null,
      onDoubleTap: interactive ? widget.onDoubleTap : null,
      onLongPress: interactive ? widget.onLongPress : null,
      onSecondaryTap: interactive ? widget.onSecondaryTap : null,
      child: content,
    );

    content = MouseRegion(
      cursor: cursor,
      onEnter: interactive ? (_) => _setHover(true) : null,
      onExit: (_) => _setHover(false),
      child: content,
    );

    if (widget.enableKeyboardActivation && widget.onTap != null) {
      content = Actions(
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              _handleActivate();
              return null;
            },
          ),
          ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
            onInvoke: (_) {
              _handleActivate();
              return null;
            },
          ),
        },
        child: Shortcuts(
          shortcuts: const <ShortcutActivator, Intent>{
            SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
            SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
          },
          child: content,
        ),
      );
    }

    content = Focus(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      canRequestFocus: interactive && widget.canRequestFocus,
      skipTraversal: !interactive || widget.skipTraversal,
      onFocusChange: _setFocused,
      child: content,
    );

    if (!widget.excludeFromSemantics) {
      content = Semantics(
        container: true,
        button: widget.semanticButton,
        enabled: interactive,
        selected: widget.selected,
        checked: widget.semanticChecked,
        focused: _isFocused,
        focusable: interactive && widget.canRequestFocus,
        label: widget.semanticLabel,
        hint: widget.semanticHint,
        onTap: interactive ? widget.onTap : null,
        onLongPress: interactive ? widget.onLongPress : null,
        child: content,
      );
    }

    return content;
  }
}
