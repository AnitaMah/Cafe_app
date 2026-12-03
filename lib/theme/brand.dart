/// White-label copy for the shell: swap [BrandConfig.naomis] for another
/// instance to re-skin the app for a different café without touching any
/// screen.
class BrandConfig {
  final String name;
  final String tagline;
  final String pitch;
  final String about;
  final String hiring;

  const BrandConfig({
    required this.name,
    required this.tagline,
    required this.pitch,
    required this.about,
    required this.hiring,
  });

  static const naomis = BrandConfig(
    name: "NAOMI'S COFFEE CLUB",
    tagline: 'HEILBRONN · CAFÉ',
    pitch: 'A café for\nslow mornings.',
    about:
        "Naomi's Coffee Club is a small coffee spot in Heilbronn "
        'built around slow mornings and good food. Expect brunch '
        "plates, proper espresso, and a room that doesn't rush you "
        'out the door. No reservations — just come as you are.',
    hiring:
        'Interested in joining the team? Check our Instagram '
        'Highlights for current openings.',
  );
}
