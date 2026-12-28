import 'package:mostafa_badr_portfolio/core/constants/app_links.dart';

/// Pre-written outreach messages.
///
/// These are conversation openers, not UI labels — a visitor lands in WhatsApp
/// with the intent already explained, so the first message is never an awkward
/// "hi". They live here rather than in [Tr] because they are payload text, not
/// something the app renders.
class ContactMessages {
  const ContactMessages._();

  static const String _whatsappEn =
      'Hi Mostafa,\n\n'
      'I saw your portfolio and would like to talk about ...';

  static const String _whatsappAr =
      'مرحبًا مصطفى،\n\n'
      'اطّلعت على موقعك وأود الحديث معك عن ...';

  static const String _emailSubjectEn = 'Contact from Portfolio';
  static const String _emailSubjectAr = 'تواصل من موقعك الشخصي';

  static const String _emailBodyEn =
      'Hi Mostafa,\n\nI would like to talk about ...';
  static const String _emailBodyAr =
      'مرحباً مصطفى،\n\nأود الحديث معك عن ...';
}

/// Plain WhatsApp link with no pre-filled text.
String get whatsappLink => AppLinks.whatsapp;

/// WhatsApp link with an opening line, so the first message is never empty.
String whatsappMessageLink({bool arabic = false}) => AppLinks.whatsappWith(
      arabic ? ContactMessages._whatsappAr : ContactMessages._whatsappEn,
    );

/// `mailto:` link with a localized subject and opening line.
String emailLink({bool arabic = false}) => AppLinks.mailto(
      subject: arabic
          ? ContactMessages._emailSubjectAr
          : ContactMessages._emailSubjectEn,
      body: arabic ? ContactMessages._emailBodyAr : ContactMessages._emailBodyEn,
    );
