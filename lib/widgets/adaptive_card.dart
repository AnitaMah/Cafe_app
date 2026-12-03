import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/design_variant.dart';
import '../theme/variant_controller.dart';

/// A card whose chrome changes with the active [DesignVariant]:
/// a flat bordered box on [DesignVariant.classic], a blurred frosted-glass
/// panel on [DesignVariant.liquidGlass], a glowing layered panel on
/// [DesignVariant.spatial], and bare content with a hairline rule on
/// [DesignVariant.zeroUi] (minimal chrome is the point of that trend).
class AdaptiveCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const AdaptiveCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    final variant = AppVariantScope.of(context).value;
    final palette = AppPalette.forVariant(variant);

    switch (variant) {
      case DesignVariant.liquidGlass:
        return ClipRRect(
          borderRadius: BorderRadius.circular(palette.radius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: padding,
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: BorderRadius.circular(palette.radius),
                border: Border.all(color: palette.border),
              ),
              child: child,
            ),
          ),
        );

      case DesignVariant.spatial:
        return Container(
          margin: const EdgeInsets.only(top: 4),
          padding: padding,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [palette.surface, palette.backgroundAlt],
            ),
            borderRadius: BorderRadius.circular(palette.radius),
            border: Border.all(color: palette.border.withValues(alpha: 0.4)),
            boxShadow: [
              BoxShadow(
                color: palette.border.withValues(alpha: 0.25),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        );

      case DesignVariant.zeroUi:
        return Container(
          padding: padding.add(const EdgeInsets.symmetric(horizontal: 0)),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: palette.border),
            ),
          ),
          child: child,
        );

      case DesignVariant.classic:
        return Container(
          padding: padding,
          decoration: BoxDecoration(
            color: palette.surface,
            border: Border.all(color: palette.border.withValues(alpha: 0.3)),
            borderRadius: BorderRadius.circular(palette.radius),
          ),
          child: child,
        );
    }
  }
}
