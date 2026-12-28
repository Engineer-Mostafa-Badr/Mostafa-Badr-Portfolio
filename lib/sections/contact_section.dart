import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_links.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/core/utils/url_launcher_service.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:mostafa_badr_portfolio/utils/contact_links.dart';
import 'package:mostafa_badr_portfolio/widgets/glass_card.dart';
import 'package:mostafa_badr_portfolio/widgets/inline_contact_form.dart';
import 'package:mostafa_badr_portfolio/widgets/section_header.dart';

/// Direct channels on one side, the form on the other.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: Tr.k(context, 'contact.heading'),
          subtitle: Tr.k(context, 'contact.subtitle'),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 860;
            final form = GlassCard(
              padding: EdgeInsets.all(wide ? 28 : AppSizes.headerGap),
              child: const InlineContactForm(),
            );

            if (!wide) {
              return Column(
                children: [
                  const _Channels(),
                  const SizedBox(height: AppSizes.xl),
                  form,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(flex: 42, child: _Channels()),
                const SizedBox(width: AppSizes.xxl),
                Expanded(flex: 58, child: form),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _Channels extends StatelessWidget {
  const _Channels();

  @override
  Widget build(BuildContext context) {
    final ar = isArabic(context);
    final channels = [
      _Channel(
        icon: FontAwesomeIcons.whatsapp,
        label: Tr.k(context, 'contact.whatsapp'),
        value: '+${AppLinks.whatsappNumber}',
        url: whatsappMessageLink(arabic: ar),
      ),
      _Channel(
        icon: FontAwesomeIcons.envelope,
        label: Tr.k(context, 'contact.email'),
        value: AppLinks.email,
        url: emailLink(arabic: ar),
      ),
      _Channel(
        icon: FontAwesomeIcons.linkedinIn,
        label: Tr.k(context, 'contact.linkedin'),
        value: 'engineer-mostafa-badr',
        url: AppLinks.linkedIn,
      ),
      _Channel(
        icon: FontAwesomeIcons.github,
        label: Tr.k(context, 'contact.github'),
        value: AppLinks.githubUser,
        url: AppLinks.github,
      ),
    ];

    return Column(
      children: [
        for (var i = 0; i < channels.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.md),
          channels[i],
        ],
      ],
    );
  }
}

class _Channel extends StatelessWidget {
  final FaIconData icon;
  final String label;
  final String value;
  final String url;

  const _Channel({
    required this.icon,
    required this.label,
    required this.value,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      hoverable: true,
      padding: EdgeInsets.zero,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: () => openUrl(url, context: context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  child: Center(
                    child: FaIcon(
                      icon,
                      size: 20,
                      color: AppPalette.of(context).accent(AppColors.cyan),
                    ),
                  ),
                ),
                const SizedBox(width: AppSizes.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          color: AppPalette.of(context).label,
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: AppSizes.xxs),
                      Text(
                        value,
                        textDirection: TextDirection.ltr,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppPalette.of(context).textPrimary,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: AppPalette.of(context).label,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
