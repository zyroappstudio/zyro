import 'package:flutter/material.dart';

/// Brand palette: black, white, yellow and blue.
abstract final class AppColors {
  // Black
  static const obsidian = Color(0xFF050505);
  static const charcoal = Color(0xFF0C0C0D);
  static const surface = Color(0xFF141415);
  static const surfaceHigh = Color(0xFF1C1C1E);

  // White
  static const white = Color(0xFFFFFFFF);
  static const alabaster = Color(0xFFF7F7F5);
  /// Soft paper used for alternating light screens.
  static const paper = Color(0xFFF7F6F2);
  /// Body text on light/paper screens.
  static const inkMuted = Color(0xFF5C5C5C);

  // Yellow
  static const yellow = Color(0xFFFFD60A);
  static const yellowSoft = Color(0x33FFD60A);

  // Blue
  static const blue = Color(0xFF2F7BFF);
  static const blueDeep = Color(0xFF1347B8);
  static const blueSoft = Color(0x332F7BFF);

  // Neutrals (greys derived from black/white)
  static const titanium = Color(0xFFB6B6B6);
  static const muted = Color(0xFF8A8A8A);
  static const line = Color(0x1FFFFFFF);

  // Aliases so older widgets pick up the new palette.
  static const gold = blue;
  static const goldDeep = blueDeep;
  static const goldSoft = blueSoft;
  static const champagne = yellow;
  static const cream = alabaster;
  static const ink = obsidian;
}
