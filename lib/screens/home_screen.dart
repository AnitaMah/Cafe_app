import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/brand.dart';
import '../theme/design_variant.dart';
import '../theme/variant_controller.dart';
import '../widgets/voice_prompt.dart';

/// The Home tab: the café's pitch, plus shortcut buttons to the Location
/// and Menu tabs.
class HomeScreen extends StatelessWidget {
  final BrandConfig brand;

  /// Called with a bottom-nav tab index (`3` for Location, `1` for Menu)
  /// when a shortcut button is tapped, so `RootNav` can switch tabs.
  final void Function(int tabIndex) onNavigate;

  const HomeScreen({super.key, required this.brand, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final variant = AppVariantScope.of(context).value;
    final palette = AppPalette.forVariant(variant);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            brand.tagline,
            style: TextStyle(
              color: palette.accent,
              letterSpacing: 2,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Text(brand.pitch, style: textTheme.displayLarge),
          const SizedBox(height: 20),
          Text(
            brand.about,
            style: TextStyle(
              color: palette.text.withValues(alpha: 0.85),
              height: 1.5,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 28),
          if (variant == DesignVariant.zeroUi)
            const Center(child: VoicePrompt())
          else
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: () => onNavigate(3), // Location tab
                  child: const Text('Find us'),
                ),
                OutlinedButton(
                  onPressed: () => onNavigate(1), // Menu tab
                  child: const Text('View menu'),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
