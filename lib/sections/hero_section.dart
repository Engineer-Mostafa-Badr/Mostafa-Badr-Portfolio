import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/core/utils/responsive.dart';
import 'package:mostafa_badr_portfolio/core/utils/url_launcher_service.dart';
import 'package:mostafa_badr_portfolio/data/projects_data.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/contact_links.dart';
import 'package:mostafa_badr_portfolio/widgets/common/app_button.dart';
import 'package:mostafa_badr_portfolio/widgets/common/gradient_text.dart';
import 'package:mostafa_badr_portfolio/widgets/cv_preview_modal.dart';
import 'package:mostafa_badr_portfolio/widgets/hero_scene.dart';

/// The opening of the site, set on the screen of a laptop that fills the
/// window from edge to edge. It stays dark in both themes, as a screen does.
class HeroSection extends StatefulWidget {
  final Widget topBar;
  final VoidCallback onViewProjects;

  const HeroSection({
    required this.topBar,
    required this.onViewProjects,
    super.key,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  /// From this width the text sits beside the portrait instead of under it.
  static const double _sideBySideFrom = 1160;
  static const double _leftPhoneFrom = 1280;

  final ValueNotifier<Offset> _pointer = ValueNotifier(Offset.zero);

  @override
  void dispose() {
    _pointer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = ThemeData.dark();

    return Theme(
      data: dark.copyWith(textTheme: GoogleFonts.interTextTheme(dark.textTheme)),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF050817), Color(0xFF0B1538), Color(0xFF070C20)],
            stops: [0, 0.72, 1],
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            return Column(
              children: [
                if (width >= _sideBySideFrom)
                  _wide(context, width)
                else
                  _narrow(context, width),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    context.pageGutter,
                    width >= _sideBySideFrom ? 20 : 24,
                    context.pageGutter,
                    32,
                  ),
                  child: const _Proof(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _wide(BuildContext context, double width) {
    final hinge = (context.screenHeight * 0.75).clamp(640.0, 860.0);
    final portrait = hinge * 0.80;
    final gutter = HeroGeometry.gutter(width, context.pageGutter);
    final centre = math.min(width * 0.7135, width - gutter - portrait * 0.46);
    final showLeftPhone = width >= _leftPhoneFrom;
    final textEnd =
        centre - portrait / 2 - (showLeftPhone ? portrait * 0.16 : 0);
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return MouseRegion(
      opaque: false,
      onHover: (event) => _pointer.value = Offset(
        (event.localPosition.dx / width * 2 - 1).clamp(-1.0, 1.0),
        (event.localPosition.dy / hinge * 2 - 1).clamp(-1.0, 1.0),
      ),
      onExit: (_) => _pointer.value = Offset.zero,
      child: Stack(
        children: [
          HeroScene(
            width: width,
            hinge: hinge,
            portraitSize: portrait,
            portraitCentre: centre,
            codeLeft: rtl ? width * 0.085 : width * 0.405,
            codeTop: 216,
            showLeftPhone: showLeftPhone,
            showRightPhone: true,
            textAtSide: true,
            pointer: _pointer,
          ),
          PositionedDirectional(
            start: gutter,
            top: 132,
            width: textEnd - gutter,
            height: hinge - 132 - 28,
            // Shrinks rather than spills if a translation runs long.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: SizedBox(
                width: textEnd - gutter,
                child: _Intro(
                  centered: false,
                  nameSize: (width * 0.0417).clamp(46.0, 80.0),
                  onViewProjects: widget.onViewProjects,
                ),
              ),
            ),
          ),
          Positioned(
            left: gutter,
            right: gutter,
            top: 56,
            child: _bar(),
          ),
        ],
      ),
    );
  }

  Widget _narrow(BuildContext context, double width) {
    final portrait = (width * 0.74).clamp(230.0, 440.0);
    final hinge = 104 + portrait;
    final sidePad = width < 600 ? AppSizes.xl : 60.0;

    return Column(
      children: [
        Stack(
          children: [
            HeroScene(
              width: width,
              hinge: hinge,
              portraitSize: portrait,
              portraitCentre: width / 2,
              codeLeft: width * 0.09,
              codeTop: 150,
              showLeftPhone: width >= 600,
              showRightPhone: width >= 600,
              textAtSide: false,
              pointer: _pointer,
            ),
            Positioned(
              left: AppSizes.lg,
              right: AppSizes.lg,
              top: AppSizes.lg,
              child: _bar(),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(sidePad, 28, sidePad, 12),
          child: _Intro(
            centered: true,
            nameSize: width < 600 ? 40 : 56,
            onViewProjects: widget.onViewProjects,
          ),
        ),
      ],
    );
  }

  /// The navigation needs its own ground, because code runs behind it.
  Widget _bar() => DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xEE0B1126),
          borderRadius: BorderRadius.circular(AppSizes.radiusXl - 2),
        ),
        child: widget.topBar,
      );
}

const _stack = ['Flutter', 'Dart', 'Odoo 18/19', 'Bloc', 'Firebase'];

class _Intro extends StatelessWidget {
  final bool centered;
  final double nameSize;
  final VoidCallback onViewProjects;

