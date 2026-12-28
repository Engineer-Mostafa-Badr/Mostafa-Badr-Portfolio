import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';

/// A square, outlined icon button. Follows the theme, unless [onDark]: the
/// full-screen image viewer is dark in both.
class SquareIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final bool onDark;

  const SquareIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.onDark = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final light = palette.isLight && !onDark;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: light ? palette.inset : Colors.white.withValues(alpha: 0.05),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          side: BorderSide(
            color: light
                ? palette.cardBorder
                : Colors.white.withValues(alpha: 0.15),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(
              icon,
              size: 20,
              color: light ? palette.textPrimary : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
