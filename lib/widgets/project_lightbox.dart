import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_links.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/core/services/page_params.dart';
import 'package:mostafa_badr_portfolio/core/utils/responsive.dart';
import 'package:mostafa_badr_portfolio/core/utils/url_launcher_service.dart';
import 'package:mostafa_badr_portfolio/data/projects_data.dart';
import 'package:mostafa_badr_portfolio/models/project_item.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/widgets/common/app_button.dart';
import 'package:mostafa_badr_portfolio/widgets/common/keyboard_activate.dart';
import 'package:mostafa_badr_portfolio/widgets/common/square_icon_button.dart';
import 'package:mostafa_badr_portfolio/widgets/project_stage.dart';
import 'package:mostafa_badr_portfolio/widgets/screen_viewer.dart';

/// The dialog's own colours in each theme.
Color _surfaceOf(BuildContext context) =>
    isLightMode(context) ? Colors.white : const Color(0xFF0B1022);
Color _bodyTextOf(BuildContext context) => isLightMode(context)
    ? AppPalette.of(context).textSecondary
    : const Color(0xFFC3CCDA);
Color _faintTextOf(BuildContext context) => isLightMode(context)
    ? AppPalette.of(context).textMuted
    : const Color(0xFF8A95A9);
Color _ruleOf(BuildContext context, double alpha) => isLightMode(context)
    ? AppPalette.of(context).hairline
    : Colors.white.withValues(alpha: alpha);

/// One project, opened: what it is and where to get it at the top, then the
/// story, then every screen. The visitor can walk through all the projects
/// without closing it.
class ProjectLightboxDialog extends StatefulWidget {
  final ProjectItem project;

  const ProjectLightboxDialog({required this.project, super.key});

  /// Opens [project], and keeps the open project in the address bar so the
  /// page can be shared as it stands.
  static Future<void> show(BuildContext context, ProjectItem project) async {
    PageParams.write(PageParams.project, project.slug);
    await showDialog<void>(
      context: context,
      barrierColor: isLightMode(context)
          ? const Color(0x990F172A)
          : const Color(0xE6030510),
      builder: (_) => ProjectLightboxDialog(project: project),
    );
    PageParams.write(PageParams.project, null);
  }

  @override
  State<ProjectLightboxDialog> createState() => _ProjectLightboxDialogState();
}

class _ProjectLightboxDialogState extends State<ProjectLightboxDialog> {
  late int _index = projectsData.indexOf(widget.project);

