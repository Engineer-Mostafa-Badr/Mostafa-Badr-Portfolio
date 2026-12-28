import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/core/utils/responsive.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/widgets/common/resting_motion.dart';
import 'package:mostafa_badr_portfolio/widgets/glass_card.dart';
import 'package:mostafa_badr_portfolio/widgets/section_header.dart';

class WorkExperienceSection extends StatelessWidget {
  const WorkExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = deviceTypeFromWidth(width) == DeviceType.mobile;
    final entries = _experienceEntries;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: Tr.k(context, 'experience.title'),
          subtitle: Tr.k(context, 'experience.subtitle'),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 0 : 4),
          child: Column(
            children: List.generate(entries.length, (i) {
              return _TimelineEntry(
                entry: entries[i],
                isFirst: i == 0,
                isLast: i == entries.length - 1,
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _ExperienceEntry {
  final L18n position;
  final L18n company;
  final L18n location;
  final L18n date;
  final L18n? duration;
  final L18n description;
  final List<String> technologies;
  final List<L18n> highlights;
  final Color accent;
  final bool isCurrent;

  /// Start of an ongoing role. When set, the duration pill is computed from the
  /// current date so it never goes stale; [duration] is only the fallback.
  final int? startYear;
  final int? startMonth;

  const _ExperienceEntry({
    required this.position,
    required this.company,
    required this.location,
    required this.date,
    required this.description,
    this.duration,
    this.highlights = const [],
    this.technologies = const [],
    this.accent = const Color(0xFF40C4FF),
    this.isCurrent = false,
    this.startYear,
    this.startMonth,
  });

  L18n? get tenure {
    final year = startYear;
    final month = startMonth;
    if (year == null || month == null) return duration;
    final now = DateTime.now();
    // Counts the first and the current month, the way LinkedIn does.
    return _tenureLabel((now.year - year) * 12 + (now.month - month) + 1);
  }
}

/// "6 mos" / "1 yr 2 mos" in English, with Arabic dual/plural agreement.
L18n _tenureLabel(int totalMonths) {
  final months = totalMonths < 1 ? 1 : totalMonths;
  final years = months ~/ 12;
  final rem = months % 12;

  String arMonths(int n) {
    if (n == 1) return 'شهر';
    if (n == 2) return 'شهران';
    return n <= 10 ? '$n أشهر' : '$n شهرًا';
  }

  String arYears(int n) {
    if (n == 1) return 'سنة';
    if (n == 2) return 'سنتان';
    return n <= 10 ? '$n سنوات' : '$n سنة';
  }

  if (years == 0) {
    return L18n(months == 1 ? '1 mo' : '$months mos', arMonths(months));
  }
  if (rem == 0) {
    return L18n(years == 1 ? '1 yr' : '$years yrs', arYears(years));
  }
  return L18n(
    '${years == 1 ? '1 yr' : '$years yrs'} ${rem == 1 ? '1 mo' : '$rem mos'}',
    '${arYears(years)} و${arMonths(rem)}',
  );
}

const _experienceEntries = <_ExperienceEntry>[
  _ExperienceEntry(
    position: L18n('Flutter Developer', 'مطور Flutter'),
    company: L18n(
      'Digital Harbor — Golden Odoo Partner',
      'Digital Harbor — الشريك الذهبي لـ Odoo',
    ),
    location: L18n('Riyadh, Saudi Arabia', 'الرياض، السعودية'),
    date: L18n(
      'Apr 2026 – Present · Remote',
      'أبريل 2026 – حتى الآن · عن بُعد',
    ),
    duration: L18n('6 mos', '6 أشهر'),
    startYear: 2026,
    startMonth: 4,
    accent: Color(0xFF22D3EE),
    isCurrent: true,
    description: L18n(
      'Flutter developer in the Odoo Apps team — building production-grade mobile companions to Odoo 18/19 ERP for enterprise clients. Owning mobile-side delivery across high-profile bilingual apps with Clean Architecture, Bloc/Cubit, and tight backend integration over REST + JSON-RPC.',
      'مطور Flutter في فريق تطبيقات Odoo، أبني تطبيقات موبايل مكمّلة لأنظمة Odoo 18/19 لعملاء من الشركات الكبرى. مسؤول عن تسليم جانب الموبايل في تطبيقات بالعربية والإنجليزية، باستخدام Clean Architecture وBloc/Cubit وتكامل مع الخوادم عبر REST وJSON-RPC.',
    ),
    highlights: [
      L18n(
        'Shipped Al Rajhi Hajj to Apple App Store + Google Play — bilingual Hajj services platform with pilgrim + supervisor roles, integrated with Odoo ERP via REST APIs.',
        'أطلقت تطبيق الراجحي للحج على App Store وGoogle Play — منصة حج بالعربية والإنجليزية بدورين للحجاج والمشرفين، متكاملة مع Odoo ERP عبر REST APIs.',
      ),
      L18n(
        'Built Saqqar mobile — AI agent that operates Odoo via natural language; voice input, share-intent from WhatsApp/Photos/Files, a credentials vault, Business Pulse cards, and inline approvals that also work from Apple Watch.',
        'بنيت تطبيق صقّار — وكيل ذكاء اصطناعي يشغّل Odoo باللغة الطبيعية، مع إدخال صوتي، واستقبال الملفات من واتساب والصور، وخزنة بيانات اعتماد، وبطاقات Business Pulse، وموافقات تعمل أيضًا من Apple Watch.',
      ),
      L18n(
        'Delivered Field Visits — GPS-verified visit management with route capture, an approval workflow with push notifications, an offline action queue, and a manager dashboard.',
        'سلّمت تطبيق الزيارات الميدانية — زيارات موثّقة بالموقع مع تسجيل المسار، ودورة اعتماد بإشعارات فورية، وإجراءات تعمل دون إنترنت، ولوحة للمدير.',
      ),
      L18n(
        'Architected the HR employee self-service app — dashboard, location-aware attendance, leave balances and requests, payroll and approvals on Odoo 18 over JSON-RPC; Clean Architecture with Bloc/Cubit.',
        'صمّمت معمارية تطبيق HR للخدمة الذاتية للموظفين — لوحة رئيسية، وحضور بالموقع، وأرصدة الإجازات وطلباتها، والرواتب والموافقات على Odoo 18 عبر JSON-RPC، باستخدام Clean Architecture وBloc/Cubit.',
      ),
      L18n(
        'Shipped DH Sprints and Sijil IT — Odoo clients that talk straight to the customer server (JSON-RPC / XML-RPC) with no middleware: tasks and timesheets in one, IT asset scanning, handover and audit in the other.',
        'أطلقت DH Sprints وSijil IT — تطبيقان يتصلان مباشرة بخادم Odoo الخاص بالعميل دون وسيط: الأول للمهام وسجلات الوقت، والثاني لمسح الأصول التقنية وتسليمها وجردها.',
      ),
      L18n(
        'Standardized observability across the team — Sentry crash reporting with environmental noise filtering, dart-defined DSN, R8/ProGuard obfuscation, and auto-uploaded debug symbols.',
        'وحّدت متابعة الأخطاء في الفريق — Sentry مع استبعاد التنبيهات غير المهمة، وحماية الكود بـ R8/ProGuard، ورفع تلقائي لرموز التصحيح مع كل إصدار.',
      ),
      L18n(
        'Strict bilingual delivery — Arabic-first RTL with Cairo typography, full direction flip, and zero leaked strings between locales across every shipped app.',
        'جودة كاملة باللغتين — العربية أولًا بخط Cairo وانعكاس كامل للاتجاه، دون اختلاط النصوص بين اللغتين في أي تطبيق أطلقته.',
      ),
    ],
    technologies: [
      'Flutter 3.35',
      'Bloc / Cubit',
      'Clean Architecture',
      'Odoo 18/19',
      'Dio + REST + JSON-RPC',
      'go_router',
      'get_it',
      'Sentry',
    ],
  ),
  _ExperienceEntry(
    position: L18n('Flutter Developer', 'مطور Flutter'),
    company: L18n(
      'New Touch for Business Solutions',
      'نيو تاتش لحلول الأعمال',
    ),
    location: L18n('Riyadh, Saudi Arabia', 'الرياض، السعودية'),
    date: L18n(
      'Jun 2025 – Jan 2026 · Remote',
      'يونيو 2025 – يناير 2026 · عن بُعد',
    ),
    duration: L18n('8 mos', '8 أشهر'),
    accent: Color(0xFFFFD700),
    description: L18n(
      'Contributed to a real estate mobile app (buying, selling, and renting properties) built with Flutter — focusing on multi-role onboarding, financing flows, and real-time updates.',
      'ساهمت في تطبيق عقاري (بيع وشراء وتأجير) مبني بـ Flutter، مع التركيز على التسجيل متعدد الأدوار ورحلات التمويل والتحديثات الفورية.',
    ),
    highlights: [
      L18n(
        'Shipped OTP & multi-role onboarding for clients, owners, and agents.',
        'سلّمت الدخول برمز OTP والتسجيل متعدد الأدوار للعملاء والملاك والوكلاء.',
      ),
      L18n(
        'Built financing flow with bank selection and role-based dashboards.',
        'بنيت رحلة تمويل مع اختيار البنك ولوحات حسب الدور.',
      ),
      L18n(
        'Wired push notifications and property filtering with minimal performance overhead.',
        'أضفت الإشعارات الفورية وتصفية العقارات بأقل تأثير على الأداء.',
      ),
    ],
    technologies: ['Flutter', 'Laravel', 'Firebase'],
  ),
  _ExperienceEntry(
    position: L18n('Flutter Developer', 'مطور Flutter'),
    company: L18n('Green Line Company', 'شركة جرين لاين'),
    location: L18n('Cairo, Egypt', 'القاهرة، مصر'),
    date: L18n(
      'Mar 2024 – May 2025 · Remote',
      'مارس 2024 – مايو 2025 · عن بُعد',
    ),
    duration: L18n('1 yr 3 mos', 'سنة و3 أشهر'),
    accent: Color(0xFF40C4FF),
    description: L18n(
      'Worked across production apps in a fast-paced team: real estate, car maintenance, and e-commerce. Focused on scalable architecture, clean UI, and reliable backend integration.',
      'عملت على عدة تطبيقات في فريق سريع الإيقاع: عقارات وصيانة سيارات وتجارة إلكترونية. ركّزت على معمارية قابلة للتوسع وواجهات نظيفة وتكامل موثوق مع الخوادم.',
    ),
    highlights: [
      L18n(
        'Delivered three customer-facing apps within tight release cycles.',
        'سلّمت ثلاثة تطبيقات للعملاء ضمن مواعيد إصدار ضيقة.',
      ),
      L18n(
        'Crafted reusable onboarding + OTP stacks so new flows could ship in days.',
        'بنيت مكونات تسجيل ودخول برمز OTP قابلة لإعادة الاستخدام، لتُطلق المسارات الجديدة في أيام.',
      ),
      L18n(
        'Integrated Stripe and PayMob payments into an e-commerce checkout.',
        'أضفت الدفع عبر Stripe وPayMob إلى تطبيق تجارة إلكترونية.',
      ),
    ],
    technologies: ['Flutter', 'Laravel', 'Node.js'],
  ),
];

class _TimelineEntry extends StatelessWidget {
  final _ExperienceEntry entry;
  final bool isFirst;
  final bool isLast;

  const _TimelineEntry({
    required this.entry,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = deviceTypeFromWidth(width) == DeviceType.mobile;
    final railWidth = isMobile ? 32.0 : 56.0;

    // The rail is stretched by the card rather than measured beside it, so the
    // card always gets exactly the height its content needs.
    return Stack(
      children: [
        // Timeline rail (vertical line + node)
        PositionedDirectional(
          start: 0,
          top: 0,
          bottom: 0,
          width: railWidth,
          child: _TimelineRail(
            accent: entry.accent,
            isFirst: isFirst,
            isLast: isLast,
            isCurrent: entry.isCurrent,
          ),
        ),
        // Card
        Padding(
          padding: EdgeInsetsDirectional.only(
            start: railWidth,
            bottom: isLast ? 0 : (isMobile ? 18 : 24),
          ),
          child: ExperienceCard(
            position: entry.position,
            company: entry.company,
            location: entry.location,
            date: entry.date,
            duration: entry.tenure,
            description: entry.description,
            highlights: entry.highlights,
            technologies: entry.technologies,
            accent: entry.accent,
            isCurrent: entry.isCurrent,
          ),
        ),
      ],
    );
  }
}

class _TimelineRail extends StatelessWidget {
  final Color accent;
  final bool isFirst;
  final bool isLast;
  final bool isCurrent;

  const _TimelineRail({
    required this.accent,
    required this.isFirst,
    required this.isLast,
    required this.isCurrent,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RailPainter(
        accent: accent,
        isFirst: isFirst,
        isLast: isLast,
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          height: _RailPainter.nodeCentre * 2,
          child: Center(
            child: _TimelineNode(accent: accent, pulse: isCurrent),
          ),
        ),
      ),
    );
  }
}

class _RailPainter extends CustomPainter {
  /// Level with the company mark at the top of the card.
  static const double nodeCentre = 48;

  final Color accent;
  final bool isFirst;
  final bool isLast;

  _RailPainter({
    required this.accent,
    required this.isFirst,
    required this.isLast,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final paint = Paint()
      ..color = accent.withValues(alpha: 0.25)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // The line stops short of the node.
    const nodeRadius = 10.0;
    const centerY = nodeCentre;

    if (!isFirst) {
      canvas.drawLine(
        Offset(centerX, 0),
        Offset(centerX, centerY - nodeRadius - 2),
        paint,
      );
    }
    if (!isLast) {
      canvas.drawLine(
        Offset(centerX, centerY + nodeRadius + 2),
        Offset(centerX, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RailPainter old) =>
      old.accent != accent ||
      old.isFirst != isFirst ||
      old.isLast != isLast;
}

class _TimelineNode extends StatelessWidget {
  final Color accent;
  final bool pulse;

  const _TimelineNode({required this.accent, this.pulse = false});

  @override
  Widget build(BuildContext context) {
    final node = Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: accent,
        border: Border.all(color: Colors.white.withValues(alpha: 0.18), width: 2),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.55),
            blurRadius: 14,
            spreadRadius: 1,
          ),
        ],
      ),
    );

    if (!pulse) return node;
    return RestingMotion(still: node, moving: _pulsing(node));
  }

  Widget _pulsing(Widget node) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent.withValues(alpha: 0.25),
          ),
        )
            .animate(onPlay: (c) => c.repeat())
            .scaleXY(
              begin: 0.7,
              end: 1.3,
              duration: 1500.ms,
              curve: Curves.easeInOut,
            )
            .fade(begin: 0.6, end: 0.0, duration: 1500.ms),
        node,
      ],
    );
  }
}

