import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/core/services/page_params.dart';
import 'package:mostafa_badr_portfolio/core/services/page_ready.dart';
import 'package:mostafa_badr_portfolio/core/utils/responsive.dart';
import 'package:mostafa_badr_portfolio/sections/about_section.dart';
import 'package:mostafa_badr_portfolio/sections/contact_section.dart';
import 'package:mostafa_badr_portfolio/sections/courses_section.dart';
import 'package:mostafa_badr_portfolio/sections/footer_section.dart';
import 'package:mostafa_badr_portfolio/sections/hero_section.dart';
import 'package:mostafa_badr_portfolio/sections/pre_footer_cta.dart';
import 'package:mostafa_badr_portfolio/sections/process_section.dart';
import 'package:mostafa_badr_portfolio/sections/projects_section.dart';
import 'package:mostafa_badr_portfolio/sections/skills_section.dart';
import 'package:mostafa_badr_portfolio/sections/work_experience_section.dart';
import 'package:mostafa_badr_portfolio/data/projects_data.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/utils/scroll_notifier.dart';
import 'package:mostafa_badr_portfolio/widgets/animated_background.dart';
import 'package:mostafa_badr_portfolio/widgets/animated_section.dart';
import 'package:mostafa_badr_portfolio/widgets/command_palette.dart';
import 'package:mostafa_badr_portfolio/widgets/project_lightbox.dart';
import 'package:mostafa_badr_portfolio/widgets/top_bar.dart';

/// Scroll offset past which the sticky navigation slides in.
const _stickyNavThreshold = 160.0;

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _scrollController = ScrollController();

  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _contactKey = GlobalKey();

  late final List<SectionTarget> _sectionTargets = [
    SectionTarget(labelKey: 'nav.home', key: _heroKey),
    SectionTarget(labelKey: 'nav.about', key: _aboutKey),
    SectionTarget(labelKey: 'nav.projects', key: _projectsKey),
    SectionTarget(labelKey: 'nav.experience', key: _experienceKey),
    SectionTarget(labelKey: 'nav.skills', key: _skillsKey),
    SectionTarget(labelKey: 'nav.contact', key: _contactKey),
  ];

  /// Built once: a scroll tick then rebuilds only the chrome around it.
  late final Widget _page = _PageScrollView(
    controller: _scrollController,
    sectionTargets: _sectionTargets,
    heroKey: _heroKey,
    aboutKey: _aboutKey,
    skillsKey: _skillsKey,
    experienceKey: _experienceKey,
    projectsKey: _projectsKey,
    contactKey: _contactKey,
  );

  double _scrollProgress = 0;
  bool _showStickyNav = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      PageReady.announce(context);
      _openLinkedProject();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  /// Opens the project named in the link, e.g. `?project=saqqar`.
  void _openLinkedProject() {
    final slug = PageParams.read(PageParams.project);
    if (slug == null || !mounted) return;
    for (final project in projectsData) {
      if (project.slug == slug) {
        ProjectLightboxDialog.show(context, project);
        return;
      }
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final max = position.maxScrollExtent;
    final current = position.pixels;

    AppScroll.offset.value = current;

    final progress = max <= 0 ? 0.0 : (current / max).clamp(0.0, 1.0);
    final showSticky = current > _stickyNavThreshold;

    if (progress != _scrollProgress ||
        showSticky != _showStickyNav) {
      setState(() {
        _scrollProgress = progress;
        _showStickyNav = showSticky;
      });
    }
  }

  Future<void> _scrollToTop() => _scrollController.animateTo(
        0,
        duration: AppDurations.scrollTo,
        curve: Curves.easeInOutCubic,
      );

  Future<void> _scrollToSection(String labelKey) async {
    final target = _sectionTargets.firstWhere(
      (t) => t.labelKey == labelKey,
      orElse: () => _sectionTargets.first,
    );
    await scrollToTarget(target.key);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CommandPaletteHost(
        onNavigate: _scrollToSection,
        onToggleTheme: AppThemeController.toggle,
        onToggleLocale: AppLocaleController.toggle,
        child: Stack(
          children: [
            const AnimatedBackground(),
            _page,
            AnimatedPositioned(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              top: _showStickyNav ? 0 : -64,
              left: 0,
              right: 0,
              child: StickyNav(
                targets: _sectionTargets,
                visible: _showStickyNav,
                onHome: _scrollToTop,
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _ReadingProgressBar(progress: _scrollProgress),
            ),
          ],
        ),
      ),
    );
  }
}

