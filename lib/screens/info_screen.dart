import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/brand.dart';
import '../theme/design_variant.dart';
import '../theme/variant_controller.dart';

/// The Info tab: the café's story, hiring status, and a picker for the
/// app's [DesignVariant] (see `README.md` for what each one is).
class InfoScreen extends StatelessWidget {
  final BrandConfig brand;

  const InfoScreen({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.forVariant(AppVariantScope.of(context).value);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionLabel('OUR STORY', color: palette.accent),
          const SizedBox(height: 12),
          _Body(brand.about, color: palette.text),
          const SizedBox(height: 32),
          Divider(color: palette.textMuted.withValues(alpha: 0.3)),
          const SizedBox(height: 24),
          _SectionLabel('HIRING', color: palette.accent),
          const SizedBox(height: 12),
          _Body(brand.hiring, color: palette.text),
          const SizedBox(height: 32),
          Divider(color: palette.textMuted.withValues(alpha: 0.3)),
          const SizedBox(height: 24),
          _SectionLabel('DESIGN', color: palette.accent),
          const SizedBox(height: 4),
          Text(
            'Pick a visual language for the whole app.',
            style: TextStyle(color: palette.textMuted, fontSize: 13),
          ),
          const SizedBox(height: 16),
          const _VariantPicker(),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  final Color color;

  const _SectionLabel(this.text, {required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        letterSpacing: 2,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final String text;
  final Color color;

  const _Body(this.text, {required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(color: color.withValues(alpha: 0.85), height: 1.5, fontSize: 15),
    );
  }
}

/// A chip per [DesignVariant], highlighting the active one and switching
/// the app's theme on tap via the ambient [VariantController].
class _VariantPicker extends StatelessWidget {
  const _VariantPicker();

  @override
  Widget build(BuildContext context) {
    final controller = AppVariantScope.of(context);
    final active = controller.value;
    final palette = AppPalette.forVariant(active);

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: DesignVariant.values.map((variant) {
        final selected = variant == active;
        return ChoiceChip(
          label: Text(variant.label),
          selected: selected,
          onSelected: (_) => controller.value = variant,
          tooltip: variant.description,
          selectedColor: palette.accent,
          backgroundColor: palette.surface,
          labelStyle: TextStyle(
            color: selected ? Colors.white : palette.text,
            fontWeight: FontWeight.w500,
          ),
          side: BorderSide(color: palette.border),
        );
      }).toList(),
    );
  }
}
