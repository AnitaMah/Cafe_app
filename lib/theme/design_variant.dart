/// A selectable visual language for the app shell.
///
/// Sourced from https://www.komarov.design/triendi-ui-ux-dizainu-2026/ —
/// [liquidGlass], [spatial], and [zeroUi] each translate one of that
/// article's 2026 UI trends into a concrete Flutter theme + widget set.
/// [classic] is the original Naomi's look, kept as the default so existing
/// screenshots and branding stay unaffected until a variant is picked.
enum DesignVariant { classic, liquidGlass, spatial, zeroUi }

extension DesignVariantInfo on DesignVariant {
  String get label => switch (this) {
    DesignVariant.classic => 'Classic',
    DesignVariant.liquidGlass => 'Liquid Glass',
    DesignVariant.spatial => 'Spatial UI',
    DesignVariant.zeroUi => 'Zero UI',
  };

  String get description => switch (this) {
    DesignVariant.classic => 'The original warm, flat café look.',
    DesignVariant.liquidGlass =>
      "Apple's translucent, light-refracting glass surfaces.",
    DesignVariant.spatial =>
      'Layered depth and glow, borrowed from mixed-reality UI.',
    DesignVariant.zeroUi =>
      'Minimal chrome — voice-first, content does the talking.',
  };
}
