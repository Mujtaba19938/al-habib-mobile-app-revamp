import 'package:flutter/material.dart';

import 'tokens.dart';

export 'tokens.dart' show Space, Radii;

/// Semantic colour roles for the redesign, read via [HabibColors.of].
@immutable
class HabibColors extends ThemeExtension<HabibColors> {
  const HabibColors({
    required this.primary,
    required this.primaryBright,
    required this.primaryDeep,
    required this.accent,
    required this.accentSoft,
    required this.hero,
    required this.onHero,
    required this.onHeroMuted,
    required this.surface,
    required this.panel,
    required this.line,
    required this.text,
    required this.textMuted,
    required this.cta,
    required this.onCta,
    required this.negative,
  });

  final Color primary;
  final Color primaryBright;
  final Color primaryDeep;
  final Color accent;
  final Color accentSoft;
  final Color hero;
  final Color onHero;
  final Color onHeroMuted;
  final Color surface;
  final Color panel;
  final Color line;
  final Color text;
  final Color textMuted;
  final Color cta;
  final Color onCta;
  final Color negative;

  static const light = HabibColors(
    primary: Palette.green,
    primaryBright: Palette.greenBright,
    primaryDeep: Palette.greenDeep,
    accent: Palette.yellow,
    accentSoft: Palette.yellowSoft,
    hero: Palette.black,
    onHero: Palette.white,
    onHeroMuted: Color(0xB3FFFFFF),
    surface: Palette.white,
    panel: Palette.panel,
    line: Palette.line,
    text: Palette.ink,
    textMuted: Palette.muted,
    cta: Palette.black,
    onCta: Palette.white,
    negative: Palette.danger,
  );

  static HabibColors of(BuildContext context) {
    final c = Theme.of(context).extension<HabibColors>();
    assert(c != null, 'HabibColors missing from ThemeData.extensions');
    return c!;
  }

  @override
  HabibColors copyWith() => this;

  @override
  HabibColors lerp(ThemeExtension<HabibColors>? other, double t) => this;
}

ThemeData buildAppTheme() {
  const c = HabibColors.light;
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    // Bundle "Inter Tight" under assets/fonts and set fontFamily here for
    // the closest match to the reference; system font is the fallback.
    colorScheme: const ColorScheme.light(
      primary: Palette.green,
      onPrimary: Palette.white,
      secondary: Palette.yellow,
      onSecondary: Palette.black,
      surface: Palette.white,
      onSurface: Palette.ink,
      error: Palette.danger,
    ),
    scaffoldBackgroundColor: c.hero,
    extensions: const [c],
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: c.text,
      displayColor: c.text,
    ),
  );
}
