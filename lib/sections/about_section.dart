import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/widgets/glass_card.dart';
import 'package:mostafa_badr_portfolio/widgets/section_header.dart';

const _facts = <({IconData icon, String label, String value})>[
  (
    icon: Icons.work_outline_rounded,
    label: 'about.fact.now',
    value: 'about.fact.nowValue',
  ),
  (
    icon: Icons.hub_outlined,
    label: 'about.fact.focus',
    value: 'about.fact.focusValue',
  ),
  (
    icon: Icons.location_on_outlined,
    label: 'about.fact.location',
    value: 'about.fact.locationValue',
  ),
  (
    icon: Icons.translate_rounded,
    label: 'about.fact.languages',
    value: 'about.languages',
  ),
];

/// The story on one side, the facts a recruiter looks for on the other.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: Tr.k(context, 'about.title')),
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 860) {
              return const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [_Story(), SizedBox(height: 28), _Facts()],
              );
            }
            return const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 58, child: _Story()),
                SizedBox(width: 56),
                Expanded(flex: 42, child: _Facts()),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _Story extends StatelessWidget {
  const _Story();

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Tr.k(context, 'about.body1'),
          style: TextStyle(
            color: palette.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w500,
            height: 1.7,
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        Text(
          Tr.k(context, 'about.body2'),
          style: TextStyle(
            color: palette.textSecondary,
            fontSize: 15.5,
            height: 1.8,
          ),
        ),
      ],
    );
  }
}

class _Facts extends StatelessWidget {
  const _Facts();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        children: [
          for (var i = 0; i < _facts.length; i++) ...[
            if (i > 0)
              Divider(height: 1, color: AppPalette.of(context).hairline),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                children: [
                  Icon(
                    _facts[i].icon,
                    size: 20,
                    color: AppPalette.of(context).accent(AppColors.cyan),
                  ),
                  const SizedBox(width: AppSizes.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Tr.k(context, _facts[i].label),
                          style: TextStyle(
                            color: AppPalette.of(context).label,
                            fontSize: 12.5,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: AppSizes.xxs),
                        Text(
                          Tr.k(context, _facts[i].value),
                          style: TextStyle(
                            color: AppPalette.of(context).textPrimary,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
