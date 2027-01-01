import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/flux_theme_context_extensions.dart';
import '../../core/primitives/flux_focus_ring.dart';
import '../../core/primitives/flux_pressable.dart';
import 'flux_badge.dart';

/// Size presets for [FluxAvatar].
enum FluxAvatarSize {
  sm,
  md,
  lg,
  xl,
}

/// Token-driven avatar supporting an [image] provider, automatic initials
/// derived from [name], a fallback icon, [FluxAvatarSize] presets, [FluxBadge]
/// overlay, clickable [onTap] via [FluxPressable] + [FluxFocusRing], [Hero]
/// transitions, [FluxAvatarTheme], [Semantics], and [debugFillProperties].
class FluxAvatar extends StatelessWidget {
  const FluxAvatar({
    super.key,
    this.image,
    this.name,
    this.fallbackIcon = Icons.person_rounded,
    this.size = FluxAvatarSize.md,
    this.badge,
    this.badgeAlignment = AlignmentDirectional.bottomEnd,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.onTap,
    this.focusNode,
    this.heroTag,
    this.semanticLabel,
  });

  /// Optional avatar image provider (e.g., [NetworkImage], [AssetImage],
  /// [MemoryImage]).
  final ImageProvider? image;

  /// Full name used to compute up to 2 initials when [image] is null or fails
  /// to load, and as the default semantic label.
  final String? name;

  /// Icon shown when neither [image] nor [name] is available.
  final IconData fallbackIcon;

  final FluxAvatarSize size;

  /// Optional [FluxBadge] overlay (e.g., online status dot or unread count).
  final FluxBadge? badge;

  /// Alignment for [badge] overlay.
  final AlignmentGeometry badgeAlignment;

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final Object? heroTag;
  final String? semanticLabel;

  /// Derives up to two uppercase initials from [name].
  static String? initialsFromName(String? name) {
    if (name == null) {
      return null;
    }
    final parts =
        name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) {
      return null;
    }
    if (parts.length == 1) {
      final first = parts.first;
      return first.substring(0, first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fluxColors;
    final theme = context.fluxAvatarTheme;
    final typography = context.fluxTypography;

    final dimension = switch (size) {
      FluxAvatarSize.sm => theme.sizeSm,
      FluxAvatarSize.md => theme.sizeMd,
      FluxAvatarSize.lg => theme.sizeLg,
      FluxAvatarSize.xl => theme.sizeXl,
    };

    final textStyle = switch (size) {
      FluxAvatarSize.sm => typography.labelSm,
      FluxAvatarSize.md => typography.labelMd,
      FluxAvatarSize.lg => typography.labelLg,
      FluxAvatarSize.xl => typography.headerXs,
    };

    final bg = backgroundColor ?? theme.backgroundColor ?? colors.secondary;
    final fg =
        foregroundColor ?? theme.foregroundColor ?? colors.secondaryForeground;
    final effectiveBorder = borderColor ?? theme.borderColor;
    final initials = initialsFromName(name);
    final circleRadius = BorderRadius.circular(dimension);

    Widget fallback = ColoredBox(
      color: bg,
      child: Center(
        child: ExcludeSemantics(
          child: initials != null
              ? Text(
                  initials,
                  style: textStyle.copyWith(color: fg, height: 1),
                )
              : Icon(
                  fallbackIcon,
                  size: dimension * 0.52,
                  color: fg,
                ),
        ),
      ),
    );

    Widget core = ClipOval(
      child: SizedBox.square(
        dimension: dimension,
        child: image != null
            ? Image(
                image: image!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => fallback,
              )
            : fallback,
      ),
    );

    if (effectiveBorder != null) {
      core = Container(
        padding: EdgeInsets.all(theme.borderWidth),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: effectiveBorder,
            width: theme.borderWidth,
          ),
        ),
        child: core,
      );
    }

    if (badge != null) {
      core = Stack(
        clipBehavior: Clip.none,
        alignment: badgeAlignment,
        children: <Widget>[
          core,
          badge!,
        ],
      );
    }

    if (onTap != null) {
      core = FluxPressable(
        onTap: onTap,
        focusNode: focusNode,
        excludeFromSemantics: true,
        builder: (context, states, inner) {
          return FluxFocusRing(
            states: states,
            borderRadius: circleRadius,
            child: inner!,
          );
        },
        child: core,
      );
    }

    core = Semantics(
      container: true,
      image: true,
      button: onTap != null,
      label: semanticLabel ?? name ?? 'Avatar',
      onTap: onTap,
      child: core,
    );

    if (heroTag != null) {
      core = Hero(tag: heroTag!, child: core);
    }

    return core;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<FluxAvatarSize>('size', size));
    properties.add(StringProperty('name', name, defaultValue: null));
    properties.add(
      FlagProperty('hasImage', value: image != null, ifTrue: 'image'),
    );
    properties.add(
      FlagProperty('hasBadge', value: badge != null, ifTrue: 'badge'),
    );
    properties.add(
      DiagnosticsProperty<Object?>('heroTag', heroTag, defaultValue: null),
    );
    properties.add(
      StringProperty('semanticLabel', semanticLabel, defaultValue: null),
    );
  }
}
