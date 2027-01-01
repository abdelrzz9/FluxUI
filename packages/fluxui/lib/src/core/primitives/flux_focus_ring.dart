import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../extensions/flux_theme_context_extensions.dart';

/// Paints an animated focus ring around [child] without shifting layout.
///
/// Uses a [CompositedTransformTarget] + [CompositedTransformFollower] inside an
/// [OverlayPortal] when an [Overlay] ancestor is present, and gracefully falls
/// back to a non-layout-shifting foreground [CustomPaint] otherwise.
///
/// Can be used standalone (listening to an explicit [focusNode] or the nearest
/// ancestor [Focus]) or composed around/inside [FluxPressable].
class FluxFocusRing extends StatefulWidget {
  const FluxFocusRing({
    super.key,
    required this.child,
    this.focusNode,
    this.focused,
    this.enabled = true,
    this.states,
    this.color,
    this.width,
    this.gap,
    this.borderRadius,
    this.animationDuration,
    this.animationCurve,
    this.useOverlay = true,
  });

  /// The child widget wrapped by this focus ring.
  final Widget child;

  /// Optional [FocusNode] to observe. When omitted and [focused] is null,
  /// [FluxFocusRing] observes the nearest ancestor [Focus.maybeOf(context)].
  final FocusNode? focusNode;

  /// Optional explicit focus override (e.g., driven by [FluxPressable]).
  final bool? focused;

  /// Whether the ring can be shown. Matches [WidgetState.disabled].
  final bool enabled;

  /// Optional [WidgetState] set from a parent such as [FluxPressable].
  final Set<WidgetState>? states;

  /// Ring stroke color. Defaults to `context.fluxColors.ring`.
  final Color? color;

  /// Ring stroke width. Defaults to `context.fluxShape.focusRingWidth`.
  final double? width;

  /// Space between the child's bounds and the inner edge of the ring.
  /// Defaults to `context.fluxShape.focusRingGap`.
  final double? gap;

  /// Corner radius of the child; the ring expands this radius by `gap + width / 2`.
  final BorderRadiusGeometry? borderRadius;

  /// Animation duration for ring appearance/disappearance.
  /// Defaults to `context.fluxAnimation.fast`.
  final Duration? animationDuration;

  /// Animation curve. Defaults to `context.fluxAnimation.standardCurve`.
  final Curve? animationCurve;

  /// Whether to render the ring via [OverlayPortal] +
  /// [CompositedTransformFollower] when an [Overlay] is available.
  final bool useOverlay;

  @override
  State<FluxFocusRing> createState() => _FluxFocusRingState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<FocusNode?>('focusNode', focusNode,
          defaultValue: null),
    );
    properties.add(
      FlagProperty('focused', value: focused, ifTrue: 'focused'),
    );
    properties.add(
      FlagProperty('enabled', value: enabled, ifFalse: 'disabled'),
    );
    properties.add(ColorProperty('color', color, defaultValue: null));
    properties.add(DoubleProperty('width', width, defaultValue: null));
    properties.add(DoubleProperty('gap', gap, defaultValue: null));
    properties.add(
      DiagnosticsProperty<BorderRadiusGeometry?>(
        'borderRadius',
        borderRadius,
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
  }
}

