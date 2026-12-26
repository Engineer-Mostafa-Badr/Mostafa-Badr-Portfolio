import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/core/utils/responsive.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';

/// A section's title, with one line under it when the title is not enough.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const SectionHeader({required this.title, this.subtitle, super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final palette = AppPalette.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: isMobile ? 20 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 3,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: AppColors.brandSweep),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: AppSizes.lg),
          Text(
            title,
            style: TextStyle(
              color: palette.textPrimary,
              fontSize: isMobile ? 27 : 36,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppSizes.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Text(
                subtitle!,
                style: TextStyle(
                  color: palette.textMuted,
                  fontSize: isMobile ? 14 : 16,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