  void _step(int by) {
    final count = projectsData.length;
    setState(() => _index = (_index + by + count) % count);
    PageParams.write(PageParams.project, projectsData[_index].slug);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final project = projectsData[_index];
    final next = projectsData[(_index + 1) % projectsData.length];
    final radius = isMobile ? 0.0 : AppSizes.radiusXxl;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: isMobile
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(
              horizontal: AppSizes.xxxl,
              vertical: AppSizes.xxl,
            ),
      child: Container(
        width: AppSizes.dialogMaxWidthDesktop,
        height: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: _surfaceOf(context),
          borderRadius: BorderRadius.circular(radius),
          border: isMobile
              ? null
              : Border.all(color: _ruleOf(context, 0.12)),
        ),
        child: Column(
          children: [
            _TopStrip(
              index: _index,
              accent: project.cover.accent,
              onPrevious: () => _step(-1),
              onNext: () => _step(1),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                child: _CaseBody(
                  key: ValueKey(project.slug),
                  project: project,
                  next: next,
                  onNext: () => _step(1),
                ),
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 220.ms).slideY(
            begin: 0.02,
            end: 0,
            duration: 260.ms,
            curve: Curves.easeOutCubic,
          ),
    );
  }
}

/// Stays put while the case scrolls, so closing is always one click away.
class _TopStrip extends StatelessWidget {
  final int index;
  final Color accent;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const _TopStrip({
    required this.index,
    required this.accent,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: _ruleOf(context, 0.08)),
        ),
      ),
      child: Row(
        children: [
          Text(
            '${index + 1}'.padLeft(2, '0'),
            style: TextStyle(
              color: AppPalette.of(context).accent(accent),
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: AppSizes.xs + 2),
          Text(
            '/ ${projectsData.length}',
            style: TextStyle(color: _faintTextOf(context), fontSize: 13),
          ),
          const Spacer(),
          SquareIconButton(
            icon: Icons.chevron_left_rounded,
            tooltip: Tr.k(context, 'projects.previous'),
            onTap: onPrevious,
          ),
          const SizedBox(width: AppSizes.sm),
          SquareIconButton(
            icon: Icons.chevron_right_rounded,
            tooltip: Tr.k(context, 'projects.next'),
            onTap: onNext,
          ),
          const SizedBox(width: AppSizes.xl),
          SquareIconButton(
            icon: Icons.close_rounded,
            tooltip: Tr.k(context, 'common.close'),
            onTap: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

// --------------------- The case ---------------------

class _CaseBody extends StatelessWidget {
  final ProjectItem project;
  final ProjectItem next;
  final VoidCallback onNext;

  const _CaseBody({
    required this.project,
    required this.next,
    required this.onNext,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 760;
        final gutter = wide ? 44.0 : AppSizes.xl;
        final gap = SizedBox(height: wide ? 40 : 32);

        final overview = _Block(
          title: Tr.k(context, 'projects.challenge'),
          child: Text(
            project.shortDescription.t(context),
            style: TextStyle(
              color: _bodyTextOf(context),
              fontSize: 14.5,
              height: 1.75,
            ),
          ),
        );
        final stack = _Block(
          title: Tr.k(context, 'projects.techStack'),
          child: Wrap(
            spacing: AppSizes.sm,
            runSpacing: AppSizes.sm,
            children: [for (final tech in project.techs) _TechChip(tech)],
          ),
        );

        return SingleChildScrollView(
          primary: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Hero(project: project, wide: wide, gutter: gutter),
              gap,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: gutter),
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 62, child: overview),
                          SizedBox(width: gutter),
                          Expanded(flex: 38, child: stack),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [overview, gap, stack],
                      ),
              ),
              if (project.impactHighlights.isNotEmpty) ...[
                gap,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: gutter),
                  child: _Highlights(project: project, wide: wide),
                ),
              ],
              gap,
              _Gallery(project: project, wide: wide, gutter: gutter),
              const SizedBox(height: 40),
              _NextProject(project: next, gutter: gutter, onTap: onNext),
            ],
          ),
        );
      },
    );
  }
}

class _Block extends StatelessWidget {
  final String title;
  final Widget child;

  const _Block({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: _blockTitleOf(context)),
        const SizedBox(height: 14),
        child,
      ],
    );
  }
}

TextStyle _blockTitleOf(BuildContext context) => TextStyle(
      color: AppPalette.of(context).textPrimary,
      fontSize: 19,
      fontWeight: FontWeight.w800,
      height: 1.3,
    );

class _TechChip extends StatelessWidget {
  final String label;

  const _TechChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: 7),
      decoration: BoxDecoration(
        color: AppPalette.of(context).inset,
        borderRadius: BorderRadius.circular(AppSizes.radiusSm),
        border: Border.all(color: _ruleOf(context, 0.13)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: AppPalette.of(context).textSecondary,
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Name, status and links beside the app itself. Everything a visitor in a
/// hurry needs, before any scrolling.
class _Hero extends StatelessWidget {
  final ProjectItem project;
  final bool wide;
  final double gutter;

  const _Hero({
    required this.project,
    required this.wide,
    required this.gutter,
  });

  @override
  Widget build(BuildContext context) {
    final intro = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: gutter,
        vertical: wide ? AppSizes.xxl : 28,
      ),
      child: _Intro(project: project, titleSize: wide ? 40 : 28),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            isLightMode(context)
                ? const Color(0xFFEEF3FB)
                : const Color(0xFF0F1833),
            _surfaceOf(context),
          ],
        ),
      ),
      child: wide
          ? SizedBox(
              height: 400,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: intro,
                    ),
                  ),
                  Expanded(child: ProjectStage(project: project)),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                intro,
                AspectRatio(
                  aspectRatio: 1.5,
                  child: ProjectStage(project: project),
                ),
              ],
            ),
    );
  }
}

class _Intro extends StatelessWidget {
  final ProjectItem project;
  final double titleSize;

  const _Intro({required this.project, required this.titleSize});

