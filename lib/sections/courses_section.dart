import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_assets.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/models/course_item.dart';
import 'package:mostafa_badr_portfolio/sections/education_section.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/widgets/common/safe_asset_image.dart';
import 'package:mostafa_badr_portfolio/widgets/glass_card.dart';
import 'package:mostafa_badr_portfolio/widgets/screen_viewer.dart';
import 'package:mostafa_badr_portfolio/widgets/section_header.dart';

const _diploma = CourseItem(
  title: L18n(
    'Flutter Development Diploma',
    'دبلومة تطوير تطبيقات Flutter',
  ),
  issuer: L18n(
    'Route Academy, Cairo · May – Sep 2024',
    'Route Academy، القاهرة · مايو – سبتمبر 2024',
  ),
  image: CertificateAssets.routeAcademyDiploma,
);

const List<CourseItem> _courses = [
  CourseItem(
    title: L18n(
      'Flutter & Dart With Clean Architecture [Arabic][2024]',
      'Flutter وDart مع Clean Architecture (بالعربية، 2024)',
    ),
    issuer: L18n('Udemy', 'Udemy'),
    image: CertificateAssets.cleanArchitecture,
  ),
  CourseItem(
    title: L18n(
      'The Complete Flutter Development Guide',
      'الدليل الكامل لتطوير Flutter',
    ),
    issuer: L18n('Udemy', 'Udemy'),
    image: CertificateAssets.completeFlutterGuide,
  ),
  CourseItem(
    title: L18n(
      'SOLID Design Principles - in Arabic (بالعربي)',
      'مبادئ SOLID للتصميم (بالعربية)',
    ),
    issuer: L18n('Udemy', 'Udemy'),
    image: CertificateAssets.solidPrinciples,
  ),
  CourseItem(
    title: L18n(
      'E-commerce App & Admin Website Using Flutter & Supabase',
      'تطبيق تجارة إلكترونية وموقع إدارة باستخدام Flutter وSupabase',
    ),
    issuer: L18n('Udemy', 'Udemy'),
    image: CertificateAssets.ecommerceSupabase,
  ),
  CourseItem(
    title: L18n(
      'Flutter Advanced Applications [More than 20 apps]',
      'تطبيقات Flutter متقدمة (أكثر من 20 تطبيقًا)',
    ),
    issuer: L18n('Udemy', 'Udemy'),
    image: CertificateAssets.advancedApps,
  ),
];

/// The degree first, then every certificate as one compact row. A tap opens
/// the certificate itself.
class LearningSection extends StatelessWidget {
  const LearningSection({super.key});

  @override
  Widget build(BuildContext context) {
    final certificates = [_diploma, ..._courses];
    final images = [for (final c in certificates) c.image];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: Tr.k(context, 'courses.title')),
        const EducationCard(),
        const SizedBox(height: AppSizes.lg),
        LayoutBuilder(
          builder: (context, constraints) => GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: certificates.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: constraints.maxWidth >= 860 ? 2 : 1,
              crossAxisSpacing: AppSizes.lg,
              mainAxisSpacing: AppSizes.lg,
              mainAxisExtent: 104,
            ),
            itemBuilder: (context, index) => _CertificateRow(
              certificate: certificates[index],
              onTap: () => ScreenViewer.show(context, images, index),
            ),
          ),
        ),
      ],
    );
  }
}

class _CertificateRow extends StatelessWidget {
  final CourseItem certificate;
  final VoidCallback onTap;

  const _CertificateRow({required this.certificate, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      hoverable: true,
      padding: EdgeInsets.zero,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                  child: SizedBox(
                    width: 104,
                    height: 76,
                    child: SafeAssetImage(
                      path: certificate.image,
                      displayWidth: 200,
                    ),
                  ),
                ),
                const SizedBox(width: AppSizes.lg),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        certificate.title.t(context),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppPalette.of(context).textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: AppSizes.xs),
                      Text(
                        certificate.issuer.t(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppPalette.of(context).label,
                          fontSize: 12.5,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                Icon(
                  Icons.zoom_in_rounded,
                  size: 20,
                  color: AppPalette.of(context).label,
                ),
                const SizedBox(width: AppSizes.xs),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
