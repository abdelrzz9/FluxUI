import 'package:flutter/widgets.dart';

/// Semantic, const-constructible wrapper over Flutter's [IconData].
///
/// Wraps a compile-time constant [IconData] so Flutter's icon font tree-shaker
/// continues to work cleanly while attaching semantic metadata such as
/// [defaultSemanticLabel].
@immutable
final class FluxIconData {
  const FluxIconData(
    this.iconData, {
    this.defaultSemanticLabel,
  });

  /// Underlying Flutter [IconData] glyph.
  final IconData iconData;

  /// Optional default accessibility label used by [FluxIcon] when no explicit
  /// `semanticLabel` is provided.
  final String? defaultSemanticLabel;

  int get codePoint => iconData.codePoint;
  String? get fontFamily => iconData.fontFamily;
  String? get fontPackage => iconData.fontPackage;
  bool get matchTextDirection => iconData.matchTextDirection;

  FluxIconData copyWith({
    IconData? iconData,
    String? defaultSemanticLabel,
  }) {
    return FluxIconData(
      iconData ?? this.iconData,
      defaultSemanticLabel: defaultSemanticLabel ?? this.defaultSemanticLabel,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is FluxIconData &&
        other.iconData == iconData &&
        other.defaultSemanticLabel == defaultSemanticLabel;
  }

  @override
  int get hashCode => Object.hash(iconData, defaultSemanticLabel);
}
