import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/core/utils/responsive.dart';
import 'package:mostafa_badr_portfolio/data/projects_data.dart';
import 'package:mostafa_badr_portfolio/models/project_item.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/widgets/common/keyboard_activate.dart';
import 'package:mostafa_badr_portfolio/widgets/common/tag_chip.dart';
import 'package:mostafa_badr_portfolio/widgets/project_cover.dart';
import 'package:mostafa_badr_portfolio/widgets/project_lightbox.dart';
import 'package:mostafa_badr_portfolio/widgets/project_showcase.dart';
import 'package:mostafa_badr_portfolio/widgets/scroll_reveal.dart';
import 'package:mostafa_badr_portfolio/widgets/section_header.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectCategory? _activeFilter;
  bool _showAll = false;

  List<ProjectItem> get _leading =>
      [for (final p in projectsData) if (p.showcase.isNotEmpty) p];

  List<ProjectItem> get _others =>
      [for (final p in projectsData) if (p.showcase.isEmpty) p];

  @override
  Widget build(BuildContext context) {
    final filter = _activeFilter;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: Tr.k(context, 'projects.title'),
          subtitle: Tr.k(context, 'projects.subtitle'),
        ),
        _CategoryFilterRow(
          active: filter,
          onChange: (cat) => setState(() => _activeFilter = cat),
        ),
        const SizedBox(height: AppSizes.lg),
        if (filter == null)
          ..._everything(context)
        else
          ..._filtered(filter),
      ],
    );
  }

  /// Leading projects as full panels, the rest as cards.
  List<Widget> _everything(BuildContext context) {
    final leading = _leading;
    final others = _others;
    // Whole rows at three, two and one column.
    const firstBatch = 6;
    final hidden = others.length - firstBatch;
    final shown = _showAll || hidden <= 0
        ? others
        : others.sublist(0, firstBatch);

    return [
      for (var i = 0; i < leading.length; i++) ...[
        if (i > 0) const SizedBox(height: AppSizes.xl),
        ScrollReveal(
          key: ValueKey('showcase-${leading[i].slug}'),
          child: ProjectShowcase(project: leading[i], index: i),
        ),
      ],
      const SizedBox(height: 40),
      Text(
        Tr.k(context, 'projects.more'),
        style: TextStyle(
          color: AppPalette.of(context).textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
      const SizedBox(height: AppSizes.lg),
      _ProjectGrid(projects: shown, filterKey: 'all'),
      if (hidden > 0) ...[
        const SizedBox(height: AppSizes.xxl),
        Center(
          child: _ShowAllButton(
            showingAll: _showAll,
            hidden: hidden,
            onTap: () => setState(() => _showAll = !_showAll),
          ),
        ),
      ],
    ];
  }

  List<Widget> _filtered(ProjectCategory filter) {
    final matches = [
      for (final p in projectsData)
        if (p.categories.contains(filter)) p,
    ];
    return [
      if (matches.isEmpty)
        const _EmptyState()
      else
        _ProjectGrid(projects: matches, filterKey: filter.name),
    ];
  }
}

class _ShowAllButton extends StatelessWidget {
  final bool showingAll;
  final int hidden;
  final VoidCallback onTap;

  const _ShowAllButton({
    required this.showingAll,
    required this.hidden,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: palette.textPrimary,
        backgroundColor: palette.pillBackground,
        side: BorderSide(color: palette.cardBorderStrong),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        ),
      ),
      icon: Icon(
        showingAll ? Icons.expand_less_rounded : Icons.expand_more_rounded,
        size: 18,
      ),
      label: Text(
        showingAll
            ? Tr.k(context, 'projects.showLess')
            : Tr.k(context, 'projects.showAll').replaceAll('{n}', '$hidden'),
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
      ),
    );
  }
}

class _ProjectGrid extends StatelessWidget {
  final List<ProjectItem> projects;
  final String filterKey;

  const _ProjectGrid({required this.projects, required this.filterKey});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, constraints, device) {
        final columns = switch (device) {
          DeviceType.desktop => 3,
          DeviceType.tablet => 2,
          DeviceType.mobile => 1,
        };

        // Derived from the real cell width: the text needs a fixed height, and
        // the cover keeps its own shape at any width.
        final spacing = AppSizes.headerGap;
        final available = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : context.screenWidth;
        final cellWidth = (available - spacing * (columns - 1)) / columns;
        final coverHeight = cellWidth * (507 / 900); // the covers' own shape
        final ratio = cellWidth / (coverHeight + _cardBodyHeight);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: projects.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            childAspectRatio: ratio,
          ),
          itemBuilder: (context, index) {
            return ScrollReveal(
              key: ValueKey('$filterKey-${projects[index].title.en}'),
              child: ProjectCard(project: projects[index]),
            );
          },
        );
      },
    );
  }
}

