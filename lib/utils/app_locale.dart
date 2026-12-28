import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/data/projects_data.dart';

class AppLocaleController {
  static const Locale en = Locale('en');
  static const Locale ar = Locale('ar');

  static final ValueNotifier<Locale> locale = ValueNotifier(en);

  static void toggle() {
    locale.value = locale.value.languageCode == 'ar' ? en : ar;
  }
}

bool isArabic(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'ar';

/// Bilingual string pair. Use [t] to resolve against the active locale.
///
/// Used for *content* — project descriptions, experience entries, course
/// titles — which lives next to the data it describes. Chrome strings (labels,
/// buttons, errors) go through [Tr] instead.
class L18n {
  final String en;
  final String ar;
  const L18n(this.en, this.ar);

  String t(BuildContext context) => isArabic(context) ? ar : en;
}

/// Every UI string the app can render, in both languages.
///
/// The rule this codebase follows: **no user-visible text is written inline in
/// a widget.** Not a label, not a tooltip, not an error, not an empty state.
/// If a visitor can read it, it has a key here and an entry in both maps.
///
/// In debug builds a missing or untranslated key trips an assert at startup
/// (see [debugAssertComplete]) so a gap is caught while developing rather than
/// discovered by an Arabic-speaking visitor reading English.
class Tr {
  const Tr._();

  static String k(BuildContext context, String key) {
    final map = isArabic(context) ? _ar : _en;
    final value = map[key];
    assert(
      value != null,
      'Missing translation for "$key" — add it to both maps in Tr.',
    );
    return value?.replaceAll('{live}', '$liveProjectsCount') ?? key;
  }

  /// Keys deliberately identical in both languages (brand names, symbols).
  /// Listed explicitly so the completeness check can tell "intentionally the
  /// same" apart from "someone forgot to translate this".
  static const Set<String> _sameInBothLanguages = {
    'hero.roleSuffix',
    'hero.note.company',
    'projects.cat.erp',
    'locale.toAr',
    'locale.toEn',
    'palette.hintNavigate',
    'palette.hintSelect',
    'palette.hintClose',
    'palette.localeHint',
    'palette.themeHint',
    'cv.subtitle',
  };

  /// Verifies both maps cover the same keys and that nothing was left
  /// untranslated by accident. Called from `main()` under an assert, so it
  /// costs nothing in release builds.
  static bool debugAssertComplete() {
    final missingInAr = _en.keys.where((k) => !_ar.containsKey(k)).toList();
    final missingInEn = _ar.keys.where((k) => !_en.containsKey(k)).toList();
    assert(
      missingInAr.isEmpty,
      'Keys present in English but missing in Arabic: $missingInAr',
    );
    assert(
      missingInEn.isEmpty,
      'Keys present in Arabic but missing in English: $missingInEn',
    );

    final untranslated = _en.keys
        .where((k) => !_sameInBothLanguages.contains(k))
        .where((k) => _en[k] == _ar[k])
        .toList();
    assert(
      untranslated.isEmpty,
      'Keys with identical text in both languages — translate them or add '
      'them to Tr._sameInBothLanguages: $untranslated',
    );
    return true;
  }

  static const Map<String, String> _en = {
    // ── Common ───────────────────────────────────────────────────────────
    'common.retry': 'Retry',
    'common.close': 'Close',
    'common.menu': 'Menu',
    'common.download': 'Download',

    // ── Errors ───────────────────────────────────────────────────────────
    // Each error is a pair: what happened, then what to do about it.
    'error.offline.title': 'You appear to be offline',
    'error.offline.action':
        'Check your internet connection and try again — or message me on '
        'WhatsApp, which works on a weak connection.',
    'error.timeout.title': 'The server took too long to answer',
    'error.timeout.action':
        'Your connection may be slow. Try again in a moment, or reach me '
        'directly on WhatsApp.',
    'error.invalidInput.title': "Some details weren't accepted",
    'error.invalidInput.action':
        'Please double-check your name, email, and message, then send again.',
    'error.rateLimited.title': 'Too many messages in a short time',
    'error.rateLimited.action':
        'Please wait a minute before sending again, or contact me on WhatsApp '
        'right away.',
    'error.endpointUnavailable.title': "The contact form isn't available",
    'error.endpointUnavailable.action':
        'This is on my side, not yours. Please reach me on WhatsApp or email '
        'instead — both go straight to me.',
    'error.serverError.title': 'The mail server had a problem',
    'error.serverError.action':
        'Nothing was lost on your end. Try again shortly, or send the same '
        'message over WhatsApp.',
    'error.unexpectedResponse.title': 'I got an unexpected response',
    'error.unexpectedResponse.action':
        "I can't confirm your message was delivered. To be safe, please resend "
        'it via WhatsApp or email.',
    'error.cannotOpenLink.title': "That link couldn't be opened",
    'error.cannotOpenLink.action':
        'Your browser may have blocked the pop-up. Allow pop-ups for this site, '
        'or copy the link and open it in a new tab.',
    'error.unknown.title': 'Something went wrong',
    'error.unknown.action':
        "The message wasn't sent. Please try again, or contact me on WhatsApp.",
    'error.imageUnavailable': 'Preview unavailable',

    // ── Nav ──────────────────────────────────────────────────────────────
    'nav.home': 'Home',
    'nav.about': 'About',
    'nav.skills': 'Skills',
    'nav.experience': 'Experience',
    'nav.projects': 'Projects',
    'nav.contact': 'Contact',
    'nav.contactMe': "Let's talk",
    'nav.jumpTo': 'Jump to',

    // ── Hero ─────────────────────────────────────────────────────────────
    'hero.roleSuffix': 'Flutter Developer',
    'hero.name': 'Mostafa Badr',
    'hero.note.company': 'Digital Harbor',
    'hero.note.companyDetail': 'Golden Odoo Partner',
    'about.fact.now': 'Now',
    'about.fact.nowValue': 'Flutter Developer, Digital Harbor',
    'about.fact.focus': 'Focus',
    'about.fact.focusValue': 'Flutter apps on top of Odoo ERP',
    'about.fact.location': 'Based in',
    'about.fact.locationValue': 'Gharbia, Egypt · Working remotely',
    'about.fact.languages': 'Languages',
    'hero.role': 'Flutter Developer',
    'hero.tagline':
        'I build Flutter apps that companies run on: Arabic and English, connected to Odoo ERP, and live on the App Store and Google Play.',
    'hero.ctaProjects':
        'View my work',
    'hero.ctaCV': 'Download CV',
    'hero.ctaTalk':
        "Let's talk",
    'hero.stat.liveApps':
        'apps live on the stores',
    'hero.stat.odoo':
        'apps built on Odoo',
    'hero.stat.years':
        'years of experience',
    'hero.stat.downloads': 'Al Rajhi Hajj downloads',
    'hero.stat.tests': 'automated tests in Field Visits',
    'hero.location': 'Working remotely from Egypt',

    // ── Sticky stats banner ──────────────────────────────────────────────

    // ── About ────────────────────────────────────────────────────────────
    'about.title': 'About',
    'about.languages': 'Arabic (Native) · English (Professional)',
    'about.body1':
        'I work in the Odoo Apps team at Digital Harbor, a Golden Odoo Partner, building the mobile side of enterprise apps: Hajj services, HR, field visits, project tasks and IT assets.',
    'about.body2':
        'Before that I shipped real estate, e-commerce and ride-hailing apps with New Touch and Green Line. What I care about is software that holds up after release: Clean Architecture, clear error handling, Sentry watching production, and Arabic that reads as well as the English.',

    // ── Skills ───────────────────────────────────────────────────────────
    'skills.title': 'Skills',
    'skills.subtitle':
        'The tech stack I use to ship reliable, fast, and maintainable apps.',
    'skills.group.core': 'Core & Architecture',
    'skills.group.state': 'State Management',
    'skills.group.backend': 'Backend & APIs',
    'skills.group.mobile': 'Mobile Features',
    'skills.group.tooling': 'Tooling',

    // ── Tools ────────────────────────────────────────────────────────────

    // ── Process ──────────────────────────────────────────────────────────
    'process.title': 'From idea to production',
    'process.subtitle':
        'The four-step rhythm I follow on every feature and every product.',

    // ── Experience ───────────────────────────────────────────────────────
    'experience.title': 'Work Experience',
    'experience.subtitle':
        'Companies and teams I shipped production Flutter apps with.',
    'experience.current': 'CURRENT',
    'experience.showMore': 'Show {n} more',

    // ── Projects ─────────────────────────────────────────────────────────
    'projects.title': 'Projects',
    'projects.subtitle':
        'Production apps and showcase projects across Odoo ERP, real '
        'estate, augmented reality, e-commerce, and ride-hailing. Tap any '
        'project to explore.',
    'projects.view': 'View',
    'projects.open': 'See the project',
    'projects.more': 'More projects',
    'projects.showAll': 'Show {n} more',
    'projects.showLess': 'Show less',
    'projects.copyLink': 'Copy link',
    'projects.linkCopied': 'Link copied',
    'projects.featured': 'FEATURED',
    'projects.highlights': 'HIGHLIGHTS',
    'projects.techStack': 'Tech stack',
    'projects.screens': 'Screens',
    'projects.next': 'Next project',
    'projects.previous': 'Previous project',
    'projects.challenge': 'Overview',
    'projects.solution': 'Highlights',
    'projects.filter.all': 'All',
    'projects.cat.erp': 'Odoo · ERP',
    'projects.cat.realEstate': 'Real Estate',
    'projects.cat.ecommerce': 'E-commerce',
    'projects.cat.rideHailing': 'Ride-hailing',
    'projects.cat.ar': 'AR · 3D',
    'projects.cat.desktop': 'Desktop',
    'projects.cat.offline': 'Offline-first',
    'projects.onRequest':
        'Client project with no public link. Message me and I will walk you '
        'through it.',
    'projects.playStore': 'Open in Play Store',
    'projects.appStore': 'Open in App Store',
    'projects.downloadApk': 'Download APK',
    'projects.viewRepo': 'View Repo',
    'projects.website': 'Visit Website',
    'projects.empty': 'No projects in this category yet',
    'projects.emptyHint': 'Pick another filter to see the rest of my work.',
    'projects.previousImage':
        'Previous image',
    'projects.nextImage':
        'Next image',

    // ── Certifications ───────────────────────────────────────────────────

    // ── Courses ──────────────────────────────────────────────────────────
    'courses.title':
        'Education & certificates',

    // ── Education ────────────────────────────────────────────────────────
    'education.degree': 'Bachelor — Faculty of Computers and Information',
    'education.university': 'Tanta University, Tanta, Egypt',
    'education.dates': 'Oct 2023 – Aug 2027 (expected)',

    // ── Contact ──────────────────────────────────────────────────────────
    'contact.subtitle':
        "Questions about my work, or an app you are building? I'll get back "
        'within a day.',
    'contact.heading': "Let's build something together",
    'contact.callMe': 'Call me',
    'contact.emailMe': 'Email me',
    'contact.whatsapp': 'WhatsApp',
    'contact.linkedin': 'LinkedIn',
    'contact.github': 'GitHub',
    'contact.email': 'Email',

    // ── Contact form ─────────────────────────────────────────────────────
    'form.prompt':
        'Send me a message',
    'form.name': 'Your name',
    'form.email': 'Your email',
    'form.message': 'Your message',
    'form.nameField': 'Name',
    'form.emailField': 'Email',
    'form.messageField': 'Message',
    'form.required': '{field} is required',
    'form.invalidEmail': 'That email address looks incomplete — check for a '
        'typo (e.g. name@example.com).',
    'form.send': 'Send message',
    'form.sending': 'Sending…',
    'form.successTitle': 'Got it — message received!',
    'form.successBody': "I'll get back to you in under 24 hours.",
    'form.fallbackWhatsapp': 'Send it on WhatsApp instead',

    // ── Pre-footer CTA ───────────────────────────────────────────────────
    'cta.whatsapp': 'Message on WhatsApp',
    'cta.headline':
        'Like what you see?',
    'cta.body':
        'Tell me about your team and what you are building.',
    'cta.trust':
        'Reply within 24 hours',

    // ── Footer ───────────────────────────────────────────────────────────
    'footer.tagline':
        'Flutter Developer crafting production-ready cross-platform '
        'apps.',
    'footer.copyright': 'Crafted with Flutter',
    'footer.builtWith': 'Built with Flutter',
    'footer.hostedOn': 'Hosted on Cloudflare',
    'footer.viewSource': 'View source',
    'footer.ownerName': 'Mostafa Badr',

    // ── CV modal ─────────────────────────────────────────────────────────
    'cv.title': 'Resume — Mostafa Badr',
    'cv.subtitle': 'Flutter Developer',
    'cv.openInNewTab': 'Open in a new tab',
    'cv.previewUnavailable': 'Preview needs a moment',
    'cv.previewUnavailableHint':
        "If the résumé doesn't appear, your browser may block embedded PDFs — "
        'use Download to open it directly.',

    // ── Command palette ──────────────────────────────────────────────────
    'palette.title': 'Command Palette',
    'palette.hint': 'Type a command or search…',
    'palette.noResults': 'No results',
    'palette.noResultsHint': 'Try a project name, a section, or "contact".',
    'palette.hintNavigate': 'navigate',
    'palette.hintSelect': 'select',
    'palette.hintClose': 'close',
    'palette.goTo': 'Go to {target}',
    'palette.open': 'Open {target}',
    'palette.section': 'Section',
    'palette.project': 'Project',
    'palette.toggleLocale': 'Toggle language',
    'palette.toggleTheme': 'Toggle theme',
    'palette.openWhatsapp': 'Open WhatsApp',
    'palette.sendEmail': 'Send email',
    'palette.localeHint': 'AR ⇄ EN',
    'palette.themeHint': 'Light ⇄ Dark',

    // ── Easter egg ───────────────────────────────────────────────────────
    'konami.title': 'You found the secret! 🚀',
    'konami.body':
        'If you knew the Konami code, you’re my kind of dev. Let’s talk. 😄',
    'konami.dismiss': '(tap anywhere to close)',

    // ── Toggle tooltips ──────────────────────────────────────────────────
    'theme.toLight': 'Switch to light mode',
    'theme.toDark': 'Switch to dark mode',
    'locale.toAr': 'التبديل إلى العربية',
    'locale.toEn': 'Switch to English',
  };

  static const Map<String, String> _ar = {
    // ── Common ───────────────────────────────────────────────────────────
    'common.retry': 'إعادة المحاولة',
    'common.close': 'إغلاق',
    'common.menu': 'القائمة',
    'common.download': 'تحميل',

    // ── Errors ───────────────────────────────────────────────────────────
    'error.offline.title': 'يبدو أنك غير متصل بالإنترنت',
    'error.offline.action':
        'تحقق من اتصالك بالإنترنت وحاول مرة أخرى، أو راسلني على واتساب، فهو يعمل حتى مع الشبكة الضعيفة.',
    'error.timeout.title': 'استغرق الخادم وقتًا طويلًا في الرد',
    'error.timeout.action':
        'قد يكون الاتصال بطيئًا. حاول بعد قليل، أو تواصل معي مباشرة على واتساب.',
    'error.invalidInput.title': 'لم تُقبل بعض البيانات',
    'error.invalidInput.action':
        'راجع الاسم والبريد الإلكتروني والرسالة، ثم أرسل مرة أخرى.',
    'error.rateLimited.title': 'رسائل كثيرة في وقت قصير',
    'error.rateLimited.action':
        'انتظر دقيقة قبل الإرسال مرة أخرى، أو تواصل معي الآن على واتساب.',
    'error.endpointUnavailable.title': 'نموذج التواصل غير متاح حاليًا',
    'error.endpointUnavailable.action':
        'المشكلة من جهتي وليست من جهتك. تواصل معي على واتساب أو البريد الإلكتروني، فكلاهما يصلني مباشرة.',
    'error.serverError.title': 'حدثت مشكلة في خادم الرسائل',
    'error.serverError.action':
        'لم يضع شيء من جهتك. حاول بعد قليل، أو أرسل الرسالة نفسها على واتساب.',
    'error.unexpectedResponse.title': 'وصلني رد غير متوقع',
    'error.unexpectedResponse.action':
        'لا أستطيع تأكيد وصول رسالتك. أرسلها مرة أخرى على واتساب أو البريد الإلكتروني للاطمئنان.',
    'error.cannotOpenLink.title': 'تعذّر فتح هذا الرابط',
    'error.cannotOpenLink.action':
        'ربما منع المتصفح النافذة المنبثقة. اسمح بها لهذا الموقع، أو انسخ الرابط وافتحه في تبويب جديد.',
    'error.unknown.title': 'حدثت مشكلة',
    'error.unknown.action':
        'لم تُرسل الرسالة. حاول مرة أخرى، أو تواصل معي على واتساب.',
    'error.imageUnavailable': 'الصورة غير متاحة',

    // ── Nav ──────────────────────────────────────────────────────────────
    'nav.home': 'الرئيسية',
    'nav.about': 'نبذة عني',
    'nav.skills': 'المهارات',
    'nav.experience': 'الخبرات',
    'nav.projects': 'المشاريع',
    'nav.contact': 'تواصل',
    'nav.contactMe': 'تواصل معي',
    'nav.jumpTo': 'الانتقال إلى',

    // ── Hero ─────────────────────────────────────────────────────────────
    'hero.roleSuffix': 'Flutter Developer',
    'hero.name': 'مصطفى بدر',
    'hero.note.company': 'Digital Harbor',
    'hero.note.companyDetail': 'الشريك الذهبي لـ Odoo',
    'about.fact.now': 'حاليًا',
    'about.fact.nowValue': 'مطور Flutter في Digital Harbor',
    'about.fact.focus': 'التخصص',
    'about.fact.focusValue': 'تطبيقات Flutter متصلة بـ Odoo ERP',
    'about.fact.location': 'المكان',
    'about.fact.locationValue': 'الغربية، مصر · عمل عن بُعد',
    'about.fact.languages': 'اللغات',
    'hero.role': 'مطور Flutter',
    'hero.tagline':
        'أبني تطبيقات Flutter تعتمد عليها الشركات: بالعربية والإنجليزية، ومتصلة بنظام Odoo، ومنشورة على App Store وGoogle Play.',
    'hero.ctaProjects':
        'شاهد أعمالي',
    'hero.ctaCV': 'تحميل السيرة الذاتية',
    'hero.ctaTalk':
        'تواصل معي',
    'hero.stat.liveApps':
        'تطبيقات على المتاجر',
    'hero.stat.odoo':
        'تطبيقات مبنية على Odoo',
    'hero.stat.years':
        'سنوات خبرة',
    'hero.stat.downloads': 'تحميل لتطبيق الراجحي للحج',
    'hero.stat.tests': 'اختبار آلي في الزيارات الميدانية',
    'hero.location': 'أعمل عن بُعد من مصر',

    // ── Sticky stats banner ──────────────────────────────────────────────

    // ── About ────────────────────────────────────────────────────────────
    'about.title': 'نبذة عني',
    'about.languages': 'العربية (لغة أم) · الإنجليزية (مستوى احترافي)',
    'about.body1':
        'أعمل في فريق تطبيقات Odoo بشركة Digital Harbor، الشريك الذهبي لـ Odoo، وأبني جانب الموبايل في تطبيقات الشركات: خدمات الحج، والموارد البشرية، والزيارات الميدانية، ومهام المشاريع، والأصول التقنية.',
    'about.body2':
        'قبلها سلّمت تطبيقات عقارات وتجارة إلكترونية ونقل مع New Touch وGreen Line. ما يهمني هو برنامج يصمد بعد الإطلاق: معمارية نظيفة، ومعالجة واضحة للأخطاء، ومتابعة عبر Sentry، وواجهة عربية بجودة الإنجليزية.',

    // ── Skills ───────────────────────────────────────────────────────────
    'skills.title': 'المهارات',
    'skills.subtitle':
        'التقنيات التي أستخدمها لبناء تطبيقات سريعة وموثوقة وسهلة الصيانة.',
    'skills.group.core': 'الأساسيات والمعمارية',
    'skills.group.state': 'إدارة الحالة',
    'skills.group.backend': 'الخوادم وواجهات API',
    'skills.group.mobile': 'مزايا الموبايل',
    'skills.group.tooling': 'أدوات العمل',

    // ── Tools ────────────────────────────────────────────────────────────

    // ── Process ──────────────────────────────────────────────────────────
    'process.title': 'من الفكرة إلى الإطلاق',
    'process.subtitle': 'أربع خطوات أتبعها في كل ميزة وكل منتج.',

    // ── Experience ───────────────────────────────────────────────────────
    'experience.title': 'الخبرات العملية',
    'experience.subtitle':
        'الشركات والفرق التي أطلقت معها تطبيقات Flutter.',
    'experience.current': 'حاليًا',

    // ── Projects ─────────────────────────────────────────────────────────
    'projects.title': 'المشاريع',
    'projects.subtitle':
        'تطبيقات منشورة ومشاريع متنوعة: Odoo ERP والعقارات والواقع المعزز والتجارة الإلكترونية وخدمات النقل. اضغط على أي مشروع لعرض التفاصيل.',
    'projects.view': 'عرض',
    'projects.open': 'عرض المشروع',
    'projects.more': 'مشاريع أخرى',
    'projects.showAll': 'عرض {n} مشاريع أخرى',
    'projects.showLess': 'عرض أقل',
    'experience.showMore': 'عرض {n} نقاط أخرى',
    'projects.copyLink': 'نسخ الرابط',
    'projects.linkCopied': 'نُسخ الرابط',
    'projects.featured': 'مميّز',
    'projects.highlights': 'أبرز النقاط',
    'projects.techStack': 'التقنيات',
    'projects.screens': 'الشاشات',
    'projects.next': 'المشروع التالي',
    'projects.previous': 'المشروع السابق',
    'projects.challenge': 'نبذة',
    'projects.solution': 'أبرز النقاط',
    'projects.filter.all': 'الكل',
    'projects.cat.erp': 'Odoo · ERP',
    'projects.cat.realEstate': 'عقارات',
    'projects.cat.ecommerce': 'تجارة إلكترونية',
    'projects.cat.rideHailing': 'خدمات النقل',
    'projects.cat.ar': 'واقع معزز · 3D',
    'projects.cat.desktop': 'سطح المكتب',
    'projects.cat.offline': 'دون إنترنت',
    'projects.onRequest':
        'مشروع لعميل دون رابط عام. راسلني لأعرض لك طريقة عمله.',
    'projects.playStore': 'فتح في Play Store',
    'projects.appStore': 'فتح في App Store',
    'projects.downloadApk': 'تحميل APK',
    'projects.viewRepo': 'عرض المستودع',
    'projects.website': 'زيارة الموقع',
    'projects.empty': 'لا توجد مشاريع في هذا التصنيف بعد',
    'projects.emptyHint': 'اختر تصنيفًا آخر لعرض باقي أعمالي.',
    'projects.previousImage':
        'الصورة السابقة',
    'projects.nextImage':
        'الصورة التالية',

    // ── Certifications ───────────────────────────────────────────────────

    // ── Courses ──────────────────────────────────────────────────────────
    'courses.title':
        'التعليم والشهادات',

    // ── Education ────────────────────────────────────────────────────────
    'education.degree': 'بكالوريوس — كلية الحاسبات والمعلومات',
    'education.university': 'جامعة طنطا، طنطا، مصر',
    'education.dates': 'أكتوبر 2023 – أغسطس 2027 (متوقع)',

    // ── Contact ──────────────────────────────────────────────────────────
    'contact.subtitle':
        'لديك سؤال عن أعمالي أو عن تطبيق تبنيه؟ أرد خلال يوم واحد.',
    'contact.heading': 'لنبنِ شيئًا معًا',
    'contact.callMe': 'اتصل بي',
    'contact.emailMe': 'راسلني',
    'contact.whatsapp': 'واتساب',
    'contact.linkedin': 'لينكدإن',
    'contact.github': 'جيت هاب',
    'contact.email': 'البريد الإلكتروني',

    // ── Contact form ─────────────────────────────────────────────────────
    'form.prompt':
        'أرسل لي رسالة',
    'form.name': 'اسمك',
    'form.email': 'بريدك الإلكتروني',
    'form.message': 'رسالتك',
    'form.nameField': 'الاسم',
    'form.emailField': 'البريد الإلكتروني',
    'form.messageField': 'الرسالة',
    'form.required': '{field} مطلوب',
    'form.invalidEmail':
        'يبدو أن البريد الإلكتروني غير مكتمل. راجع الكتابة (مثال: name@example.com).',
    'form.send': 'إرسال الرسالة',
    'form.sending': 'جارٍ الإرسال…',
    'form.successTitle': 'شكرًا لك، وصلتني رسالتك!',
    'form.successBody': 'سأرد عليك خلال 24 ساعة.',
    'form.fallbackWhatsapp': 'أرسلها على واتساب بدلًا من ذلك',

    // ── Pre-footer CTA ───────────────────────────────────────────────────
    'cta.whatsapp': 'راسلني على واتساب',
    'cta.headline':
        'أعجبك ما رأيت؟',
    'cta.body':
        'حدّثني عن فريقك وما تعملون عليه.',
    'cta.trust':
        'الرد خلال 24 ساعة',

    // ── Footer ───────────────────────────────────────────────────────────
    'footer.tagline':
        'مطور Flutter يبني تطبيقات جاهزة للإطلاق على كل المنصات.',
    'footer.copyright': 'مصنوع بـ Flutter',
    'footer.builtWith': 'مبني بـ Flutter',
    'footer.hostedOn': 'مستضاف على Cloudflare',
    'footer.viewSource': 'الكود مفتوح',
    'footer.ownerName': 'مصطفى بدر',

    // ── CV modal ─────────────────────────────────────────────────────────
    'cv.title': 'السيرة الذاتية — مصطفى بدر',
    'cv.subtitle': 'مطور Flutter',
    'cv.openInNewTab': 'فتح في تبويب جديد',
    'cv.previewUnavailable': 'المعاينة تحتاج إلى لحظات',
    'cv.previewUnavailableHint':
        'إذا لم تظهر السيرة الذاتية، فقد يكون المتصفح يمنع عرض ملفات PDF داخل الصفحة. استخدم زر التحميل لفتحها مباشرة.',

    // ── Command palette ──────────────────────────────────────────────────
    'palette.title': 'لوحة الأوامر',
    'palette.hint': 'ابحث أو اختر إجراء…',
    'palette.noResults': 'لا توجد نتائج',
    'palette.noResultsHint': 'جرّب اسم مشروع، أو قسم، أو "تواصل".',
    'palette.hintNavigate': 'navigate',
    'palette.hintSelect': 'select',
    'palette.hintClose': 'close',
    'palette.goTo': 'الذهاب إلى {target}',
    'palette.open': 'فتح {target}',
    'palette.section': 'قسم',
    'palette.project': 'مشروع',
    'palette.toggleLocale': 'تبديل اللغة',
    'palette.toggleTheme': 'تبديل المظهر',
    'palette.openWhatsapp': 'فتح واتساب',
    'palette.sendEmail': 'إرسال بريد إلكتروني',
    'palette.localeHint': 'AR ⇄ EN',
    'palette.themeHint': 'Light ⇄ Dark',

    // ── Easter egg ───────────────────────────────────────────────────────
    'konami.title': 'وجدت السر! 🚀',
    'konami.body': 'من يعرف شفرة Konami فهو مطور من طرازي. لنتحدث. 😄',
    'konami.dismiss': '(اضغط في أي مكان للإغلاق)',

    // ── Toggle tooltips ──────────────────────────────────────────────────
    'theme.toLight': 'التبديل إلى الوضع الفاتح',
    'theme.toDark': 'التبديل إلى الوضع الداكن',
    'locale.toAr': 'التبديل إلى العربية',
    'locale.toEn': 'Switch to English',
  };
}

/// Fills `{placeholder}` slots in a translated string.
///
/// Keeps interpolation out of the maps so a translator can move the slot to
/// wherever the sentence needs it — Arabic word order rarely matches English.
extension TrFormat on String {
  String withArgs(Map<String, String> args) {
    var result = this;
    args.forEach((key, value) {
      result = result.replaceAll('{$key}', value);
    });
    return result;
  }
}
