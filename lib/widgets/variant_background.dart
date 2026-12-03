import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/design_variant.dart';
import '../theme/variant_controller.dart';

/// Paints the backdrop behind [child]. [DesignVariant.classic] and
/// [DesignVariant.zeroUi] are flat by design — the former is already a flat
/// brand color, the latter wants calm negative space. [DesignVariant.liquidGlass]
/// and [DesignVariant.spatial] get a gradient, since translucent glass and
/// depth shadows both need something behind them to read against.
class VariantBackground extends StatelessWidget {
  final Widget child;

  const VariantBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final variant = AppVariantScope.of(context).value;
    final palette = AppPalette.forVariant(variant);

    final needsGradient =
        variant == DesignVariant.liquidGlass || variant == DesignVariant.spatial;

    if (!needsGradient) return ColoredBox(color: palette.background, child: child);

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: variant == DesignVariant.liquidGlass
            ? RadialGradient(
                center: Alignment.topRight,
                radius: 1.4,
                colors: [palette.backgroundAlt, palette.background],
              )
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [palette.background, palette.backgroundAlt],
              ),
      ),
      child: child,
    );
  }
}
