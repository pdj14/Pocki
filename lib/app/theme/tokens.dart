import 'package:flutter/material.dart';

/// Core design tokens for the Pocki brand (Zelda adventure + Pokémon badges + Tamagotchi device cues).
/// These tokens intentionally lean warm and friendly while keeping UI contrast accessible.
class PockiColors {
  PockiColors._();

  static const Color primary = Color(0xFF2E7D32);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFFFFB02E);
  static const Color onSecondary = Color(0xFF1A1A1A);
  static const Color tertiary = Color(0xFF00A3FF);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color success = Color(0xFF2EC971);
  static const Color warning = Color(0xFFFF8A00);
  static const Color danger = Color(0xFFFF5D5D);
  static const Color background = Color(0xFFFFFDF9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF3F1F7);
  static const Color outline = Color(0xFFE1DEE8);
  static const Color textPrimary = Color(0xFF2B2B2B);
  static const Color textSecondary = Color(0xFF585566);
}

/// Spacing scale based on a soft 4 dp grid reminiscent of handheld device pixels.
class PockiSpacing {
  PockiSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
}

/// Corner radii inspired by pocket console shells and badge pins.
class PockiRadius {
  PockiRadius._();

  static const BorderRadius sm = BorderRadius.all(Radius.circular(12));
  static const BorderRadius md = BorderRadius.all(Radius.circular(16));
  static const BorderRadius lg = BorderRadius.all(Radius.circular(20));
}

/// Soft, collectible-card shadows with gentle elevation steps.
class PockiShadows {
  PockiShadows._();

  static const List<BoxShadow> sm = [
    BoxShadow(color: Color(0x1A2B2B2B), blurRadius: 8, offset: Offset(0, 2)),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(color: Color(0x262B2B2B), blurRadius: 12, offset: Offset(0, 4)),
  ];

  static const List<BoxShadow> lg = [
    BoxShadow(color: Color(0x332B2B2B), blurRadius: 18, offset: Offset(0, 6)),
  ];
}

/// Animation durations mirror the playfulness of device UI transitions.
class PockiMotion {
  PockiMotion._();

  static const Duration fast = Duration(milliseconds: 120);
  static const Duration base = Duration(milliseconds: 200);
  static const Duration slow = Duration(milliseconds: 280);
}

/// Icon sizing grid keeps rounded-capped glyphs consistent.
class PockiIcons {
  PockiIcons._();

  static const double sm = 20;
  static const double md = 24;
  static const double lg = 32;
}

/// Type scale guidance (system fonts are used; documented here for designers).
class PockiTypographySpec {
  PockiTypographySpec._();

  static const double display = 28;
  static const double title = 22;
  static const double body = 16;
  static const double caption = 13;
}

/// Illustration motifs (forest relics, badge collectibles, sticker frames) are documented in comments where needed.