  @override
  Widget build(BuildContext context) {
    final tagline = project.taglineOf(context);
    final links = project.links;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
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
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          project.nameOf(context),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppPalette.of(context).textPrimary,
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
        ),
        if (tagline != null) ...[
          const SizedBox(height: AppSizes.xs + 2),
          Text(
            tagline,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppPalette.of(context).accent(project.cover.accent),
              fontSize: 16.5,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ],
        const SizedBox(height: AppSizes.xxl),
        if (links.isEmpty) ...[
          Text(
            Tr.k(context, 'projects.onRequest'),
            style: TextStyle(
              color: _bodyTextOf(context),
              fontSize: 13.5,
              height: 1.6,
            ),
          ),
          const SizedBox(height: AppSizes.lg),
        ],
        Wrap(
          spacing: AppSizes.md - 2,
          runSpacing: AppSizes.md - 2,
          children: [
            for (var i = 0; i < links.length; i++)
              _ProjectLinkButton(
                url: links[i],
                variant: i == 0
                    ? AppButtonVariant.primary
                    : AppButtonVariant.secondary,
              ),
            _CopyLinkButton(slug: project.slug),
          ],
        ),
      ],
    );
  }
}

/// Icon for each kind of project link.
const Map<ProjectLinkKind, IconData> projectLinkIcons = {
  ProjectLinkKind.playStore: Icons.shop_outlined,
  ProjectLinkKind.appStore: Icons.apple,
  ProjectLinkKind.website: Icons.language_rounded,
  ProjectLinkKind.repository: Icons.code,
  ProjectLinkKind.apkDownload: Icons.download_rounded,
};

class _ProjectLinkButton extends StatelessWidget {
  final String url;
  final AppButtonVariant variant;

  const _ProjectLinkButton({required this.url, required this.variant});

  @override
  Widget build(BuildContext context) {
    final kind = ProjectLinkKindX.fromUrl(url);
    return AppButton(
      label: Tr.k(context, kind.labelKey),
      icon: projectLinkIcons[kind],
      variant: variant,
      followsTheme: true,
      onPressed: () => openUrl(url, context: context),
    );
  }
}

/// Copies a link that opens this project directly, and says so on the button.
class _CopyLinkButton extends StatefulWidget {
  final String slug;

  const _CopyLinkButton({required this.slug});

  @override
  State<_CopyLinkButton> createState() => _CopyLinkButtonState();
}

class _CopyLinkButtonState extends State<_CopyLinkButton> {
  bool _copied = false;

  Future<void> _copy() async {
    final lang = isArabic(context) ? '&${PageParams.lang}=ar' : '';
    await Clipboard.setData(
      ClipboardData(
        text: '${AppLinks.siteUrl}/'
            '?${PageParams.project}=${widget.slug}$lang',
      ),
    );
    if (mounted) setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: Tr.k(
        context,
        _copied ? 'projects.linkCopied' : 'projects.copyLink',
      ),
      icon: _copied ? Icons.check_rounded : Icons.link_rounded,
      variant: AppButtonVariant.accent,
      onPressed: _copy,
    );
  }
}

// --------------------- Highlights ---------------------

class _Highlights extends StatelessWidget {
  final ProjectItem project;
  final bool wide;

  const _Highlights({required this.project, required this.wide});

  @override
  Widget build(BuildContext context) {
    final items = project.impactHighlights;
    final cards = [
      for (var i = 0; i < items.length; i++)
        _Highlight(
          number: i + 1,
          text: items[i].t(context),
          accent: project.cover.accent,
        ),
    ];

    final columns = wide ? 2 : 1;
    final rows = <Widget>[
      for (var i = 0; i < cards.length; i += columns) ...[
        if (i > 0) const SizedBox(height: AppSizes.xxl),
        if (columns == 1)
          cards[i]
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: cards[i]),
              const SizedBox(width: 32),
              Expanded(
                child: i + 1 < cards.length
                    ? cards[i + 1]
                    : const SizedBox.shrink(),
              ),
            ],
          ),
      ],
    ];

    return _Block(
      title: Tr.k(context, 'projects.solution'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rows,
      ),
    );
  }
}

class _Highlight extends StatelessWidget {
  final int number;
  final String text;
  final Color accent;

