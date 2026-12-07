import 'package:flutter/material.dart';

import 'tokens.dart';

export 'tokens.dart' show Space, Radii;

/// Semantic colour roles for the redesign, read via [HabibColors.of].
@immutable
class HabibColors extends ThemeExtension<HabibColors> {
  const HabibColors({
    required this.brightness,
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
    required this.inverseSurface,
    required this.cta,
    required this.onCta,
    required this.negative,
  });

  final Brightness brightness;
  final Color primary;
  final Color primaryBright;
  final Color primaryDeep;
  final Color accent;
  final Color accentSoft;

  /// Header background (black in both modes).
  final Color hero;
  final Color onHero;
  final Color onHeroMuted;
  final Color surface;
  final Color panel;
  final Color line;
  final Color text;
  final Color textMuted;

  /// Dark element placed on a sheet (icon discs, account card, tiles).
  /// Black in light mode; a lifted grey in dark mode so it stays visible.
  final Color inverseSurface;
  final Color cta;
  final Color onCta;
  final Color negative;

  bool get isDark => brightness == Brightness.dark;

  static const light = HabibColors(
    brightness: Brightness.light,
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
    inverseSurface: Palette.black,
    cta: Palette.black,
    onCta: Palette.white,
    negative: Palette.danger,
  );

  static const dark = HabibColors(
    brightness: Brightness.dark,
    primary: Palette.green,
    primaryBright: Palette.greenBright,
    primaryDeep: Palette.greenDeep,
    accent: Palette.yellow,
    accentSoft: Palette.yellowSoft,
    hero: Palette.black,
    onHero: Palette.white,
    onHeroMuted: Color(0xB3FFFFFF),
    surface: Palette.darkSurface,
    panel: Palette.darkPanel,
    line: Palette.darkLine,
    text: Palette.darkText,
    textMuted: Palette.darkMuted,
    inverseSurface: Palette.darkRaised,
    cta: Palette.white,
    onCta: Palette.black,
    negative: Palette.danger,
  );

  static HabibColors of(BuildContext context) {
    final c = Theme.of(context).extension<HabibColors>();
    assert(c != null, 'HabibColors missing from ThemeData.extensions');
    return c!;
  }

  @override
  HabibColors copyWith() => this;

  // The circular reveal swaps themes instantly underneath a snapshot, so
  // there is nothing to interpolate.
  @override
  HabibColors lerp(ThemeExtension<HabibColors>? other, double t) =>
      t < 0.5 || other is! HabibColors ? this : other;
}

ThemeData buildAppTheme(HabibColors c) {
  final scheme = c.isDark
      ? ColorScheme.dark(
          primary: c.primary,
          onPrimary: Palette.white,
          secondary: c.accent,
          onSecondary: Palette.black,
          surface: c.surface,
          onSurface: c.text,
          error: c.negative,
        )
      : ColorScheme.light(
          primary: c.primary,
          onPrimary: Palette.white,
          secondary: c.accent,
          onSecondary: Palette.black,
          surface: c.surface,
          onSurface: c.text,
          error: c.negative,
        );
  final base = ThemeData(
    useMaterial3: true,
    brightness: c.brightness,
    // Bundle "Inter Tight" under assets/fonts and set fontFamily here for
    // the closest match to the reference; system font is the fallback.
    colorScheme: scheme,
    scaffoldBackgroundColor: c.hero,
    extensions: [c],
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: c.text, displayColor: c.text),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? Palette.black : null,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? c.accent : null,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? c.accent : null,
      ),
    ),
  );
}
