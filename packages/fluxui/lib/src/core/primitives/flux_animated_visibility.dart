import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../extensions/flux_theme_context_extensions.dart';

/// Transition kinds supported by [FluxAnimatedVisibility].
enum FluxVisibilityAnimationType {
  fade,
  scale,
  slideUp,
  slideDown,
  slideLeft,
  slideRight,
  size,
}

/// Configuration describing an enter or exit transition for
/// [FluxAnimatedVisibility].
@immutable
final class FluxVisibilityTransition with Diagnosticable {
  const FluxVisibilityTransition({
    this.types = const <FluxVisibilityAnimationType>{
      FluxVisibilityAnimationType.fade,
    },
    this.duration,
    this.curve,
    this.scaleBegin = 0.95,
    this.slideDistance = 0.08,
    this.sizeAxis = Axis.vertical,
    this.alignment = Alignment.center,
  }) : _extraDirection = null;

  /// Fade-only preset.
  const FluxVisibilityTransition.fade({
    this.duration,
    this.curve,
  })  : types = const <FluxVisibilityAnimationType>{
          FluxVisibilityAnimationType.fade,
        },
        _extraDirection = null,
        scaleBegin = 1.0,
        slideDistance = 0.0,
        sizeAxis = Axis.vertical,
        alignment = Alignment.center;

  /// Fade + subtle scale preset ideal for popovers, menus, and dialogs.
  const FluxVisibilityTransition.fadeScale({
    this.duration,
    this.curve,
    this.scaleBegin = 0.95,
    this.alignment = Alignment.center,
  })  : types = const <FluxVisibilityAnimationType>{
          FluxVisibilityAnimationType.fade,
          FluxVisibilityAnimationType.scale,
        },
        _extraDirection = null,
        slideDistance = 0.0,
        sizeAxis = Axis.vertical;

  /// Fade + slide preset.
  const FluxVisibilityTransition.fadeSlide({
    required FluxVisibilityAnimationType direction,
    this.duration,
    this.curve,
    this.slideDistance = 0.08,
  })  : types = const <FluxVisibilityAnimationType>{
          FluxVisibilityAnimationType.fade,
        },
        _extraDirection = direction,
        scaleBegin = 1.0,
        sizeAxis = Axis.vertical,
        alignment = Alignment.center;

  /// Expand/collapse size preset.
  const FluxVisibilityTransition.size({
    this.duration,
    this.curve,
    this.sizeAxis = Axis.vertical,
  })  : types = const <FluxVisibilityAnimationType>{
          FluxVisibilityAnimationType.fade,
          FluxVisibilityAnimationType.size,
        },
        _extraDirection = null,
        scaleBegin = 1.0,
        slideDistance = 0.0,
        alignment = Alignment.center;

  final Set<FluxVisibilityAnimationType> types;
  final FluxVisibilityAnimationType? _extraDirection;
  final Duration? duration;
  final Curve? curve;
  final double scaleBegin;
  final double slideDistance;
  final Axis sizeAxis;
  final Alignment alignment;

  Set<FluxVisibilityAnimationType> get resolvedTypes => _extraDirection == null
      ? types
      : <FluxVisibilityAnimationType>{...types, _extraDirection};

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxVisibilityTransition &&
        setEquals(other.resolvedTypes, resolvedTypes) &&
        other.duration == duration &&
        other.curve == curve &&
        other.scaleBegin == scaleBegin &&
        other.slideDistance == slideDistance &&
        other.sizeAxis == sizeAxis &&
        other.alignment == alignment;
  }

  @override
  int get hashCode => Object.hash(
        Object.hashAllUnordered(resolvedTypes),
        duration,
        curve,
        scaleBegin,
        slideDistance,
        sizeAxis,
        alignment,
      );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      IterableProperty<FluxVisibilityAnimationType>('types', resolvedTypes),
    );
    properties.add(
      DiagnosticsProperty<Duration?>('duration', duration, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<Curve?>('curve', curve, defaultValue: null),
    );
    properties.add(DoubleProperty('scaleBegin', scaleBegin));
    properties.add(DoubleProperty('slideDistance', slideDistance));
  }
}

/// Configurable enter/exit visibility animation wrapper supporting fade, scale,
/// directional slide, and size transitions driven by [FluxAnimationTheme].
class FluxAnimatedVisibility extends StatefulWidget {
  const FluxAnimatedVisibility({
    super.key,
    required this.visible,
    required this.child,
    this.enter = const FluxVisibilityTransition.fade(),
    this.exit = const FluxVisibilityTransition.fade(),
    this.duration,
    this.reverseDuration,
    this.onEntered,
    this.onExited,
    this.keepAlive = false,
    this.animateFirst = true,
  });

  /// Whether [child] is currently visible.
  final bool visible;

  /// The widget to animate in and out.
  final Widget child;

  /// Enter transition configuration.
  final FluxVisibilityTransition enter;

  /// Exit transition configuration.
  final FluxVisibilityTransition exit;

  /// Optional enter duration override. Falls back to `enter.duration` and then
  /// `context.fluxAnimation.fast`.
  final Duration? duration;