  const _Highlight({
    required this.number,
    required this.text,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    // "Heading — detail" reads as a heading and its detail.
    final dash = text.indexOf(' — ');
    final heading = dash < 0 ? null : text.substring(0, dash);
    final detail = dash < 0 ? text : text.substring(dash + 3);

    return Container(
      padding: const EdgeInsets.only(top: AppSizes.lg),
      decoration: BoxDecoration(
        // A rule on top instead of a box, so neighbours of different lengths
        // still line up.
        border: Border(
          top: BorderSide(color: _ruleOf(context, 0.12)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$number'.padLeft(2, '0'),
            style: TextStyle(
              color: AppPalette.of(context).accent(accent),
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          if (heading != null) ...[
            Text(
              heading,
              style: TextStyle(
                color: AppPalette.of(context).textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: AppSizes.xs + 2),
          ],
          Text(
            _capitalised(detail),
            style: TextStyle(
              color: heading == null || isLightMode(context)
                  ? _bodyTextOf(context)
                  : const Color(0xFFA9B4C6),
              fontSize: 13.5,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }

  static String _capitalised(String text) =>
      text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
}

// --------------------- Gallery ---------------------

/// Every screen side by side. A tap opens one at full size.
class _Gallery extends StatefulWidget {
  final ProjectItem project;
  final bool wide;
  final double gutter;

  const _Gallery({
    required this.project,
    required this.wide,
    required this.gutter,
  });

  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  static const double _spacing = 22;

  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _scroll(double by) {
    if (!_controller.hasClients) return;
    _controller.animateTo(
      (_controller.offset + by)
          .clamp(0.0, _controller.position.maxScrollExtent),
      duration: AppDurations.scrollTo,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.project.screenStyle;
    final screens = widget.project.screens;
    final width = style == ScreenStyle.window
        ? (widget.wide ? 480.0 : 280.0)
        : (widget.wide ? 200.0 : 160.0);
    final height = width * ScreenFrame.heightFactor(style);

    return LayoutBuilder(
      builder: (context, constraints) {
        final total = screens.length * (width + _spacing) - _spacing;
        final scrolls = total > constraints.maxWidth - widget.gutter * 2;
        final page = constraints.maxWidth * 0.7;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: widget.gutter),
              child: SizedBox(
                height: 40,
                child: Row(
                  children: [
                    Text(Tr.k(context, 'projects.screens'), style: _blockTitleOf(context)),
                    const SizedBox(width: AppSizes.sm),
                    Text(
                      '${screens.length}',
                      style: _blockTitleOf(context).copyWith(
                        color: _faintTextOf(context),
                      ),
                    ),
                    const Spacer(),
                    if (scrolls) ...[
                      SquareIconButton(
                        icon: Icons.chevron_left_rounded,
                        tooltip: Tr.k(context, 'projects.previousImage'),
                        onTap: () => _scroll(-page),
                      ),
                      const SizedBox(width: AppSizes.sm),
                      SquareIconButton(
                        icon: Icons.chevron_right_rounded,
                        tooltip: Tr.k(context, 'projects.nextImage'),
                        onTap: () => _scroll(page),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.md),
            SizedBox(
              height: height,
              child: ListView.separated(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                padding: EdgeInsets.symmetric(horizontal: widget.gutter),
                itemCount: screens.length,
                separatorBuilder: (_, _) => const SizedBox(width: _spacing),
                itemBuilder: (context, index) => MouseRegion(
                  cursor: SystemMouseCursors.zoomIn,
                  child: KeyboardActivate(
                    onActivate: () => ScreenViewer.show(context, screens, index),
                    radius: width * 0.13,
                    child: GestureDetector(
                      onTap: () => ScreenViewer.show(context, screens, index),
                      child: SizedBox(
                        width: width,
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: ScreenFrame(
                            path: screens[index],
                            width: width,
                            style: style,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// --------------------- Next project ---------------------

class _NextProject extends StatelessWidget {
  final ProjectItem project;
  final double gutter;
  final VoidCallback onTap;

  const _NextProject({
    required this.project,
    required this.gutter,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isLightMode(context)
          ? AppPalette.of(context).inset
          : Colors.white.withValues(alpha: 0.03),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: gutter, vertical: 26),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: _ruleOf(context, 0.08)),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Tr.k(context, 'projects.next'),
                      style: TextStyle(color: _faintTextOf(context), fontSize: 12.5),
                    ),
                    const SizedBox(height: AppSizes.xs),
                    Text(
                      project.nameOf(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppPalette.of(context).textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_rounded,
                size: 24,
                color: AppPalette.of(context).accent(project.cover.accent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