/// The page itself. Split out of [PortfolioHome.build] so a scroll tick
/// rebuilds only the chrome that depends on offset, the progress bar and the
/// sticky navigation, and leaves this subtree alone.
class _PageScrollView extends StatelessWidget {
  final ScrollController controller;
  final List<SectionTarget> sectionTargets;
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey skillsKey;
  final GlobalKey experienceKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  const _PageScrollView({
    required this.controller,
    required this.sectionTargets,
    required this.heroKey,
    required this.aboutKey,
    required this.skillsKey,
    required this.experienceKey,
    required this.projectsKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: const ScrollBehavior().copyWith(scrollbars: false),
      child: Scrollbar(
        controller: controller,
        thumbVisibility: !context.isMobile,
        trackVisibility: !context.isMobile,
        interactive: !context.isMobile,
        thickness: context.isMobile ? 3 : 10,
        radius: const Radius.circular(AppSizes.radiusSm),
        child: SingleChildScrollView(
          controller: controller,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Edge to edge; everything below it keeps the page gutter.
              KeyedSubtree(
                key: heroKey,
                child: HeroSection(
                  topBar: TopBar(sectionTargets: sectionTargets),
                  onViewProjects: () => scrollToTarget(projectsKey),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.pageGutter),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _SectionGap(),
                    AnimatedSection(key: aboutKey, child: const AboutSection()),
                    const _SectionGap(),
                    AnimatedSection(
                      key: projectsKey,
                      child: const ProjectsSection(),
                    ),
                    const _SectionGap(),
                    const AnimatedSection(child: PreFooterCta()),
                    const _SectionGap(),
                    AnimatedSection(
                      key: experienceKey,
                      child: const WorkExperienceSection(),
                    ),
                    const _SectionGap(),
                    AnimatedSection(key: skillsKey, child: const SkillsSection()),
                    const _SectionGap(),
                    const AnimatedSection(child: ProcessSection()),
                    const _SectionGap(),
                    const AnimatedSection(child: LearningSection()),
                    const _SectionGap(),
                    AnimatedSection(key: contactKey, child: const ContactSection()),
                    const SizedBox(height: 40),
                    const AnimatedSection(child: FooterSection()),
                    const SizedBox(height: 28),
                    const _Copyright(),
                    const SizedBox(height: AppSizes.xxl),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionGap extends StatelessWidget {
  const _SectionGap();

  @override
  Widget build(BuildContext context) => SizedBox(
        height:
            context.isMobile ? AppSizes.sectionGapMobile : AppSizes.sectionGap,
      );
}

class _Copyright extends StatelessWidget {
  const _Copyright();

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    final owner = Tr.k(context, 'footer.ownerName');
    final suffix = Tr.k(context, 'footer.copyright');

    return Center(
      child: Text(
        '© $year $owner — $suffix',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.grey[500],
          fontSize: 12,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _ReadingProgressBar extends StatelessWidget {
  final double progress;
  const _ReadingProgressBar({required this.progress});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        height: 3,
        child: Stack(
          children: [
            ColoredBox(color: Colors.white.withValues(alpha: 0.04)),
            FractionallySizedBox(
              widthFactor: progress,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: AppColors.brandSweepWide,
                  ),
                  boxShadow: [
                    BoxShadow(color: Color(0x6640C4FF), blurRadius: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
