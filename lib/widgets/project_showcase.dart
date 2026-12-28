import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_links.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/core/utils/url_launcher_service.dart';
import 'package:mostafa_badr_portfolio/models/project_item.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/widgets/common/app_button.dart';
import 'package:mostafa_badr_portfolio/widgets/project_lightbox.dart';
import 'package:mostafa_badr_portfolio/widgets/project_stage.dart';

/// A full-width panel for one leading project: the story on one side, the
/// app's own screens on the other. Panels alternate sides down the page.
class ProjectShowcase extends StatefulWidget {
  final ProjectItem project;

  /// Position in the list, from zero.
  final int index;

  const ProjectShowcase({
    required this.project,
    required this.index,
    super.key,
  });

  @override
  State<ProjectShowcase> createState() => _ProjectShowcaseState();
}

class _ProjectShowcaseState extends State<ProjectShowcase> {
  static const double _height = 440;
  static const double _sideBySideFrom = 760;

  bool _hovering = false;

  void _open() => ProjectLightboxDialog.show(context, widget.project);

  @override
  Widget build(BuildContext context) {
    final accent = widget.project.cover.accent;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: _open,
        child: AnimatedContainer(
          duration: AppDurations.normal,
          curve: Curves.easeOut,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusXxl),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: AppPalette.of(context).panel,
            ),
            border: Border.all(
              color: _hovering
                  ? accent.withValues(alpha: 0.45)
                  : AppPalette.of(context).isLight
                      ? AppPalette.of(context).cardBorder
                      : Colors.white.withValues(alpha: 0.10),
            ),
            boxShadow: [
              BoxShadow(
                color: AppPalette.of(context).shadow,
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              if (width < _sideBySideFrom) return _stacked(width);
              return _sideBySide(width);
            },
          ),
        ),
      ),
    );
  }

  Widget _sideBySide(double width) {
    final story = Expanded(
      flex: 46,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: width < 1000 ? 28 : 44),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: _Story(
            project: widget.project,
            index: widget.index,
            titleSize: width < 1000 ? 28 : 36,
            onOpen: _open,
          ),
        ),
      ),
    );
    final stage = Expanded(
      flex: 54,
      child: ProjectStage(project: widget.project, hovering: _hovering),
    );

    return SizedBox(
      height: _height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: widget.index.isEven ? [story, stage] : [stage, story],
      ),
    );
  }

  Widget _stacked(double width) {
    final stageHeight =
        widget.project.screenStyle == ScreenStyle.window
            ? width * 0.62
            : width * 0.66;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
          child: _Story(
            project: widget.project,
            index: widget.index,
            titleSize: 26,
            onOpen: _open,
          ),
        ),
        SizedBox(
          height: stageHeight,
          child: ProjectStage(project: widget.project, hovering: _hovering),
        ),
      ],
    );
  }
}

// --------------------- Story ---------------------

class _Story extends StatelessWidget {
  final ProjectItem project;
  final int index;
  final double titleSize;
  final VoidCallback onOpen;

  const _Story({
    required this.project,
    required this.index,
    required this.titleSize,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppPalette.of(context).accent(project.cover.accent);
    final tagline = project.taglineOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _StatusLine(project: project, index: index),
        const SizedBox(height: AppSizes.lg),
        Text(
          project.nameOf(context),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppPalette.of(context).textPrimary,
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
        ),
        if (tagline != null) ...[
          const SizedBox(height: AppSizes.xs),
          Text(
            tagline,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: accent,
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ],
        const SizedBox(height: 14),
        Text(
          project.shortDescription.t(context),
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppPalette.of(context).body,
            fontSize: 14,
            height: 1.65,
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        // One line of features. Any that do not fit are left out.
        SizedBox(
          height: 30,
          child: ClipRect(
            child: Wrap(
              spacing: AppSizes.sm,
              runSpacing: AppSizes.xl,
              children: [
                for (final feature in project.cover.features.take(4))
                  _FeatureChip(feature: feature, accent: accent),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSizes.xl),
        Wrap(
          spacing: AppSizes.sm,
          runSpacing: AppSizes.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            AppButton(
              label: Tr.k(context, 'projects.open'),
              icon: Icons.open_in_full_rounded,
              onPressed: onOpen,
            ),
            for (final url in project.links) _LinkIcon(url: url),
          ],
        ),
      ],
    );
  }
}

class _StatusLine extends StatelessWidget {
  final ProjectItem project;
  final int index;

  const _StatusLine({required this.project, required this.index});

  @override
  Widget build(BuildContext context) {
    final accent = AppPalette.of(context).accent(project.cover.accent);

    return Row(
      children: [
        Text(
          '${index + 1}'.padLeft(2, '0'),
          style: TextStyle(
            color: accent,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Container(width: 32, height: 1, color: accent.withValues(alpha: 0.5)),
        const SizedBox(width: AppSizes.md),
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: project.statusColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSizes.sm),
        Flexible(
          child: Text(
            project.statusLabel.t(context),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppPalette.of(context).textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final ProjectFeature feature;
  final Color accent;

  const _FeatureChip({required this.feature, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md - 2),
      decoration: BoxDecoration(
        color: AppPalette.of(context).inset,
        borderRadius: BorderRadius.circular(AppSizes.radiusSm),
        border: Border.all(color: AppPalette.of(context).hairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(feature.icon, size: 13, color: accent),
          const SizedBox(width: AppSizes.xs + 2),
          Text(
            feature.label.t(context),
            style: TextStyle(
              color: AppPalette.of(context).textSecondary,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _LinkIcon extends StatelessWidget {
  final String url;

  const _LinkIcon({required this.url});

  @override
  Widget build(BuildContext context) {
    final kind = ProjectLinkKindX.fromUrl(url);

    return Tooltip(
      message: Tr.k(context, kind.labelKey),
      child: Material(
        color: AppPalette.of(context).inset,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          side: BorderSide(color: AppPalette.of(context).cardBorderStrong),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => openUrl(url, context: context),
          child: SizedBox(
            width: AppSizes.iconButtonSize,
            height: AppSizes.iconButtonSize,
            child: Icon(
              projectLinkIcons[kind],
              size: 19,
              color: AppPalette.of(context).textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
