import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';

class ProjectFeature {
  final IconData icon;
  final L18n label;
  const ProjectFeature({required this.icon, required this.label});
}

class ProjectCoverSpec {
  final String logoText;
  final L18n appName;
  final L18n subtitle;
  final List<ProjectFeature> features;
  final List<Color> gradient;
  final Color accent;

  /// Optional branded artwork. When provided, the cover renders this image
  /// instead of the generated design. The footer (status + screenshot count)
  /// stays overlaid on top. Falls back to the generated cover if the file is
  /// missing.
  final String? coverImage;

  const ProjectCoverSpec({
    required this.logoText,
    required this.appName,
    required this.subtitle,
    required this.features,
    required this.gradient,
    required this.accent,
    this.coverImage,
  });
}

enum ProjectCategory { erp, realEstate, ecommerce, rideHailing, ar, desktop, offline }

extension ProjectCategoryX on ProjectCategory {
  String get labelKey {
    switch (this) {
      case ProjectCategory.erp:
        return 'projects.cat.erp';
      case ProjectCategory.realEstate:
        return 'projects.cat.realEstate';
      case ProjectCategory.ecommerce:
        return 'projects.cat.ecommerce';
      case ProjectCategory.rideHailing:
        return 'projects.cat.rideHailing';
      case ProjectCategory.ar:
        return 'projects.cat.ar';
      case ProjectCategory.desktop:
        return 'projects.cat.desktop';
      case ProjectCategory.offline:
        return 'projects.cat.offline';
    }
  }
}

/// How a project's screens are presented.
enum ScreenStyle {
  /// Plain phone screenshots, drawn inside a phone.
  phone,

  /// Desktop screenshots, drawn inside a window.
  window,

  /// Store artwork that already shows a device, so it gets no frame.
  poster,
}

class ProjectItem {
  /// Used in shared links: `?project=<slug>`. Do not change once published.
  final String slug;
  final L18n title;
  final L18n shortDescription;
  final ProjectCoverSpec cover;
  final List<String> images;

  /// Store or download links. Null for client work that has no public page.
  final String? apkUrl;
  final String? repoUrl;

  /// Optional third link (product site / landing page). When provided, the
  /// lightbox renders an extra "Website" action next to the store buttons.
  final String? websiteUrl;
  final List<String> techs;
  final L18n statusLabel;
  final Color statusColor;
  final List<L18n> impactHighlights;
  final bool featured;
  final List<ProjectCategory> categories;

  /// Screens for the full-width panel, leading one first. Projects without
  /// any appear as an ordinary card.
  final List<String> showcase;

  final ScreenStyle screenStyle;

  const ProjectItem({
    required this.slug,
    required this.title,
    required this.shortDescription,
    required this.cover,
    required this.images,
    this.apkUrl,
    this.repoUrl,
    this.websiteUrl,
    required this.techs,
    required this.statusLabel,
    required this.statusColor,
    required this.impactHighlights,
    this.featured = false,
    this.categories = const [],
    this.showcase = const [],
    this.screenStyle = ScreenStyle.phone,
  });

  static final RegExp _titleBreak = RegExp(r'\s+[—–]\s+');

  /// The part of the title before the dash.
  String nameOf(BuildContext context) =>
      title.t(context).split(_titleBreak).first;

  /// The part of the title after the dash, if it has one.
  String? taglineOf(BuildContext context) {
    final parts = title.t(context).split(_titleBreak);
    return parts.length < 2 ? null : parts.sublist(1).join(' — ');
  }

  /// Every screen, the strongest ones first.
  List<String> get screens => [
        ...showcase,
        for (final image in images)
          if (!showcase.contains(image)) image,
      ];

  /// Every public link, stores first.
  List<String> get links => [
        if (apkUrl != null) apkUrl!,
        if (repoUrl != null) repoUrl!,
        if (websiteUrl != null) websiteUrl!,
      ];
}
