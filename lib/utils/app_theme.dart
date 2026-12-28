import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';

class AppThemeController {
  static final ValueNotifier<ThemeMode> mode = ValueNotifier(ThemeMode.dark);

  static void toggle() {
    mode.value =
        mode.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}

bool isLightMode(BuildContext context) =>
    Theme.of(context).brightness == Brightness.light;

/// Theme-dependent surface, border, and text colours.
///
/// Raw colour values live in [AppColors]; this class decides which of them
/// applies for the active brightness. Widgets ask the palette, never the hex.
class AppPalette {
  final bool isLight;
  const AppPalette(this.isLight);

  factory AppPalette.of(BuildContext context) =>
      AppPalette(isLightMode(context));

  // Surfaces
  Color get cardSurface => isLight
      ? Colors.white
      // Nearly solid, so the backdrop's light beams do not cross the text.
      : const Color(0xE80A0E1F);
  Color get cardBorder => isLight
      ? const Color(0xFFDCE3EE)
      : Colors.white.withValues(alpha: 0.08);

  /// The large project panels.
  List<Color> get panel => isLight
      ? const [Colors.white, Color(0xFFF3F6FC)]
      : const [Color(0xFF0E1630), Color(0xFF0A0E1F)];

  /// Lines between rows inside a card.
  Color get hairline => isLight
      ? const Color(0xFFE2E8F0)
      : Colors.white.withValues(alpha: 0.08);

  /// Inputs, chips and icon buttons sitting on a card.
  Color get inset => isLight
      ? const Color(0xFFF1F5FA)
      : Colors.white.withValues(alpha: 0.04);
  Color get cardBorderStrong => isLight
      ? const Color(0xFFB4C0D4)
      : Colors.white.withValues(alpha: 0.18);

  // Glass gradients overlay on top of cardSurface.
  List<Color> get cardGradient => isLight
      ? [
          Colors.white.withValues(alpha: 0.08),
          Colors.white.withValues(alpha: 0.02),
        ]
      : [
          Colors.white.withValues(alpha: 0.06),
          Colors.white.withValues(alpha: 0.02),
        ];

  Color get shadow => isLight
      ? const Color(0x1F1E293B)
      : Colors.black.withValues(alpha: 0.35);

  // Text
  Color get textPrimary =>
      isLight ? AppColors.textOnLightPrimary : Colors.white;
  Color get textSecondary =>
      isLight ? AppColors.textOnLightSecondary : Colors.grey.shade300;
  Color get textMuted =>
      isLight ? AppColors.textOnLightMuted : Colors.grey.shade400;
  Color get textFaint =>
      isLight ? AppColors.textOnLightFaint : Colors.grey.shade500;

  /// Small captions on a card.
  Color get label =>
      isLight ? AppColors.textOnLightMuted : const Color(0xFF94A0B4);

  /// Longer copy on a card.
  Color get body =>
      isLight ? AppColors.textOnLightSecondary : const Color(0xFFB6C0D0);

  /// [color] for text and icons on this theme's surfaces.
  ///
  /// The accents were picked for a dark page, and gold or mint on white cannot
  /// be read. Light mode keeps the hue and darkens it past the 4.5:1
  /// contrast that small text needs, with room for a tinted background.
  Color accent(Color color) => isLight
      ? _onWhite.putIfAbsent(color, () => _darkened(color))
      : color;

  static final Map<Color, Color> _onWhite = {};

  static Color _darkened(Color color) {
    var hsl = HSLColor.fromColor(color);
    while (1.05 / (hsl.toColor().computeLuminance() + 0.05) < 5.2 &&
        hsl.lightness > 0.02) {
      hsl = hsl.withLightness(hsl.lightness - 0.02);
    }
    return hsl.toColor();
  }

  // Chips / inline pills
  Color get pillBackground => isLight
      ? Colors.black.withValues(alpha: 0.04)
      : Colors.white.withValues(alpha: 0.05);
  Color get pillBorder => isLight
      ? Colors.black.withValues(alpha: 0.10)
      : Colors.white.withValues(alpha: 0.10);

  /// Section-title gradient, dark on light backgrounds and light on dark.
  List<Color> get titleGradient => isLight
      ? const [AppColors.textOnLightPrimary, AppColors.titleGradientLightEnd]
      : AppColors.titleSheen;

  /// Page backdrop gradient.
  List<Color> get backdrop =>
      isLight ? AppColors.backdropLight : AppColors.backdropDark;

  // Brand accents are theme-independent; re-exported here so widgets need only
  // one import for colour decisions.
  static const Color accentCyan = AppColors.cyan;
  static const Color accentGold = AppColors.gold;
  static const Color accentPurple = AppColors.purple;
  static const Color accentMint = AppColors.mint;
  static const Color accentTeal = AppColors.teal;
  static const Color accentAmber = AppColors.amber;
  static const Color accentCoral = AppColors.coral;
  static const Color statusOnline = AppColors.success;
}