/// Shown when a filter matches nothing. A blank gap reads as a broken page;
/// this says what happened and what to do about it.
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.xl,
        vertical: 44,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
        color: Colors.white.withValues(alpha: 0.03),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.filter_alt_off_outlined,
            size: 34,
            color: Colors.white.withValues(alpha: 0.35),
          ),
          const SizedBox(height: AppSizes.md),
          Text(
            Tr.k(context, 'projects.empty'),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSizes.xs + 2),
          Text(
            Tr.k(context, 'projects.emptyHint'),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 12.5,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryFilterRow extends StatelessWidget {
  final ProjectCategory? active;
  final ValueChanged<ProjectCategory?> onChange;

  const _CategoryFilterRow({required this.active, required this.onChange});

  @override
  Widget build(BuildContext context) {
    const categories = <ProjectCategory?>[null, ...ProjectCategory.values];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // Lets a touch drag the strip on mobile, where there is no scroll wheel
      // and the chips reliably overflow one screen.
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          for (final category in categories)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: AppSizes.sm),
              child: _FilterChip(
                category: category,
                isActive: active == category,
                onTap: () => onChange(category),
              ),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final ProjectCategory? category;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterChip({
    required this.category,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final cat = category;
    final label = cat == null
        ? Tr.k(context, 'projects.filter.all')
        : Tr.k(context, cat.labelKey);
    final count = cat == null
        ? projectsData.length
        : projectsData.where((p) => p.categories.contains(cat)).length;

    return AnimatedContainer(
      duration: AppDurations.quick,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        gradient: isActive
            ? const LinearGradient(colors: AppColors.brandSweep)
            : null,
        color: isActive ? null : palette.pillBackground,
        border: Border.all(
          color: isActive ? Colors.transparent : palette.pillBorder,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSizes.radiusPill),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: AppSizes.sm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: isActive ? Colors.black : palette.textSecondary,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(width: AppSizes.xs + 2),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.xs + 2,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? Colors.black.withValues(alpha: 0.20)
                        : palette.pillBorder,
                    borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                  ),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      color: isActive ? Colors.black : palette.textSecondary,
                      fontWeight: FontWeight.w800,
                      fontSize: 10.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Name, tagline and a tag row.
const double _cardBodyHeight = 126;

class ProjectCard extends StatefulWidget {
  final ProjectItem project;

  const ProjectCard({required this.project, super.key});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovering = false;

  void _open() => ProjectLightboxDialog.show(context, widget.project);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() {
        _hovering = false;
      }),
      child: KeyboardActivate(
        onActivate: _open,
        radius: AppSizes.radiusXl,
        child: GestureDetector(
          onTap: _open,
          child: Semantics(
            button: true,
            label: widget.project.title.t(context),
            child: AnimatedContainer(
              duration: AppDurations.fast,
              curve: Curves.easeOut,
              transformAlignment: Alignment.center,
              transform: Matrix4.translationValues(0, _hovering ? -4 : 0, 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSizes.radiusXl),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: 0.06),
                    Colors.white.withValues(alpha: 0.02),
                  ],
                ),
                border: Border.all(
                  color: _hovering
                      ? AppColors.cyan.withValues(alpha: 0.4)
                      : Colors.white.withValues(alpha: 0.08),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.4),
                    blurRadius: _hovering ? 22 : 12,
                    offset: const Offset(0, 6),
                  ),
                  if (_hovering)
                    BoxShadow(
                      color: AppColors.cyan.withValues(alpha: 0.18),
                      blurRadius: 28,
                      spreadRadius: 1,
                    ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.radiusXl),
                child: ColoredBox(
                  color: AppPalette.of(context).cardSurface,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: ProjectCover(
                                spec: widget.project.cover,
                                statusLabel: widget.project.statusLabel,
                                statusColor: widget.project.statusColor,
                                screenshotCount: widget.project.images.length,
                                hovering: _hovering,
                              ),
                            ),
                            if (widget.project.featured)
                              const PositionedDirectional(
                                top: AppSizes.md,
                                start: AppSizes.md,
                                child: _FeaturedBadge(),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: _cardBodyHeight,
                        child: _CardBody(
                          project: widget.project,
                          hovering: _hovering,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CardBody extends StatelessWidget {
  final ProjectItem project;
  final bool hovering;

  const _CardBody({required this.project, required this.hovering});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            project.nameOf(context),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.3,
            ),
          ),
          const SizedBox(height: AppSizes.xs),
          Text(
            // A project whose title has no second half shows its cover line.
            project.taglineOf(context) ?? project.cover.subtitle.t(context),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 26,
                  // One line of tags. Any that do not fit are left out.
                  child: ClipRect(
                    child: Wrap(
                      spacing: AppSizes.xs + 2,
                      runSpacing: AppSizes.xl,
                      children: [
                        for (final tech in project.techs.take(3))
                          TagChip(
                            label: tech,
                            accent: Colors.grey.shade300,
                            size: TagChipSize.tiny,
                            muted: true,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.sm),
              _ViewAffordance(hovering: hovering),
            ],
          ),
        ],
      ),
    );
  }
}

class _ViewAffordance extends StatelessWidget {
  final bool hovering;
  const _ViewAffordance({required this.hovering});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppDurations.quick,
      padding: EdgeInsets.symmetric(
        horizontal: hovering ? AppSizes.md : AppSizes.sm,
        vertical: AppSizes.xs + 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.cyan.withValues(alpha: hovering ? 0.18 : 0.10),
        borderRadius: BorderRadius.circular(AppSizes.radiusSm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            Tr.k(context, 'projects.view'),
            style: const TextStyle(
              color: AppColors.cyan,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: AppSizes.xs),
          AnimatedSlide(
            duration: AppDurations.quick,
            offset: hovering ? const Offset(0.2, 0) : Offset.zero,
            child: const Icon(
              Icons.arrow_forward_rounded,
              size: 13,
              color: AppColors.cyan,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedBadge extends StatelessWidget {
  const _FeaturedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.md - 2,
        vertical: AppSizes.xs + 1,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.gold, AppColors.goldDeep],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withValues(alpha: 0.55),
            blurRadius: 14,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, size: 13, color: Colors.black),
          const SizedBox(width: AppSizes.xs + 1),
          Text(
            Tr.k(context, 'projects.featured'),
            style: const TextStyle(
              color: Colors.black,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}