class ExperienceCard extends StatelessWidget {
  final L18n position;
  final L18n company;
  final L18n location;
  final L18n date;
  final L18n? duration;
  final L18n description;
  final List<String> technologies;
  final List<L18n> highlights;
  final Color accent;
  final bool isCurrent;

  const ExperienceCard({
    required this.position,
    required this.company,
    required this.location,
    required this.date,
    required this.description,
    this.duration,
    this.highlights = const [],
    this.technologies = const [],
    this.accent = const Color(0xFF40C4FF),
    this.isCurrent = false,
    super.key,
  });

  String _initialsFromCompany(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.characters.take(2).toString().toUpperCase();
    }
    final first = parts[0].characters.firstOrNull ?? '';
    final second = parts[1].characters.firstOrNull ?? '';
    return '$first$second'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = deviceTypeFromWidth(width) == DeviceType.mobile;
    final palette = AppPalette.of(context);
    final accent = palette.accent(this.accent);
    final companyName = company.t(context);
    final initials = _initialsFromCompany(companyName);

    return GlassCard(
      padding: EdgeInsets.zero,
      hoverable: true,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: isMobile ? 20 : 26,
              top: isMobile ? 16 : 22,
              end: isMobile ? 16 : 22,
              bottom: isMobile ? 16 : 22,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: avatar + position + company
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _CompanyAvatar(
                      initials: initials,
                      accent: accent,
                      size: isMobile ? 44 : 52,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  position.t(context),
                                  style: TextStyle(
                                    fontSize: isMobile ? 16 : 19,
                                    fontWeight: FontWeight.w800,
                                    color: palette.textPrimary,
                                    height: 1.2,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                              ),
                              if (isCurrent) ...[
                                const SizedBox(width: 8),
                                _CurrentBadge(),
                              ],
                            ],
                          ),
                          const SizedBox(height: 5),
                          ShaderMask(
                            shaderCallback: (rect) => LinearGradient(
                              colors: [
                                accent,
                                accent.withValues(alpha: palette.isLight ? 1 : 0.7),
                              ],
                            ).createShader(rect),
                            child: Text(
                              companyName,
                              style: TextStyle(
                                fontSize: isMobile ? 13 : 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Meta pills: date + duration + location
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _MetaPill(
                      icon: Icons.event_outlined,
                      label: date.t(context),
                      accent: accent,
                      emphasized: true,
                    ),
                    if (duration != null)
                      _MetaPill(
                        icon: Icons.hourglass_bottom_outlined,
                        label: duration!.t(context),
                        accent: accent,
                      ),
                    _MetaPill(
                      icon: Icons.location_on_outlined,
                      label: location.t(context),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Description
                Text(
                  description.t(context),
                  style: TextStyle(
                    color: palette.textSecondary,
                    height: 1.6,
                    fontSize: isMobile ? 13 : 14.5,
                  ),
                ),
                if (highlights.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  _Highlights(
                    items: highlights,
                    accent: accent,
                    isMobile: isMobile,
                  ),
                ],
                if (technologies.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: technologies.map((tech) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: accent.withValues(alpha: 0.30),
                          ),
                        ),
                        child: Text(
                          tech,
                          style: TextStyle(
                            color: accent,
                            fontSize: isMobile ? 11 : 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
          // Accent stripe along the leading edge
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            width: 4,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [accent, accent.withValues(alpha: 0.35)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The achievements of one role. A phone starts with the first few, since the
/// full list there runs longer than the screen.
class _Highlights extends StatefulWidget {
  final List<L18n> items;
  final Color accent;
  final bool isMobile;

  const _Highlights({
    required this.items,
    required this.accent,
    required this.isMobile,
  });

  @override
  State<_Highlights> createState() => _HighlightsState();
}

class _HighlightsState extends State<_Highlights> {
  static const int _firstFew = 4;

  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final total = widget.items.length;
    final folds = widget.isMobile && total > _firstFew;
    final count = folds && !_showAll ? _firstFew : total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < count; i++)
          _HighlightLine(
            text: widget.items[i].t(context),
            accent: widget.accent,
            isLast: i == count - 1,
            isMobile: widget.isMobile,
          ),
        if (folds)
          TextButton.icon(
            onPressed: () => setState(() => _showAll = !_showAll),
            style: TextButton.styleFrom(foregroundColor: widget.accent),
            icon: Icon(
              _showAll ? Icons.expand_less_rounded : Icons.expand_more_rounded,
              size: 18,
            ),
            label: Text(
              _showAll
                  ? Tr.k(context, 'projects.showLess')
                  : Tr.k(context, 'experience.showMore')
                      .replaceAll('{n}', '${total - _firstFew}'),
            ),
          ),
      ],
    );
  }
}

/// One achievement. What was done is bold; how it was done follows it.
class _HighlightLine extends StatelessWidget {
  final String text;
  final Color accent;
  final bool isLast;
  final bool isMobile;

  const _HighlightLine({
    required this.text,
    required this.accent,
    required this.isLast,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final dash = text.indexOf(' — ');
    final lead = dash < 0 ? null : text.substring(0, dash);
    final rest = dash < 0 ? text : text.substring(dash);

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 9),
            width: 5,
            height: 5,
            decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  if (lead != null)
                    TextSpan(
                      text: lead,
                      style: TextStyle(
                        color: AppPalette.of(context).textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  TextSpan(text: rest),
                ],
              ),
              style: TextStyle(
                color: AppPalette.of(context).body,
                fontSize: isMobile ? 13 : 14.5,
                height: 1.65,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompanyAvatar extends StatelessWidget {
  final String initials;
  final Color accent;
  final double size;

  const _CompanyAvatar({
    required this.initials,
    required this.accent,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.85),
            accent.withValues(alpha: 0.55),
          ],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.30),
            blurRadius: 14,
            spreadRadius: 0,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: size * 0.38,
          letterSpacing: -0.5,
          height: 1,
        ),
      ),
    );
  }
}

class _CurrentBadge extends StatelessWidget {
  // ignore: unused_element_parameter
  const _CurrentBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = AppPalette.of(context).accent(const Color(0xFF34D399));
    final dot = Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        color: accent,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: accent, blurRadius: 6),
        ],
      ),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.55)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          RestingMotion(
            still: dot,
            moving: dot
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .fade(begin: 0.4, end: 1, duration: 900.ms),
          ),
          const SizedBox(width: 5),
          Text(
            isArabic(context) ? 'حالياً' : 'CURRENT',
            style: TextStyle(
              color: accent,
              fontWeight: FontWeight.w800,
              fontSize: 9.5,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color accent;
  final bool emphasized;

  const _MetaPill({
    required this.icon,
    required this.label,
    this.accent = const Color(0xFF40C4FF),
    this.emphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = emphasized
        ? accent.withValues(alpha: 0.12)
        : AppPalette.of(context).inset;
    final border = emphasized
        ? accent.withValues(alpha: 0.30)
        : AppPalette.of(context).hairline;
    final color = emphasized ? accent : AppPalette.of(context).textSecondary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 11.5,
                fontWeight: emphasized ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
