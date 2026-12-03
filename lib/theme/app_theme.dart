import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'design_variant.dart';

/// Design tokens for one [DesignVariant]: every color a screen needs, plus
/// the shape language (corner radius, border width) that makes each variant
/// read as a distinct visual system rather than a recolor.
class AppPalette {
  /// Page background.
  final Color background;

  /// A second background stop used for gradients on [DesignVariant.liquidGlass]
  /// and [DesignVariant.spatial]; equal to [background] on flat variants.
  final Color backgroundAlt;

  /// Card/section surface fill.
  final Color surface;

  /// Primary text color.
  final Color text;

  /// Secondary text, dividers, unselected nav items.
  final Color textMuted;

  /// Brand/interactive accent.
  final Color accent;

  /// Card and divider border color.
  final Color border;

  /// Corner radius for cards, buttons, and the bottom nav.
  final double radius;

  const AppPalette({
    required this.background,
    required this.backgroundAlt,
    required this.surface,
    required this.text,
    required this.textMuted,
    required this.accent,
    required this.border,
    required this.radius,
  });

  static const classic = AppPalette(
    background: Color(0xFF0D0B09),
    backgroundAlt: Color(0xFF0D0B09),
    surface: Color(0xFF3D2B1F),
    text: Color(0xFFEFE6D8),
    textMuted: Color(0xFF8A6F52),
    accent: Color(0xFFD97A3F),
    border: Color(0xFF8A6F52),
    radius: 2,
  );

  /// Apple-style frosted glass: a cool dark backdrop so translucent surfaces
  /// have something to refract, off-white text, a glass-blue accent.
  static const liquidGlass = AppPalette(
    background: Color(0xFF15171C),
    backgroundAlt: Color(0xFF2A2F3D),
    surface: Color(0x1AFFFFFF),
    text: Color(0xFFF5F5F7),
    textMuted: Color(0xFFAEB0B6),
    accent: Color(0xFF64D2FF),
    border: Color(0x33FFFFFF),
    radius: 24,
  );

  /// Mixed-reality depth: a near-black space gradient, violet/teal glow
  /// accents standing in for z-axis lighting.
  static const spatial = AppPalette(
    background: Color(0xFF0B0D17),
    backgroundAlt: Color(0xFF242A4A),
    surface: Color(0xFF1B1F33),
    text: Color(0xFFEDEBFF),
    textMuted: Color(0xFF9A9CC0),
    accent: Color(0xFF7C5CFF),
    border: Color(0xFF41E8D1),
    radius: 18,
  );

  /// Ambient and voice-first: almost no chrome, so the palette is a calm,
  /// bright neutral with a single warm accent reserved for the voice
  /// affordance.
  static const zeroUi = AppPalette(
    background: Color(0xFFF4F1EC),
    backgroundAlt: Color(0xFFF4F1EC),
    surface: Color(0xFFFFFFFF),
    text: Color(0xFF1E1C1A),
    textMuted: Color(0xFF6B6560),
    accent: Color(0xFFE2572B),
    border: Color(0xFFDAD3C8),
    radius: 0,
  );

  static AppPalette forVariant(DesignVariant variant) => switch (variant) {
    DesignVariant.classic => classic,
    DesignVariant.liquidGlass => liquidGlass,
    DesignVariant.spatial => spatial,
    DesignVariant.zeroUi => zeroUi,
  };
}

/// Builds a [ThemeData] for a given [DesignVariant] from its [AppPalette].
class AppTheme {
  AppTheme._();

  static ThemeData themeFor(DesignVariant variant) {
    final palette = AppPalette.forVariant(variant);
    final brightness = variant == DesignVariant.zeroUi
        ? Brightness.light
        : Brightness.dark;

    final displayFont = variant == DesignVariant.zeroUi
        ? GoogleFonts.nunito()
        : GoogleFonts.cormorantGaramond();
    final bodyFont = variant == DesignVariant.zeroUi
        ? GoogleFonts.nunito()
        : GoogleFonts.workSans();

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: palette.background,
      colorScheme: brightness == Brightness.dark
          ? ColorScheme.dark(
              surface: palette.background,
              primary: palette.accent,
              secondary: palette.textMuted,
              onSurface: palette.text,
              onPrimary: palette.background,
            )
          : ColorScheme.light(
              surface: palette.background,
              primary: palette.accent,
              secondary: palette.textMuted,
              onSurface: palette.text,
              onPrimary: Colors.white,
            ),
    );

    final isItalicDisplay = variant != DesignVariant.zeroUi;

    return base.copyWith(
      textTheme: base.textTheme
          .apply(
            bodyColor: palette.text,
            displayColor: palette.text,
            fontFamily: bodyFont.fontFamily,
          )
          .copyWith(
            displayLarge: displayFont.copyWith(
              fontSize: variant == DesignVariant.zeroUi ? 48 : 40,
              fontWeight: FontWeight.w500,
              fontStyle: isItalicDisplay ? FontStyle.italic : FontStyle.normal,
              color: palette.text,
            ),
            headlineMedium: displayFont.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w500,
              color: palette.text,
            ),
            titleLarge: displayFont.copyWith(
              fontSize: 22,
              fontStyle: isItalicDisplay ? FontStyle.italic : FontStyle.normal,
              color: palette.accent,
            ),
          ),
      appBarTheme: AppBarTheme(
        backgroundColor: variant == DesignVariant.liquidGlass
            ? Colors.transparent
            : palette.background,
        foregroundColor: palette.text,
        elevation: 0,
        titleTextStyle: displayFont.copyWith(
          fontSize: 20,
          letterSpacing: 1.2,
          color: palette.text,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: variant == DesignVariant.liquidGlass
            ? Colors.transparent
            : palette.background,
        selectedItemColor: palette.accent,
        unselectedItemColor: palette.textMuted,
        type: BottomNavigationBarType.fixed,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: palette.accent,
          foregroundColor: brightness == Brightness.dark
              ? palette.background
              : Colors.white,
          textStyle: bodyFont.copyWith(fontWeight: FontWeight.w500),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              palette.radius == 0 ? 2 : palette.radius,
            ),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.text,
          side: BorderSide(color: palette.textMuted),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              palette.radius == 0 ? 2 : palette.radius,
            ),
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: palette.textMuted.withValues(alpha: 0.25),
        thickness: 1,
      ),
    );
  }
}