class _FluxFocusRingState extends State<FluxFocusRing>
    with SingleTickerProviderStateMixin {
  final LayerLink _layerLink = LayerLink();
  final OverlayPortalController _overlayController = OverlayPortalController();
  final GlobalKey _targetKey = GlobalKey();

  late final AnimationController _controller;
  FocusNode? _observedNode;
  bool _nodeFocused = false;
  Size _targetSize = Size.zero;

  bool get _isDisabled =>
      !widget.enabled ||
      (widget.states?.contains(WidgetState.disabled) ?? false);

  bool get _isVisible {
    if (_isDisabled) {
      return false;
    }
    if (widget.focused != null) {
      return widget.focused!;
    }
    if (widget.states != null && widget.states!.contains(WidgetState.focused)) {
      return true;
    }
    return _nodeFocused;
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    )..addStatusListener(_handleAnimationStatus);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.duration =
        widget.animationDuration ?? context.fluxAnimation.fast;
    _attachNode(widget.focusNode ?? Focus.maybeOf(context));
    _syncVisibility(immediate: false);
  }

  @override
  void didUpdateWidget(covariant FluxFocusRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animationDuration != oldWidget.animationDuration) {
      _controller.duration =
          widget.animationDuration ?? context.fluxAnimation.fast;
    }
    if (widget.focusNode != oldWidget.focusNode) {
      _attachNode(widget.focusNode ?? Focus.maybeOf(context));
    }
    _syncVisibility(immediate: false);
  }

  @override
  void dispose() {
    _observedNode?.removeListener(_handleFocusChanged);
    _controller
      ..removeStatusListener(_handleAnimationStatus)
      ..dispose();
    super.dispose();
  }

  void _attachNode(FocusNode? node) {
    if (_observedNode == node) {
      return;
    }
    _observedNode?.removeListener(_handleFocusChanged);
    _observedNode = node;
    _nodeFocused = node?.hasFocus ?? false;
    _observedNode?.addListener(_handleFocusChanged);
  }

  void _handleFocusChanged() {
    final next = _observedNode?.hasFocus ?? false;
    if (_nodeFocused != next) {
      _nodeFocused = next;
      _syncVisibility(immediate: false);
      if (mounted) {
        setState(() {});
      }
    }
  }

  void _safeHideOverlay() {
    if (!_overlayController.isShowing) {
      return;
    }
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_isVisible && _overlayController.isShowing) {
          _overlayController.hide();
        }
      });
    } else {
      _overlayController.hide();
    }
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.dismissed) {
      _safeHideOverlay();
    }
  }

  void _captureTargetSize() {
    final renderBox =
        _targetKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null && renderBox.hasSize) {
      _targetSize = Size(renderBox.size.width, renderBox.size.height);
    }
  }

  void _syncVisibility({required bool immediate}) {
    final visible = _isVisible;
    if (visible) {
      _captureTargetSize();
      if (widget.useOverlay &&
          Overlay.maybeOf(context) != null &&
          !_overlayController.isShowing) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _isVisible && !_overlayController.isShowing) {
            _captureTargetSize();
            _overlayController.show();
          }
        });
      }
      if (immediate) {
        _controller.value = 1.0;
      } else {
        _controller.forward();
      }
    } else {
      if (immediate) {
        _controller.value = 0.0;
        _safeHideOverlay();
      } else {
        _controller.reverse();
      }
    }
  }

  Widget _buildRingPaint({
    required Color ringColor,
    required double ringWidth,
    required double ringGap,
    required BorderRadius resolvedRadius,
    required Curve curve,
    Size? fixedSize,
    Widget? child,
  }) {
    final animation = CurvedAnimation(parent: _controller, curve: curve);
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, innerChild) {
        final progress = animation.value;
        return CustomPaint(
          size: fixedSize ?? Size.zero,
          foregroundPainter: progress > 0
              ? _FluxFocusRingPainter(
                  color: ringColor.withValues(alpha: ringColor.a * progress),
                  strokeWidth: ringWidth,
                  gap: ringGap,
                  borderRadius: resolvedRadius,
                )
              : null,
          child: innerChild,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final shape = context.fluxShape;
    final animationTheme = context.fluxAnimation;

    final ringColor = widget.color ?? colors.ring;
    final ringWidth = widget.width ?? shape.focusRingWidth;
    final ringGap = widget.gap ?? shape.focusRingGap;
    final curve = widget.animationCurve ?? animationTheme.standardCurve;
    final direction = Directionality.maybeOf(context) ?? TextDirection.ltr;
    final resolvedRadius =
        (widget.borderRadius ?? shape.radiusMd).resolve(direction);

    final hasOverlay = widget.useOverlay && Overlay.maybeOf(context) != null;

    if (!hasOverlay) {
      return _buildRingPaint(
        ringColor: ringColor,
        ringWidth: ringWidth,
        ringGap: ringGap,
        resolvedRadius: resolvedRadius,
        curve: curve,
        child: widget.child,
      );
    }

    return OverlayPortal(
      controller: _overlayController,
      overlayChildBuilder: (overlayContext) {
        _captureTargetSize();
        if (_targetSize == Size.zero) {
          return const SizedBox.shrink();
        }
        return Positioned(
          width: _targetSize.width,
          height: _targetSize.height,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            child: IgnorePointer(
              child: _buildRingPaint(
                ringColor: ringColor,
                ringWidth: ringWidth,
                ringGap: ringGap,
                resolvedRadius: resolvedRadius,
                curve: curve,
                fixedSize: _targetSize,
              ),
            ),
          ),
        );
      },
      child: CompositedTransformTarget(
        link: _layerLink,
        child: KeyedSubtree(
          key: _targetKey,
          child: widget.child,
        ),
      ),
    );
  }
}

class _FluxFocusRingPainter extends CustomPainter {
  const _FluxFocusRingPainter({
    required this.color,
    required this.strokeWidth,
    required this.gap,
    required this.borderRadius,
  });

  final Color color;
  final double strokeWidth;
  final double gap;
  final BorderRadius borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final inflate = gap + (strokeWidth / 2);
    final rect = Offset.zero & size;
    final inflatedRect = rect.inflate(inflate);

    final rrect = RRect.fromRectAndCorners(
      inflatedRect,
      topLeft: _expandRadius(borderRadius.topLeft, inflate),
      topRight: _expandRadius(borderRadius.topRight, inflate),
      bottomLeft: _expandRadius(borderRadius.bottomLeft, inflate),
      bottomRight: _expandRadius(borderRadius.bottomRight, inflate),
    );

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawRRect(rrect, paint);
  }

  Radius _expandRadius(Radius r, double delta) {
    if (r == Radius.zero) {
      return Radius.circular(delta);
    }
    return Radius.elliptical(r.x + delta, r.y + delta);
  }

  @override
  bool shouldRepaint(covariant _FluxFocusRingPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.gap != gap ||
        oldDelegate.borderRadius != borderRadius;
  }
}
