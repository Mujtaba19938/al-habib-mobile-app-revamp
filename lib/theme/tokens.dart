import 'package:flutter/material.dart';

/// Primitive design tokens. Only files under `lib/theme/` read these
/// directly; screens go through [HabibColors] and [Space]/[Radii].
///
/// Palette is carried over from the original AL Habib Mobile app
/// (green, yellow/orange, black). Everything else follows the new
/// dark-hero reference style.
abstract final class Palette {
  static const green = Color(0xFF0B8A4A);
  static const greenBright = Color(0xFF16A35A);
  static const greenDeep = Color(0xFF063D22);
  static const yellow = Color(0xFFF9A93B);
  static const yellowSoft = Color(0xFFFFE2B0);
  static const black = Color(0xFF0B0B0B);
  static const ink = Color(0xFF141414);
  static const white = Color(0xFFFFFFFF);
  static const panel = Color(0xFFF2F3F2);
  static const line = Color(0xFFE4E6E4);
  static const muted = Color(0xFF8A8F8C);
  static const danger = Color(0xFFD64545);

  // Dark-mode surfaces.
  static const darkSurface = Color(0xFF121413);
  static const darkPanel = Color(0xFF1E2220);
  static const darkLine = Color(0xFF2B302D);
  static const darkRaised = Color(0xFF262B28);
  static const darkText = Color(0xFFF2F4F3);
  static const darkMuted = Color(0xFF9AA09C);
}

abstract final class Space {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
  static const xxxl = 32.0;
}

abstract final class Radii {
  static const sm = 12.0;
  static const md = 20.0;
  static const lg = 28.0;
  static const pill = 999.0;
}