  /// Optional exit duration override. Falls back to `exit.duration` and then
  /// `context.fluxAnimation.fast`.
  final Duration? reverseDuration;

  /// Invoked when the enter animation finishes.
  final VoidCallback? onEntered;

  /// Invoked when the exit animation finishes.
  final VoidCallback? onExited;

  /// When `true`, keeps [child] mounted offstage even after exiting so its
  /// internal [State] is preserved.
  final bool keepAlive;

  /// Whether to run the enter animation on first mount when [visible] starts
  /// `true`. Defaults to `true`.
  final bool animateFirst;

  @override
  State<FluxAnimatedVisibility> createState() => _FluxAnimatedVisibilityState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(FlagProperty('visible', value: visible, ifFalse: 'hidden'));
    properties.add(
      DiagnosticsProperty<FluxVisibilityTransition>('enter', enter),
    );
    properties.add(
      DiagnosticsProperty<FluxVisibilityTransition>('exit', exit),
    );
    properties.add(
      FlagProperty('keepAlive', value: keepAlive, ifTrue: 'keepAlive'),
    );
    properties.add(
      FlagProperty('animateFirst', value: animateFirst, ifFalse: 'skipFirst'),
    );
  }
}

class _FluxAnimatedVisibilityState extends State<FluxAnimatedVisibility>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isEntering = true;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _isEntering = widget.visible;
    _controller = AnimationController(
      vsync: this,
      value: (widget.visible && !widget.animateFirst) ? 1.0 : 0.0,
      duration: widget.duration ??
          widget.enter.duration ??
          const Duration(milliseconds: 150),
      reverseDuration: widget.reverseDuration ??
          widget.exit.duration ??
          const Duration(milliseconds: 150),
    )..addStatusListener(_handleStatus);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final anim = context.fluxAnimation;
    _controller.duration =
        widget.duration ?? widget.enter.duration ?? anim.fast;
    _controller.reverseDuration =
        widget.reverseDuration ?? widget.exit.duration ?? anim.fast;

    if (!_initialized) {
      _initialized = true;
      if (widget.visible && widget.animateFirst) {
        _controller.forward();
      }
    }
  }

  @override
  void didUpdateWidget(covariant FluxAnimatedVisibility oldWidget) {
    super.didUpdateWidget(oldWidget);
    final anim = context.fluxAnimation;
    _controller.duration =
        widget.duration ?? widget.enter.duration ?? anim.fast;
    _controller.reverseDuration =
        widget.reverseDuration ?? widget.exit.duration ?? anim.fast;

    if (widget.visible != oldWidget.visible) {
      _isEntering = widget.visible;
      if (widget.visible) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller
      ..removeStatusListener(_handleStatus)
      ..dispose();
    super.dispose();
  }

  void _handleStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onEntered?.call();
    } else if (status == AnimationStatus.dismissed) {
      widget.onExited?.call();
      if (mounted) {
        setState(() {});
      }
    }
  }

  Offset _slideOffsetFor(FluxVisibilityTransition config) {
    final types = config.resolvedTypes;
    final d = config.slideDistance;
    if (types.contains(FluxVisibilityAnimationType.slideUp)) {
      return Offset(0, d);
    }
    if (types.contains(FluxVisibilityAnimationType.slideDown)) {
      return Offset(0, -d);
    }
    if (types.contains(FluxVisibilityAnimationType.slideLeft)) {
      return Offset(d, 0);
    }
    if (types.contains(FluxVisibilityAnimationType.slideRight)) {
      return Offset(-d, 0);
    }
    return Offset.zero;
  }

  @override
  Widget build(BuildContext context) {
    final animTheme = context.fluxAnimation;
    final config = _isEntering ? widget.enter : widget.exit;
    final types = config.resolvedTypes;
    final curve = config.curve ??
        (_isEntering ? animTheme.enterCurve : animTheme.exitCurve);

    final isDismissed = !widget.visible && _controller.isDismissed;
    if (isDismissed && !widget.keepAlive) {
      return const SizedBox.shrink();
    }

    final curved = CurvedAnimation(parent: _controller, curve: curve);
    Widget result = widget.child;

    final slideBegin = _slideOffsetFor(config);
    if (slideBegin != Offset.zero) {
      result = SlideTransition(
        position:
            Tween<Offset>(begin: slideBegin, end: Offset.zero).animate(curved),
        child: result,
      );
    }

    if (types.contains(FluxVisibilityAnimationType.scale)) {
      result = ScaleTransition(
        scale:
            Tween<double>(begin: config.scaleBegin, end: 1.0).animate(curved),
        alignment: config.alignment,
        child: result,
      );
    }

    if (types.contains(FluxVisibilityAnimationType.size)) {
      result = SizeTransition(
        sizeFactor: curved,
        axis: config.sizeAxis,
        child: result,
      );
    }

    if (types.contains(FluxVisibilityAnimationType.fade)) {
      result = FadeTransition(
        opacity: curved,
        child: result,
      );
    }

    if (widget.keepAlive) {
      return Offstage(offstage: isDismissed, child: result);
    }

    return result;
  }
}
