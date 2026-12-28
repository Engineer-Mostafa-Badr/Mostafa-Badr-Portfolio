import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/core/utils/responsive.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/widgets/glass_card.dart';
import 'package:mostafa_badr_portfolio/widgets/section_header.dart';

class _Step {
  final IconData icon;
  final Color color;
  final L18n title;
  final L18n body;

  const _Step({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
  });
}

const _steps = <_Step>[
  _Step(
    icon: Icons.explore_outlined,
    color: AppColors.gold,
    title: L18n('Discover', 'الاستكشاف'),
    body: L18n(
      'I sit with stakeholders to map flows, edge cases, and constraints — '
      'then translate them into a one-page spec with the riskiest assumptions '
      'called out first.',
      'أجتمع مع أصحاب القرار لرسم المسارات والحالات الخاصة والقيود، ثم أحوّلها إلى مواصفات من صفحة واحدة تبدأ بالافتراضات الأكثر خطورة.',
    ),
  ),
  _Step(
    icon: Icons.architecture_outlined,
    color: AppColors.cyan,
    title: L18n('Architect', 'تصميم المعمارية'),
    body: L18n(
      'Feature-first Clean Architecture. Sealed states, SafeCubit base, typed '
      'network errors, and the shared widget library. Designed so a teammate '
      'can onboard in a day.',
      'معمارية نظيفة مقسّمة حسب المزايا، وحالات واضحة، وأخطاء شبكة محددة الأنواع، ومكتبة مكونات مشتركة. مصمّمة ليبدأ زميل جديد العمل عليها خلال يوم.',
    ),
  ),
  _Step(
    icon: Icons.rocket_launch_outlined,
    color: AppColors.teal,
    title: L18n('Ship', 'الإطلاق'),
    body: L18n(
      'Small PRs, fast review cycles, and signed release builds (R8/ProGuard '
      'obfuscation, dart-defined env). Both stores in one script — staged '
      'rollouts by default.',
      'تغييرات صغيرة ومراجعات سريعة وإصدارات موقّعة ومحمية بـ R8/ProGuard. النشر على المتجرين بسكربت واحد، وبإطلاق تدريجي افتراضيًا.',
    ),
  ),
  _Step(
    icon: Icons.insights_outlined,
    color: AppColors.purple,
    title: L18n('Observe', 'المتابعة'),
    body: L18n(
      'Sentry with environmental noise filtering, auto-uploaded debug symbols '
      'per release, and a small daily triage habit — so regressions get caught '
      'before users report them.',
      'Sentry مع استبعاد التنبيهات غير المهمة، ورفع تلقائي لرموز التصحيح مع كل إصدار، ومراجعة يومية قصيرة، لتُكتشف الأعطال قبل أن يبلّغ عنها المستخدمون.',
    ),
  ),
];

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: Tr.k(context, 'process.title'),
          subtitle: Tr.k(context, 'process.subtitle'),
        ),
        ResponsiveBuilder(
          builder: (context, constraints, device) {
            final columns = switch (device) {
              DeviceType.desktop => 4,
              DeviceType.tablet => 2,
              DeviceType.mobile => 1,
            };
            const spacing = AppSizes.md;
            final available = constraints.hasBoundedWidth
                ? constraints.maxWidth
                : context.screenWidth;
            final cellWidth =
                (available - spacing * (columns - 1)) / columns;

            // The old mobile ratio of 2.4 left ~25px for a four-line paragraph,
            // squeezing the body to an unreadable sliver. Measuring the text
            // against the real cell width gives each card exactly the height
            // its copy needs, at any breakpoint.
            final cardHeight = _tallestCardHeight(
              context: context,
              cellWidth: cellWidth,
              isMobile: device == DeviceType.mobile,
            );

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _steps.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: spacing,
                mainAxisSpacing: spacing,
                childAspectRatio: cellWidth / cardHeight,
              ),
              itemBuilder: (context, index) {
                return _StepCard(
                  step: _steps[index],
                  index: index,
                  total: _steps.length,
                )
                    .animate()
                    .fadeIn(
                      duration: 500.ms,
                      delay: Duration(milliseconds: 80 * index),
                    )
                    .slideY(begin: 0.10, end: 0, curve: Curves.easeOutCubic);
              },
            );
          },
        ),
      ],
    );
  }

  /// Height of the tallest step card at [cellWidth], so every card in the grid
  /// fits its longest paragraph without clipping and without leaving a gap
  /// under the shortest one.
  static double _tallestCardHeight({
    required BuildContext context,
    required double cellWidth,
    required bool isMobile,
  }) {
    final padding = isMobile ? AppSizes.lg : AppSizes.xl;
    final bodyWidth = cellWidth - padding * 2 - 2; // less the card's border
    // Measured with the style and text size the card inherits: another font,
    // or a visitor's larger text setting, needs a taller card.
    final inherited = DefaultTextStyle.of(context).style;
    final scaler = MediaQuery.textScalerOf(context);
    final bodyStyle = inherited.merge(
      TextStyle(fontSize: isMobile ? 13 : 13.5, height: 1.55),
    );
    final titlePainter = TextPainter(
      text: TextSpan(
        text: _steps.first.title.t(context),
        style: inherited.merge(
          TextStyle(
            fontSize: isMobile ? 17 : 18,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      textDirection: Directionality.of(context),
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    // Icon with its padding and border, the gaps, the title, the card's own
    // border, and a few pixels to spare.
    final chrome =
        38.0 + AppSizes.md + titlePainter.height + AppSizes.sm + 2 + 4;
    titlePainter.dispose();

    var tallest = 0.0;
    for (final step in _steps) {
      final painter = TextPainter(
        text: TextSpan(text: step.body.t(context), style: bodyStyle),
        textDirection: Directionality.of(context),
        textScaler: scaler,
        maxLines: 8,
      )..layout(maxWidth: bodyWidth > 0 ? bodyWidth : 1);
      tallest = tallest > painter.height ? tallest : painter.height;
    }
    return chrome + tallest + padding * 2;
  }
}

class _StepCard extends StatelessWidget {
  final _Step step;
  final int index;
  final int total;

  const _StepCard({
    required this.step,
    required this.index,
    required this.total,
  });

  String get _counter =>
      '${(index + 1).toString().padLeft(2, '0')} / '
      '${total.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final accent = AppPalette.of(context).accent(step.color);

    return GlassCard(
      padding: EdgeInsets.all(isMobile ? AppSizes.lg : AppSizes.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                  color: accent.withValues(alpha: 0.12),
                  border: Border.all(
                    color: accent.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(step.icon, size: 18, color: accent),
              ),
              const Spacer(),
              Text(
                _counter,
                // Latin digits regardless of locale — the counter reads as a
                // progress indicator, not prose.
                textDirection: TextDirection.ltr,
                style: TextStyle(
                  color: accent.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  letterSpacing: 1.6,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Text(
            step.title.t(context),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppPalette.of(context).textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: isMobile ? 17 : 18,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          Expanded(
            child: Text(
              step.body.t(context),
              maxLines: 8,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppPalette.of(context).textSecondary,
                fontSize: isMobile ? 13 : 13.5,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