  const _Intro({
    required this.centered,
    required this.nameSize,
    required this.onViewProjects,
  });

  @override
  Widget build(BuildContext context) {
    final textAlign = centered ? TextAlign.center : TextAlign.start;
    final wrapAlign = centered ? WrapAlignment.center : WrapAlignment.start;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        const _OpenToWork(),
        const SizedBox(height: AppSizes.xl),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            Tr.k(context, 'hero.name'),
            maxLines: 1,
            style: TextStyle(
              color: Colors.white,
              fontSize: nameSize,
              fontWeight: FontWeight.w900,
              letterSpacing: isArabic(context) ? 0 : -nameSize * 0.03,
              height: 1.12,
            ),
          ),
        ),
        const SizedBox(height: AppSizes.xs + 2),
        GradientText(
          Tr.k(context, 'hero.role'),
          colors: const [AppColors.cyan, AppColors.purple],
          textAlign: textAlign,
          style: TextStyle(
            fontSize: (nameSize * 0.39).clamp(20.0, 31.0),
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            Tr.k(context, 'hero.tagline'),
            textAlign: textAlign,
            style: TextStyle(
              color: const Color(0xFFC6D0E0),
              fontSize: nameSize < 60 ? 15.5 : 17.5,
              height: 1.7,
            ),
          ),
        ),
        const SizedBox(height: 26),
        Wrap(
          alignment: wrapAlign,
          spacing: AppSizes.md,
          runSpacing: AppSizes.md,
          children: [
            AppButton(
              label: Tr.k(context, 'hero.ctaProjects'),
              icon: Icons.arrow_downward_rounded,
              onPressed: onViewProjects,
            ),
            AppButton(
              label: Tr.k(context, 'hero.ctaCV'),
              icon: Icons.description_outlined,
              variant: AppButtonVariant.secondary,
              onPressed: () => CvPreviewModal.show(context),
            ),
            AppButton(
              label: Tr.k(context, 'hero.ctaTalk'),
              icon: Icons.chat_bubble_outline_rounded,
              variant: AppButtonVariant.secondary,
              onPressed: () => openUrl(
                hireMeLink(arabic: isArabic(context)),
                context: context,
              ),
            ),
          ],
        ),
        const SizedBox(height: 26),
        Wrap(
          alignment: wrapAlign,
          spacing: AppSizes.sm,
          runSpacing: AppSizes.sm,
          children: [for (final name in _stack) _StackChip(name)],
        ),
      ],
    ).animate().fadeIn(duration: 600.ms);
  }
}

class _StackChip extends StatelessWidget {
  final String label;

  const _StackChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppSizes.radiusSm),
        border: Border.all(color: Colors.white.withValues(alpha: 0.13)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFDBE3EE),
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// A quiet status line. It links to a call, for anyone ready to book one.
class _OpenToWork extends StatelessWidget {
  const _OpenToWork();

  @override
  Widget build(BuildContext context) {
    const green = AppColors.success;

    return Material(
      color: green.withValues(alpha: 0.10),
      shape: StadiumBorder(
        side: BorderSide(color: green.withValues(alpha: 0.35)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openUrl(
          scheduleCallLink(arabic: isArabic(context)),
          context: context,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: AppSizes.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: green,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: AppSizes.sm + 1),
              Flexible(
                child: Text(
                  Tr.k(context, 'hero.openToWork'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: green,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Facts a visitor can check, under the laptop. Two rows on a phone.
class _Proof extends StatelessWidget {
  const _Proof();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('hero.stat.liveApps', '$liveProjectsCount'),
      ('hero.stat.odoo', '$odooProjectsCount'),
      ('hero.stat.years', '2+'),
      ('hero.note.companyDetail', Tr.k(context, 'hero.note.company')),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < 760 ? 2 : 4;
        final itemWidth = constraints.maxWidth / columns;

        return Wrap(
          runSpacing: AppSizes.xl,
          children: [
            for (final (label, value) in items)
              Container(
                width: itemWidth,
                padding: const EdgeInsetsDirectional.only(
                  start: AppSizes.lg,
                  end: AppSizes.sm,
                ),
                decoration: BoxDecoration(
                  border: BorderDirectional(
                    start: BorderSide(
                      color: Colors.white.withValues(alpha: 0.14),
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: AppSizes.xxs),
                    Text(
                      Tr.k(context, label),
                      style: const TextStyle(
                        color: Color(0xFF94A0B4),
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
