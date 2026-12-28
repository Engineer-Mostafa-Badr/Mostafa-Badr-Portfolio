import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/models/project_item.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';

const _live = L18n('Live · iOS & Android', 'منشور · iOS وAndroid');

/// All portfolio projects in display order (top → bottom).
/// Featured items get a "FEATURED" badge on their cover.
const List<ProjectItem> projectsData = [
  ProjectItem(
    slug: 'al-rajhi-hajj',
    showcase: [
      'assets/images/haj/2.webp',
      'assets/images/haj/5.webp',
      'assets/images/haj/3.webp',
    ],
    featured: true,
    categories: [ProjectCategory.erp],
    title: L18n(
      'Al Rajhi Hajj — Pilgrimage Services Platform',
      'الراجحي للحج — منصة خدمات الحجاج',
    ),
    shortDescription: L18n(
      'A unified Flutter app for Al Rajhi pilgrims and supervisors — covers the full Hajj journey from application to completion. Integrated with an Odoo ERP backend over REST APIs. Bilingual (Arabic / English) with Hijri & Gregorian calendars. Live on the App Store and Google Play.',
      'تطبيق Flutter موحّد لحجاج الراجحي ومشرفيه، يغطي رحلة الحج كاملةً من التقديم حتى الانتهاء. متكامل مع نظام Odoo ERP عبر REST APIs. يدعم العربية والإنجليزية والتقويمين الهجري والميلادي. منشور على App Store وGoogle Play.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'RH',
      appName: L18n('Al Rajhi Hajj', 'الراجحي للحج'),
      subtitle: L18n(
        'End-to-end Hajj services for pilgrims & supervisors.',
        'خدمات حج متكاملة للحجاج والمشرفين.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.assignment_outlined,
          label: L18n('Application', 'التقديم'),
        ),
        ProjectFeature(
          icon: Icons.mosque_outlined,
          label: L18n('Prayer Times', 'مواقيت الصلاة'),
        ),
        ProjectFeature(
          icon: Icons.place_outlined,
          label: L18n('Locations', 'المواقع'),
        ),
        ProjectFeature(
          icon: Icons.qr_code_scanner,
          label: L18n('QR / NFC', 'QR / NFC'),
        ),
        ProjectFeature(
          icon: Icons.translate,
          label: L18n('AR · EN', 'عربي · إنجليزي'),
        ),
        ProjectFeature(
          icon: Icons.auto_stories_outlined,
          label: L18n('Worship', 'العبادات'),
        ),
      ],
      gradient: [Color(0xFF0F172A), Color(0xFF1E3A5F), Color(0xFF1E40AF)],
      accent: Color(0xFFFBBF24),
      coverImage: 'assets/images/haj/cover.webp',
    ),
    images: [
      'assets/images/haj/1.webp',
      'assets/images/haj/2.webp',
      'assets/images/haj/3.webp',
      'assets/images/haj/4.webp',
      'assets/images/haj/5.webp',
      'assets/images/haj/6.webp',
      'assets/images/haj/7.webp',
      'assets/images/haj/8.webp',
    ],
    apkUrl:
        'https://play.google.com/store/apps/details?id=sa.alrajhi.hajj&hl=en-US',
    repoUrl: 'https://apps.apple.com/sa/app/alrajhi-hajj/id6758082821',
    techs: ['Flutter', 'GetX', 'Odoo (ERP Backend)', 'Firebase', 'Dio'],
    statusLabel: _live,
    statusColor: Colors.green,
    impactHighlights: [
      L18n(
        'Two roles in one app — pilgrims (application, services, worship corner) and supervisors (QR/NFC, placement, attendance).',
        'دوران في تطبيق واحد — الحجاج (التقديم والخدمات وركن العبادات) والمشرفون (QR/NFC والتوزيع والحضور).',
      ),
      L18n(
        'Integrated with an Odoo ERP backend over REST APIs — handling applications, pilgrim records, and supervisor workflows.',
        'تكامل مع Odoo ERP عبر REST APIs — يتعامل مع طلبات التقديم وسجلات الحجاج ومهام المشرفين.',
      ),
      L18n(
        'Long form, no lost work — a multi-step Hajj application that saves itself as the pilgrim fills it in.',
        'نموذج طويل دون فقدان البيانات — طلب حج متعدد الخطوات يُحفظ تلقائيًا أثناء التعبئة.',
      ),
      L18n(
        'Two languages, two calendars — full Arabic and English with Hijri and Gregorian date pickers.',
        'لغتان وتقويمان — العربية والإنجليزية بالكامل، مع اختيار التاريخ الهجري والميلادي.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'saqqar',
    showcase: [
      'assets/images/saqqar/home.webp',
      'assets/images/saqqar/chat.webp',
      'assets/images/saqqar/apps.webp',
    ],
    featured: true,
    categories: [ProjectCategory.erp],
    title: L18n(
      'Saqqar Mobile — Odoo Operations Copilot',
      'صقّار موبايل — مساعد عمليات Odoo بالذكاء الاصطناعي',
    ),
    shortDescription: L18n(
      'The mobile companion to saqqaar.com — an AI agent that operates Odoo ERP systems. Connect your Odoo environments, then ask in plain language, by typing or voice, for reports, diagnostics or changes. The agent works against the live system and every risky change waits for your explicit approval — in the chat or from Apple Watch. Bilingual with full RTL. Live on the App Store and Google Play.',
      'التطبيق المحمول لـ saqqaar.com، وهو وكيل ذكاء اصطناعي يشغّل أنظمة Odoo ERP. اربط بيئات Odoo الخاصة بك، ثم اطلب بلغتك العادية، كتابةً أو صوتًا، تقارير أو تشخيصًا أو تعديلات. يعمل الوكيل على النظام الفعلي، وكل تغيير حساس ينتظر موافقتك الصريحة، من المحادثة أو من Apple Watch. يدعم العربية والإنجليزية بالكامل. منشور على App Store وGoogle Play.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'SQ',
      appName: L18n('Saqqar', 'صقّار'),
      subtitle: L18n(
        'Your Odoo copilot, in your pocket.',
        'مساعدك الذكي لإدارة Odoo من جيبك.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.smart_toy_outlined,
          label: L18n('AI Agent', 'وكيل ذكي'),
        ),
        ProjectFeature(
          icon: Icons.verified_user_outlined,
          label: L18n('Approvals', 'موافقات'),
        ),
        ProjectFeature(
          icon: Icons.mic_none_outlined,
          label: L18n('Voice', 'صوت'),
        ),
        ProjectFeature(
          icon: Icons.lock_outlined,
          label: L18n('Credentials Vault', 'خزنة الاعتماد'),
        ),
        ProjectFeature(
          icon: Icons.monitor_heart_outlined,
          label: L18n('Business Pulse', 'نبض الأعمال'),
        ),
        ProjectFeature(
          icon: Icons.watch_outlined,
          label: L18n('Apple Watch', 'Apple Watch'),
        ),
      ],
      gradient: [Color(0xFF05070D), Color(0xFF12307F), Color(0xFF2F63FF)],
      accent: Color(0xFF7EA2FF),
      coverImage: 'assets/images/saqqar/saqqar_cover.webp',
    ),
    images: [
      'assets/images/saqqar/home.webp',
      'assets/images/saqqar/chat.webp',
      'assets/images/saqqar/apps.webp',
      'assets/images/saqqar/schedule.webp',
      'assets/images/saqqar/chats.webp',
      'assets/images/saqqar/preferences.webp',
      'assets/images/saqqar/plans.webp',
      'assets/images/saqqar/pricing.webp',
      'assets/images/saqqar/workspace.webp',
      'assets/images/saqqar/trial.webp',
      'assets/images/saqqar/apps_more.webp',
      'assets/images/saqqar/tasks.webp',
      'assets/images/saqqar/notifications.webp',
      'assets/images/saqqar/devices.webp',
      'assets/images/saqqar/sections.webp',
      'assets/images/saqqar/files.webp',
    ],
    apkUrl:
        'https://play.google.com/store/apps/details?id=sa.com.digitalharbor.saqqar',
    repoUrl: 'https://apps.apple.com/eg/app/saqqar-odoo-copilot/id6784956650',
    websiteUrl: 'https://saqqaar.com',
    techs: [
      'Flutter',
      'Bloc / Cubit',
      'go_router',
      'Dio',
      'Firebase (FCM)',
      'Odoo (ERP Backend)',
      'Sentry',
    ],
    statusLabel: _live,
    statusColor: Colors.green,
    impactHighlights: [
      L18n(
        'AI agent on a live ERP — plain-language requests (text or voice) run against the real Odoo system, and every risky change goes through an approval gate, inline in chat or from Apple Watch.',
        'وكيل ذكاء اصطناعي على نظام ERP فعلي — تُنفَّذ الطلبات المكتوبة أو الصوتية على نظام Odoo الحقيقي، وكل تغيير حساس يمر بموافقة من المحادثة أو من Apple Watch.',
      ),
      L18n(
        'Business Pulse dashboard cards for seven domains — accounting, finance, HR, inventory, purchasing, manufacturing and quality — each with one-tap requests to the agent.',
        'بطاقات Business Pulse لسبعة مجالات — المحاسبة والمالية والموارد البشرية والمخزون والمشتريات والتصنيع والجودة، وفي كل بطاقة أزرار ترسل الطلب إلى الوكيل بضغطة واحدة.',
      ),
      L18n(
        'Deep native integration — Share Extension and share-to-app from WhatsApp and Photos, an Apple Watch app with Complication, Universal / App Links, and FCM notifications with separate channels.',
        'تكامل عميق مع نظام الهاتف — استقبال الملفات من واتساب والصور، وتطبيق لساعة Apple Watch، وروابط تفتح التطبيق مباشرة، وإشعارات FCM بقنوات منفصلة.',
      ),
      L18n(
        'Credentials vault — schema-driven storage for projects and Odoo environments with Test Connection, plus biometric lock and tokens kept in Keychain / Keystore.',
        'خزنة بيانات اعتماد للمشاريع وبيئات Odoo — مع اختبار الاتصال، وقفل بالبصمة، ورموز دخول محفوظة في Keychain وKeystore.',
      ),
      L18n(
        'Fully bilingual — Arabic RTL and English with dark and light themes, voice-to-text in both languages, and Sentry crash reporting without personal data.',
        'العربية والإنجليزية بالكامل — مع مظهر داكن وفاتح، وتحويل الصوت إلى نص باللغتين، ومتابعة الأخطاء عبر Sentry دون بيانات شخصية.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'shubbak',
    showcase: [
      'assets/images/shubbak/1.webp',
      'assets/images/shubbak/2.webp',
    ],
    screenStyle: ScreenStyle.window,
    featured: true,
    categories: [ProjectCategory.desktop, ProjectCategory.offline],
    title: L18n(
      'Shubbak — Cinema Box Office System',
      'شبّاك — نظام شباك تذاكر السينما',
    ),
    shortDescription: L18n(
      'A Windows box-office system for cinemas, delivered to a real client. The cashier picks a show, taps seats on a live hall map and prints the ticket in seconds, all without internet. An online edition receives website bookings live over WebSockets.',
      'نظام ويندوز لشباك تذاكر السينما، سُلّم لعميل حقيقي. يختار الموظف العرض، ويحدد المقاعد على خريطة القاعة، ويطبع التذكرة في ثوانٍ، وكل ذلك دون إنترنت. أما النسخة المتصلة فتستقبل حجوزات الموقع لحظيًا عبر WebSockets.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'SH',
      appName: L18n('Shubbak', 'شبّاك'),
      subtitle: L18n('Cinema box office for Windows.', 'شباك تذاكر السينما على ويندوز.'),
      features: [
        ProjectFeature(
          icon: Icons.event_seat_outlined,
          label: L18n('Seat Map', 'خريطة المقاعد'),
        ),
        ProjectFeature(
          icon: Icons.print_outlined,
          label: L18n('Ticket Printing', 'طباعة التذاكر'),
        ),
        ProjectFeature(
          icon: Icons.bar_chart_rounded,
          label: L18n('Reports', 'التقارير'),
        ),
      ],
      gradient: [Color(0xFF0B0C12), Color(0xFF2A0D12), Color(0xFF7F1D1D)],
      accent: Color(0xFFF5B03A),
      coverImage: 'assets/images/shubbak/cover.webp',
    ),
    images: [
      'assets/images/shubbak/1.webp',
      'assets/images/shubbak/2.webp',
      'assets/images/shubbak/3.webp',
      'assets/images/shubbak/4.webp',
      'assets/images/shubbak/5.webp',
      'assets/images/shubbak/6.webp',
      'assets/images/shubbak/7.webp',
    ],
    techs: [
      'Flutter Desktop',
      'Riverpod',
      'Drift (SQLite)',
      'WebSockets',
      'Win32 / FFI',
      'PDF & Excel',
    ],
    statusLabel: L18n('Delivered to client · Windows', 'سُلّم لعميل · Windows'),
    statusColor: Color(0xFFFBBF24),
    impactHighlights: [
      L18n(
        'Complete box-office flow — live seat map, temporary holds, cash or card, ticket printing, cancellation and reprint.',
        'دورة شباك كاملة — خريطة مقاعد حية، وحجز مؤقت، ودفع نقدي أو بالبطاقة، وطباعة التذكرة وإلغاؤها وإعادة طباعتها.',
      ),
      L18n(
        'Works on old hardware — runs on Windows 7 and later, on the computers the cinema already owns.',
        'يعمل على الأجهزة القديمة — من Windows 7 فما بعده، وعلى الأجهزة الموجودة لدى السينما أصلًا.',
      ),
      L18n(
        'Shift closing — cash count, tax breakdown and reports by hall and film, exported to Excel and PDF.',
        'إقفال الوردية — جرد النقدية وتفصيل الضرائب، وتقارير حسب القاعة والفيلم، مع تصدير Excel وPDF.',
      ),
      L18n(
        'Online edition — a self-healing WebSocket connection, so a dropped network never loses a booking.',
        'نسخة متصلة بالإنترنت — اتصال WebSocket يعيد الاتصال تلقائيًا، فلا يضيع أي حجز عند انقطاع الشبكة.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'hr',
    categories: [ProjectCategory.erp],
    title: L18n(
      'HR — Employee Self-Service for Odoo',
      'HR — الخدمة الذاتية للموظفين على Odoo',
    ),
    shortDescription: L18n(
      'A bilingual (Arabic-first, RTL) employee self-service app for companies running Odoo. Employees see their day at a glance, check in and out with location, review attendance and weekly hours, check leave balances and submit requests, handle approvals, and reach payroll, calendar, public holidays, colleagues, directory, documents and expenses from one place. Managers and HR still review requests inside Odoo. Live on the App Store and Google Play.',
      'تطبيق خدمة ذاتية للموظفين في الشركات التي تستخدم Odoo، بالعربية أولًا ثم الإنجليزية. يرى الموظف يومه من الشاشة الرئيسية، ويسجّل حضوره وانصرافه بالموقع، ويراجع ساعات الأسبوع وأرصدة الإجازات، ويقدّم طلباته ويتابع الموافقات، ويصل إلى الرواتب والتقويم والعطلات الرسمية ودليل الزملاء والمستندات والمصروفات من مكان واحد. ويراجع المديرون والموارد البشرية الطلبات من داخل Odoo. منشور على App Store وGoogle Play.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'HR',
      appName: L18n('HR', 'الموارد البشرية'),
      subtitle: L18n(
        'Your HR requests, in your pocket.',
        'طلبات الموارد البشرية في جيبك.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.dashboard_outlined,
          label: L18n('Dashboard', 'الرئيسية'),
        ),
        ProjectFeature(
          icon: Icons.fingerprint_outlined,
          label: L18n('Attendance', 'الحضور'),
        ),
        ProjectFeature(
          icon: Icons.beach_access_outlined,
          label: L18n('Leave', 'الإجازات'),
        ),
        ProjectFeature(
          icon: Icons.receipt_long_outlined,
          label: L18n('Payroll', 'الرواتب'),
        ),
        ProjectFeature(
          icon: Icons.fact_check_outlined,
          label: L18n('Approvals', 'الموافقات'),
        ),
        ProjectFeature(
          icon: Icons.translate,
          label: L18n('AR · EN', 'عربي · إنجليزي'),
        ),
      ],
      gradient: [Color(0xFF0C0F14), Color(0xFF0C1329), Color(0xFF1565C0)],
      accent: Color(0xFF7CB1FF),
      coverImage: 'assets/images/hr/cover.webp',
    ),
    images: [
      'assets/images/hr/Screenshot_1786433069.webp',
      'assets/images/hr/Screenshot_1786433073.webp',
      'assets/images/hr/Screenshot_1786433088.webp',
      'assets/images/hr/Screenshot_1786433144.webp',
    ],
    apkUrl:
        'https://play.google.com/store/apps/details?id=net.digitalharbor.hr',
    repoUrl: 'https://apps.apple.com/us/app/hrms-dh/id6800236795',
    techs: [
      'Flutter',
      'Bloc / Cubit',
      'get_it (DI)',
      'Dio',
      'Odoo 18 (JSON-RPC)',
      'flutter_localizations',
      'Sentry',
      'Clean Architecture',
    ],
    statusLabel: _live,
    statusColor: Colors.green,
    impactHighlights: [
      L18n(
        'Real Odoo 18 integration — one JSON-RPC layer over Dio with a session-cookie interceptor and error mapping; the employee identity is decided by the server from the session.',
        'تكامل فعلي مع Odoo 18 — طبقة JSON-RPC موحّدة فوق Dio تدير الجلسة وتترجم الأخطاء، ويحدد الخادم هوية الموظف من الجلسة نفسها.',
      ),
      L18n(
        'Employee self-service in one app — Dashboard, location-aware Attendance with weekly hours, Leave balances and requests, Payroll, Approvals, Calendar, Public holidays, Colleagues, Directory, Documents and Expenses.',
        'خدمة ذاتية كاملة في تطبيق واحد — الحضور بالموقع وساعات الأسبوع، وأرصدة الإجازات وطلباتها، والرواتب والموافقات والتقويم والعطلات الرسمية ودليل الزملاء والمستندات والمصروفات.',
      ),
      L18n(
        'Dynamic approval forms — fields (amount, dates, location, quantity, reference) are driven by flags on each Odoo category, validated locally and again before submit.',
        'نماذج موافقات ديناميكية — تتحدد الحقول (المبلغ والتواريخ والموقع والكمية والمرجع) من إعدادات كل فئة في Odoo، مع تحقق محلي وآخر قبل الإرسال.',
      ),
      L18n(
        'Fully bilingual — RTL / LTR flip, Cairo typography and complete light and dark Material 3 themes.',
        'العربية والإنجليزية بالكامل — انعكاس كامل للاتجاه، وخط Cairo، ومظهران فاتح وداكن وفق Material 3.',
      ),
      L18n(
        'Secure by design — session stored in secure storage, HTTPS-only origin, and Sentry crash reporting enabled only when a DSN is supplied at build time.',
        'آمن من التصميم — الجلسة في تخزين آمن، واتصال عبر HTTPS فقط، ولا تعمل متابعة الأخطاء عبر Sentry إلا إذا فُعّلت وقت البناء.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'field-visits',
    featured: true,
    showcase: [
      'assets/images/visits/Screenshot_1786260328.webp',
      'assets/images/visits/Screenshot_1786260349.webp',
      'assets/images/visits/Screenshot_1786260340.webp',
    ],
    categories: [ProjectCategory.erp, ProjectCategory.offline],
    title: L18n(
      'Field Visits — GPS-verified Visit Management',
      'الزيارات الميدانية — إدارة زيارات موثّقة بالموقع',
    ),
    shortDescription: L18n(
      'A work tool for sales reps and technicians who visit customers, and for the managers who review those visits. Each visit starts and ends with a GPS-stamped check-in measured against the customer location, and the route is recorded on the map. Visits go through an approval workflow with push notifications, and offline actions are queued and sent when the connection returns. Connects to the company own Odoo server. Bilingual with full RTL.',
      'أداة عمل للمندوبين والفنيين الذين يزورون العملاء، وللمديرين الذين يراجعون تلك الزيارات. تبدأ كل زيارة وتنتهي بتسجيل موقع GPS يُقارَن بموقع العميل، ويُسجَّل مسارها ويُعرض على الخريطة. تمر الزيارات بدورة اعتماد مع إشعارات فورية، وتُحفظ الإجراءات التي تتم دون إنترنت وتُرسل تلقائيًا عند عودة الاتصال. يتصل بخادم Odoo الخاص بالشركة، ويدعم العربية والإنجليزية بالكامل.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'FV',
      appName: L18n('Field Visits', 'الزيارات الميدانية'),
      subtitle: L18n(
        'GPS-verified field visits, tracked and approved.',
        'زيارات ميدانية موثّقة بالموقع ومعتمدة بسهولة.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.location_on_outlined,
          label: L18n('GPS Check-in', 'تسجيل بالموقع'),
        ),
        ProjectFeature(
          icon: Icons.route_outlined,
          label: L18n('Visit Route', 'مسار الزيارة'),
        ),
        ProjectFeature(
          icon: Icons.fact_check_outlined,
          label: L18n('Approvals', 'دورة الاعتماد'),
        ),
        ProjectFeature(
          icon: Icons.cloud_off_outlined,
          label: L18n('Offline Queue', 'عمل دون اتصال'),
        ),
        ProjectFeature(
          icon: Icons.insights_outlined,
          label: L18n('Manager Dashboard', 'لوحة المدير'),
        ),
        ProjectFeature(
          icon: Icons.notifications_active_outlined,
          label: L18n('Push Alerts', 'الإشعارات'),
        ),
      ],
      gradient: [Color(0xFF091731), Color(0xFF1E2A6E), Color(0xFF3FBFD9)],
      accent: Color(0xFF3FBFD9),
      coverImage: 'assets/images/visits/cover.webp',
    ),
    images: [
      'assets/images/visits/Screenshot_1786260328.webp',
      'assets/images/visits/Screenshot_1786260334.webp',
      'assets/images/visits/Screenshot_1786260340.webp',
      'assets/images/visits/Screenshot_1786260349.webp',
      'assets/images/visits/Screenshot_1786260427.webp',
    ],
    apkUrl:
        'https://play.google.com/store/apps/details?id=net.digitalharbor.visits',
    repoUrl: 'https://apps.apple.com/us/app/dhvisitsksa/id6793164809',
    techs: [
      'Flutter',
      'Bloc / Cubit',
      'go_router',
      'Dio',
      'Odoo (JSON-RPC + REST)',
      'flutter_map (OpenStreetMap)',
      'geolocator',
      'Firebase (FCM)',
      'get_it',
    ],
    statusLabel: _live,
    statusColor: Colors.green,
    impactHighlights: [
      L18n(
        'GPS verification and route capture — each visit is checked against the customer location, and the route is recorded only during an active visit with explicit user consent, using a native Android foreground service and iOS background location.',
        'توثيق بالموقع وتسجيل للمسار — تُقارَن كل زيارة بموقع العميل، ولا يُسجَّل المسار إلا أثناء الزيارة وبموافقة المستخدم الصريحة، على Android وiOS.',
      ),
      L18n(
        'Visit approval workflow — submit, approve, reject, reschedule or cancel, with participant approvals and FCM push notifications that deep-link straight to the visit.',
        'دورة اعتماد للزيارات — تقديم واعتماد ورفض وإعادة جدولة وإلغاء، مع موافقات المشاركين وإشعارات تفتح الزيارة مباشرة.',
      ),
      L18n(
        'Offline-first actions — start and end actions taken without a connection are stored on the device and replayed automatically; GPS points are uploaded in batches.',
        'إجراءات تعمل دون إنترنت — يُحفظ بدء الزيارة وإنهاؤها على الجهاز ويُرسلان تلقائيًا، وتُرفع نقاط الموقع على دفعات.',
      ),
      L18n(
        'Manager tools — dashboard with KPIs and a live map of running visits, weekly chart, on-time leaderboard, a review queue and customer map with one-tap call, email and directions.',
        'أدوات المدير — لوحة مؤشرات أداء، وخريطة للزيارات الجارية، ورسم أسبوعي، وترتيب حسب الالتزام، وقائمة مراجعة، وخريطة عملاء للاتصال والمراسلة والاتجاهات بضغطة واحدة.',
      ),
      L18n(
        'Per-company Odoo server — set at runtime on a setup screen, role-aware UI for employees and managers, and bilingual RTL / LTR with Light, Dark and System themes.',
        'خادم Odoo مستقل لكل شركة — يُحدَّد من شاشة إعداد، مع واجهة حسب الدور (موظف أو مدير)، ودعم العربية والإنجليزية، ومظهر فاتح وداكن وتلقائي.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'dh-sprints',
    categories: [ProjectCategory.erp],
    title: L18n(
      'DH Sprints — Odoo Projects & Tasks Companion',
      'DH Sprints — تطبيق مهام ومشاريع أودو',
    ),
    shortDescription: L18n(
      'A bilingual (Arabic / English) mobile companion for teams that run their work on Odoo. It connects directly to your own Odoo server over JSON-RPC — no intermediate backend. Manage projects, tasks, timesheets and discussions from your phone, with a Kanban board, calendar, timeline, reports and global search. Live on the App Store and Google Play.',
      'تطبيق موبايل بالعربية والإنجليزية للفرق التي تدير عملها على Odoo. يتصل مباشرة بخادم Odoo الخاص بالشركة عبر JSON-RPC دون خادم وسيط. يتيح إدارة المشاريع والمهام وسجلات الوقت والنقاشات من الهاتف، مع لوحة كانبان وتقويم وجدول زمني وتقارير وبحث شامل. منشور على App Store وGoogle Play.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'DH',
      appName: L18n('DH Sprints', 'DH Sprints'),
      subtitle: L18n(
        'Your Odoo projects and tasks, in your pocket.',
        'مشاريع ومهام أودو في جيبك.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.view_kanban_rounded,
          label: L18n('Kanban', 'كانبان'),
        ),
        ProjectFeature(
          icon: Icons.task_alt_rounded,
          label: L18n('My Tasks', 'مهامي'),
        ),
        ProjectFeature(
          icon: Icons.timer_rounded,
          label: L18n('Timesheets', 'سجلات الوقت'),
        ),
        ProjectFeature(
          icon: Icons.bar_chart_rounded,
          label: L18n('Reports', 'التقارير'),
        ),
        ProjectFeature(
          icon: Icons.calendar_month_rounded,
          label: L18n('Calendar', 'التقويم'),
        ),
        ProjectFeature(
          icon: Icons.fingerprint_rounded,
          label: L18n('Biometric Lock', 'قفل بالبصمة'),
        ),
      ],
      gradient: [Color(0xFF161C4D), Color(0xFF232C73), Color(0xFF0E96A4)],
      accent: Color(0xFF18C0D1),
      coverImage: 'assets/images/sprints/cover.webp',
    ),
    images: [
      'assets/images/sprints/Screenshot_1783863008.webp',
      'assets/images/sprints/Screenshot_1783863014.webp',
      'assets/images/sprints/Screenshot_1783863021.webp',
      'assets/images/sprints/Screenshot_1783863046.webp',
      'assets/images/sprints/Screenshot_1783863050.webp',
      'assets/images/sprints/Screenshot_1783863053.webp',
    ],
    apkUrl:
        'https://play.google.com/store/apps/details?id=net.digitalharbor.odoo_tasks',
    repoUrl: 'https://apps.apple.com/us/app/dh-sprints/id6795838837',
    techs: [
      'Flutter',
      'Bloc / Cubit',
      'Odoo (JSON-RPC)',
      'Material 3',
      'Sentry',
      'Feature-first MVVM',
    ],
    statusLabel: _live,
    statusColor: Colors.green,
    impactHighlights: [
      L18n(
        'Direct Odoo integration with no intermediate backend — works with any Odoo server by entering its URL, with automatic database discovery and nothing hard-coded.',
        'تكامل مباشر مع Odoo دون خادم وسيط — يعمل مع أي خادم بإدخال عنوانه، ويكتشف قاعدة البيانات تلقائيًا دون قيم مكتوبة في الكود.',
      ),
      L18n(
        'Full task workflow — Kanban with drag-and-drop between stages, My Tasks with swipe actions, task workspace (details, time, discussion), subtasks and attachments.',
        'دورة عمل كاملة للمهام — لوحة كانبان بسحب المهام بين المراحل، وقائمة مهامي بإجراءات سريعة، وتفاصيل المهمة ووقتها ونقاشها، ومهام فرعية ومرفقات.',
      ),
      L18n(
        'Fully bilingual — Arabic RTL and English with light and dark themes, plus calendar, timeline, reports powered by Odoo read_group, and global search.',
        'العربية والإنجليزية بالكامل — وضع فاتح وداكن، إضافة إلى التقويم والجدول الزمني والتقارير المجمّعة من Odoo والبحث الشامل.',
      ),
      L18n(
        'Security & reliability — biometric lock, session in secure storage, read cache with a connectivity banner, and privacy-first Sentry error monitoring.',
        'أمان واعتمادية — قفل بالبصمة، وجلسة في تخزين آمن، ونسخة محلية للقراءة مع شريط لحالة الاتصال، ومتابعة أخطاء عبر Sentry دون بيانات تعريفية.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'sijil-it',
    categories: [ProjectCategory.erp, ProjectCategory.offline],
    title: L18n(
      'Sijil IT — IT Asset Management for Odoo',
      'سِجل IT — إدارة الأصول التقنية على Odoo',
    ),
    shortDescription: L18n(
      'A bilingual (Arabic / English) mobile app for managing company IT assets — laptops, monitors, phones and more. It talks directly to the company Odoo instance over XML-RPC, so the team works on the records they already use, with no extra server or second database. Scan, assign, hand over, audit and track devices, and follow maintenance requests. Live on the App Store and Google Play.',
      'تطبيق موبايل بالعربية والإنجليزية لإدارة الأصول التقنية في الشركات، من حواسيب وشاشات وهواتف وغيرها. يتصل مباشرة بنظام Odoo الخاص بالشركة عبر XML-RPC، فيعمل الفريق على السجلات نفسها دون خادم إضافي أو قاعدة بيانات ثانية. يتيح مسح الأجهزة وتسليمها واستلامها وجردها ومتابعة طلبات الصيانة. منشور على App Store وGoogle Play.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'SJ',
      appName: L18n('Sijil IT', 'سِجل IT'),
      subtitle: L18n(
        'IT assets in your pocket, live from Odoo.',
        'أصولك التقنية في جيبك، مباشرة من Odoo.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.dashboard_outlined,
          label: L18n('Dashboard', 'لوحة المؤشرات'),
        ),
        ProjectFeature(
          icon: Icons.qr_code_scanner,
          label: L18n('QR Scan', 'مسح الباركود'),
        ),
        ProjectFeature(
          icon: Icons.inventory_2_outlined,
          label: L18n('Assets', 'الأصول'),
        ),
        ProjectFeature(
          icon: Icons.swap_horiz,
          label: L18n('Handover', 'التسليم والاستلام'),
        ),
        ProjectFeature(
          icon: Icons.fact_check_outlined,
          label: L18n('Audit', 'الجرد'),
        ),
        ProjectFeature(
          icon: Icons.build_circle_outlined,
          label: L18n('Maintenance', 'الصيانة'),
        ),
      ],
      gradient: [Color(0xFF0B1226), Color(0xFF16255C), Color(0xFF4C82F7)],
      accent: Color(0xFF2FE3A8),
      coverImage: 'assets/images/sijil/cover.webp',
    ),
    images: [
      'assets/images/sijil/Screenshot_1788436818.webp',
      'assets/images/sijil/Screenshot_1788436834.webp',
      'assets/images/sijil/Screenshot_1788436978.webp',
      'assets/images/sijil/Screenshot_1788436950.webp',
    ],
    apkUrl:
        'https://play.google.com/store/apps/details?id=net.digitalharbor.sijilit',
    repoUrl: 'https://apps.apple.com/us/app/sijil-it/id6805446716',
    techs: [
      'Flutter',
      'Bloc / Cubit',
      'get_it (DI)',
      'go_router',
      'Odoo (XML-RPC)',
      'Hive',
      'Clean Architecture',
      'Sentry',
    ],
    statusLabel: _live,
    statusColor: Colors.green,
    impactHighlights: [
      L18n(
        'Direct Odoo integration with no addon or middleware — standard models over XML-RPC, adapting at runtime to Odoo 17, 18 and 19 and hiding features whose Odoo apps are not installed.',
        'تكامل مباشر مع Odoo دون إضافات أو وسيط — نماذج قياسية عبر XML-RPC، ويتكيّف مع Odoo 17 و18 و19 ويخفي المزايا التي لم تُثبَّت تطبيقاتها.',
      ),
      L18n(
        'Complete asset lifecycle — QR / barcode scanning, create and search (including voice), handover and return with an on-screen signature, field audits, maintenance requests with photos, and PDF / CSV export.',
        'دورة حياة كاملة للأصل — مسح QR والباركود، وإنشاء وبحث (ومنه البحث الصوتي)، وتسليم واستلام بتوقيع إلكتروني، وجرد ميداني، وطلبات صيانة بالصور، وتصدير PDF وCSV.',
      ),
      L18n(
        'Offline-first handover — local cache plus an ordered write queue for assign, return and status changes, syncing automatically when the connection returns.',
        'تسليم يعمل دون إنترنت — نسخة محلية وقائمة انتظار مرتّبة لعمليات التسليم والاستلام وتغيير الحالة، تتزامن تلقائيًا عند عودة الاتصال.',
      ),
      L18n(
        'Fully bilingual — Arabic RTL and English with light and dark themes and phone and tablet layouts, plus Clean Architecture with Cubit view-models.',
        'العربية والإنجليزية بالكامل — وضع فاتح وداكن وتصميم للهاتف والجهاز اللوحي، وبنية Clean Architecture مع Cubit.',
      ),
      L18n(
        'Security first — credentials in Keychain / encrypted storage, biometric or device-PIN lock, sanitized logs, and HTTPS by default.',
        'الأمان أولًا — بيانات الاعتماد في Keychain أو تخزين مشفّر، وقفل بالبصمة أو رمز الجهاز، وسجلات منقّاة من البيانات الحساسة، واتصال HTTPS افتراضيًا.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'rack-design',
    categories: [ProjectCategory.ar],
    title: L18n(
      'Rack Design — AR Preview for Datacenter Designs',
      'Rack Design — معاينة تصميمات مراكز البيانات بالواقع المعزز',
    ),
    shortDescription: L18n(
      'A companion app for RD (Rack Designer), Digital Harbor datacenter design tool. Open a layout in RD, choose Preview in AR, and scan the QR code — the 3D model (GLB) is downloaded and placed on the real floor at true 1:1 size, so engineers and clients can walk around a rack or container before it is built. Short on floor space? Show it at a reduced preview scale. Phones without AR get an interactive 3D viewer. No account needed. Bilingual with full RTL. Live on the App Store and Google Play.',
      'تطبيق مرافق لأداة RD (Rack Designer) من Digital Harbor لتصميم مراكز البيانات. افتح تصميمك في RD واختر المعاينة بالواقع المعزز وامسح رمز QR، فيظهر النموذج ثلاثي الأبعاد على أرض الغرفة الحقيقية بحجمه الفعلي 1:1، ويستطيع المهندس أو العميل أن يدور حول الخزانة أو الحاوية قبل تنفيذها. وللمساحات الصغيرة مقاييس معاينة مصغّرة، وللهواتف التي لا تدعم AR عارض ثلاثي الأبعاد تفاعلي. دون حساب، وبالعربية والإنجليزية. منشور على App Store وGoogle Play.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'RD',
      appName: L18n('Rack Design', 'Rack Design'),
      subtitle: L18n(
        'Your datacenter design, standing on the floor in AR.',
        'تصميم مركز البيانات أمامك بالواقع المعزز.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.qr_code_scanner,
          label: L18n('QR Scan', 'مسح QR'),
        ),
        ProjectFeature(
          icon: Icons.view_in_ar_rounded,
          label: L18n('True-Scale AR', 'AR بالحجم الحقيقي'),
        ),
        ProjectFeature(
          icon: Icons.straighten,
          label: L18n('Preview Scales', 'مقاييس المعاينة'),
        ),
        ProjectFeature(
          icon: Icons.threed_rotation,
          label: L18n('3D Viewer', 'عارض 3D'),
        ),
        ProjectFeature(
          icon: Icons.ios_share,
          label: L18n('Share Photo', 'مشاركة صورة'),
        ),
        ProjectFeature(
          icon: Icons.translate,
          label: L18n('AR · EN · RTL', 'عربي · إنجليزي · RTL'),
        ),
      ],
      gradient: [Color(0xFF0B1014), Color(0xFF0F766E), Color(0xFF5EEAD4)],
      accent: Color(0xFF5EEAD4),
      coverImage: 'assets/images/rack/cover.webp',
    ),
    images: [
      'assets/images/rack/true_size.webp',
      'assets/images/rack/scan.webp',
      'assets/images/rack/place.webp',
      'assets/images/rack/size.webp',
      'assets/images/rack/scales.webp',
    ],
    apkUrl:
        'https://play.google.com/store/apps/details?id=com.Digitalharbor.Design',
    repoUrl: 'https://apps.apple.com/us/app/rack-design-ai/id6796253857',
    websiteUrl: 'https://rackdesign.ai',
    techs: [
      'Flutter',
      'ARCore / ARKit',
      'model_viewer_plus (WebGL)',
      'mobile_scanner',
      'Dio',
      'Sentry',
    ],
    statusLabel: _live,
    statusColor: Colors.green,
    impactHighlights: [
      L18n(
        'True-scale AR — the rack or container is placed on a detected floor plane at 1:1 size, with six preview scales for tight rooms. The scale is applied to the GLB geometry itself, because the AR plugin applies it inconsistently across platforms.',
        'واقع معزز بالحجم الحقيقي — توضع الخزانة أو الحاوية على الأرض المكتشفة بحجم 1:1، مع ستة مقاييس معاينة للغرف الضيقة. يُطبَّق المقياس على هندسة ملف GLB نفسه، لأن الإضافة البرمجية تطبّقه بشكل غير متسق بين المنصتين.',
      ),
      L18n(
        'Graceful degradation — when a device does not support ARCore, or it cannot be installed, the app switches to an interactive 3D viewer with drag and pinch instead of an error screen.',
        'بديل سلس — إذا كان الجهاز لا يدعم ARCore أو تعذّر تثبيته، ينتقل التطبيق إلى عارض ثلاثي الأبعاد بالسحب والتكبير بدل شاشة خطأ.',
      ),
      L18n(
        'Frictionless entry — scan the QR code or paste a link, with App Links / Universal Links, no account and no sign-up; the model is validated as a complete GLB before it is shown.',
        'دخول بلا تعقيد — مسح QR أو لصق الرابط، دون حساب أو تسجيل، مع التحقق من اكتمال ملف GLB قبل عرضه.',
      ),
      L18n(
        'Structured error handling — around 17 translated failure types, each with a title, a cause, a fix step and a support code tied to Sentry events.',
        'معالجة منظّمة للأخطاء — نحو 17 نوعًا من الأخطاء المترجمة، لكل منها عنوان وسبب وخطوة حل ورمز دعم مرتبط بأحداث Sentry.',
      ),
      L18n(
        'Fully bilingual — Arabic RTL and English with light and dark themes, and widget tests that render every screen at four sizes in both languages.',
        'العربية والإنجليزية بالكامل — وضع فاتح وداكن، واختبارات تعرض كل الشاشات بأربعة أحجام وباللغتين.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'mandoob',
    categories: [ProjectCategory.erp, ProjectCategory.offline],
    title: L18n(
      'Mandoob — Offline-First Field Sales',
      'مندوب — مبيعات ميدانية تعمل بدون إنترنت',
    ),
    shortDescription: L18n(
      'The field-sales app of a Saudi concrete company. A sales rep manages customers, follows the pipeline, sends quotations and books concrete deliveries from the phone. It keeps working offline and syncs with Odoo when the connection returns.',
      'تطبيق المبيعات الميدانية لشركة خرسانة سعودية. يدير المندوب عملاءه، ويتابع الفرص، ويرسل عروض الأسعار، ويحجز صبّات الخرسانة من هاتفه. يعمل دون إنترنت ويتزامن مع Odoo فور عودة الاتصال.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'MN',
      appName: L18n('Mandoob', 'مندوب'),
      subtitle: L18n('Sales, customers and bookings.', 'مبيعات وعملاء وحجوزات.'),
      features: [
        ProjectFeature(
          icon: Icons.view_kanban_outlined,
          label: L18n('Pipeline', 'الفرص'),
        ),
        ProjectFeature(
          icon: Icons.request_quote_outlined,
          label: L18n('Quotations', 'عروض الأسعار'),
        ),
        ProjectFeature(
          icon: Icons.local_shipping_outlined,
          label: L18n('Bookings', 'الحجوزات'),
        ),
      ],
      gradient: [Color(0xFF04282E), Color(0xFF0C5F68), Color(0xFF0F766E)],
      accent: Color(0xFFF5A800),
      coverImage: 'assets/images/mandoob/cover.webp',
    ),
    images: [
      'assets/images/mandoob/1.webp',
      'assets/images/mandoob/2.webp',
      'assets/images/mandoob/3.webp',
      'assets/images/mandoob/4.webp',
      'assets/images/mandoob/5.webp',
      'assets/images/mandoob/6.webp',
    ],
    techs: [
      'Flutter',
      'Bloc / Cubit',
      'Clean Architecture',
      'SQLCipher',
      'Odoo (REST)',
      'flutter_map',
      'Sentry',
    ],
    statusLabel: L18n('Client project · iOS & Android', 'مشروع عميل · iOS وAndroid'),
    statusColor: Color(0xFFFBBF24),
    impactHighlights: [
      L18n(
        'Offline-first — every screen reads from an encrypted local database, and changes sync with Odoo in the background.',
        'يعمل دون إنترنت أولًا — تقرأ كل الشاشات من قاعدة بيانات محلية مشفّرة، وتتزامن التعديلات مع Odoo في الخلفية.',
      ),
      L18n(
        'The whole sales day in one place — overdue activities, open opportunities, quotations with PDF, and upcoming pours.',
        'يوم المبيعات كله في مكان واحد — الأنشطة المتأخرة، والفرص المفتوحة، وعروض الأسعار بصيغة PDF، والصبّات القادمة.',
      ),
      L18n(
        'Tested on every change — more than 2,500 automated tests run before a release is built.',
        'اختبار مع كل تعديل — أكثر من 2,500 اختبار آلي تعمل قبل بناء أي إصدار.',
      ),
      L18n(
        'Fully bilingual — Arabic and English with full RTL, biometric lock and dark mode.',
        'العربية والإنجليزية بالكامل — مع قفل بالبصمة ووضع داكن.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'pharmacy',
    categories: [ProjectCategory.offline],
    title: L18n(
      'Pharmacy Manager — Fully Offline',
      'إدارة الصيدلية — تعمل دون إنترنت بالكامل',
    ),
    shortDescription: L18n(
      'An Android app that runs a pharmacy from one phone: medicines and expiry dates, sales by barcode, purchases, a shortages notebook, and customer and supplier accounts. No server and no internet.',
      'تطبيق Android يدير الصيدلية من هاتف واحد: الأدوية وتواريخ الصلاحية، والبيع بالباركود، والمشتريات، وسجل النواقص، وحسابات العملاء والموردين. دون خادم ولا إنترنت.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'PH',
      appName: L18n('Pharmacy', 'إدارة الصيدلية'),
      subtitle: L18n('Stock, sales and accounts.', 'مخزون ومبيعات وحسابات.'),
      features: [
        ProjectFeature(
          icon: Icons.medication_outlined,
          label: L18n('Medicines', 'الأدوية'),
        ),
        ProjectFeature(
          icon: Icons.qr_code_scanner,
          label: L18n('Barcode', 'باركود'),
        ),
        ProjectFeature(
          icon: Icons.account_balance_wallet_outlined,
          label: L18n('Accounts', 'الحسابات'),
        ),
      ],
      gradient: [Color(0xFF04121F), Color(0xFF073B3A), Color(0xFF0F766E)],
      accent: Color(0xFF2DD4BF),
      coverImage: 'assets/images/pharmacy/cover.webp',
    ),
    images: [
      'assets/images/pharmacy/1.webp',
      'assets/images/pharmacy/2.webp',
      'assets/images/pharmacy/3.webp',
      'assets/images/pharmacy/4.webp',
      'assets/images/pharmacy/5.webp',
    ],
    techs: [
      'Flutter',
      'Bloc / Cubit',
      'Drift (SQLite)',
      'ML Kit (OCR)',
      'mobile_scanner',
      'Encrypted Backup',
    ],
    statusLabel: L18n('Client project · Android', 'مشروع عميل · Android'),
    statusColor: Color(0xFFFBBF24),
    impactHighlights: [
      L18n(
        'Load-tested — 5,000 medicines and 50,000 invoices, about two years of a busy pharmacy.',
        'اختبار تحمّل — 5,000 دواء و50,000 فاتورة، أي نحو سنتين من عمل صيدلية مزدحمة.',
      ),
      L18n(
        'Early warnings — shortages fill themselves in when stock runs low, and expiry alerts arrive before the loss does.',
        'تنبيهات مبكرة — تُسجَّل النواقص تلقائيًا عند انخفاض المخزون، وتصل تنبيهات الصلاحية قبل وقوع الخسارة.',
      ),
      L18n(
        'Adding a medicine is quick — scan the barcode or photograph the box and the name is read from it.',
        'إضافة الدواء سريعة — امسح الباركود أو صوّر العلبة ليُقرأ الاسم منها.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'alawaly',
    categories: [ProjectCategory.realEstate],
    title: L18n('Alawaly – Real Estate', 'العوالي — تطبيق عقاري'),
    shortDescription: L18n(
      'Real estate sales & rental platform with OTP authentication, multi-role accounts, admin dashboard, and bank financing integration. Live on the App Store and Google Play.',
      'منصة لبيع العقارات وتأجيرها، بتسجيل دخول برمز OTP وحسابات متعددة الأدوار ولوحة إدارة وتكامل مع التمويل البنكي. منشورة على App Store وGoogle Play.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'AL',
      appName: L18n('Alawaly', 'العوالي'),
      subtitle: L18n(
        'Real-estate platform for buying, renting & financing.',
        'منصة عقارية للشراء والتأجير والتمويل.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.home_work_outlined,
          label: L18n('Listings', 'العروض'),
        ),
        ProjectFeature(
          icon: Icons.map_outlined,
          label: L18n('Map Search', 'بحث بالخريطة'),
        ),
        ProjectFeature(
          icon: Icons.account_balance_outlined,
          label: L18n('Financing', 'تمويل'),
        ),
        ProjectFeature(
          icon: Icons.handshake_outlined,
          label: L18n('Multi-role', 'أدوار متعددة'),
        ),
      ],
      gradient: [Color(0xFF064E3B), Color(0xFF0F766E), Color(0xFF10B981)],
      accent: Color(0xFF34D399),
      coverImage: 'assets/images/alawaly/cover.webp',
    ),
    images: [
      'assets/images/alawaly/المشاريع.webp',
      'assets/images/alawaly/تفاصيل المشروع.webp',
      'assets/images/alawaly/تفاصيل الوحدة.webp',
      'assets/images/alawaly/نتائج البحث علي الخريطة2.webp',
      'assets/images/alawaly/sign up2.webp',
    ],
    apkUrl:
        'https://play.google.com/store/apps/details?id=com.bim.alawaly&hl=en-US',
    repoUrl:
        'https://apps.apple.com/us/app/alawaly-%D8%A7%D9%84%D8%B9%D9%88%D8%A7%D9%84%D9%8A/id6741167067',
    techs: ['Flutter', 'Laravel'],
    statusLabel: _live,
    statusColor: Colors.green,
    impactHighlights: [
      L18n(
        'Three roles — separate onboarding for clients, owners and agents.',
        'ثلاثة أدوار — تسجيل منفصل للعملاء والملاك والوكلاء.',
      ),
      L18n(
        'Financing — bank selection and role-based dashboards.',
        'التمويل — اختيار البنك ولوحات حسب الدور.',
      ),
      L18n(
        'Search on the map — multi-language search with map-based property filtering.',
        'البحث على الخريطة — بحث متعدد اللغات مع تصفية العقارات على الخريطة.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'e-commerce',
    categories: [ProjectCategory.ecommerce],
    title: L18n('E-Commerce App', 'تطبيق تجارة إلكترونية'),
    shortDescription: L18n(
      'E-commerce app: products, reviews, cart and real-time syncing via Supabase.',
      'تطبيق تجارة إلكترونية يضم المنتجات والمراجعات وسلة الشراء مع مزامنة فورية عبر Supabase.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'EC',
      appName: L18n('E-Commerce', 'تجارة إلكترونية'),
      subtitle: L18n(
        'Shop products, browse reviews & checkout in real time.',
        'تسوّق وراجع التقييمات وادفع بسهولة.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.storefront_outlined,
          label: L18n('Products', 'منتجات'),
        ),
        ProjectFeature(
          icon: Icons.shopping_cart_outlined,
          label: L18n('Cart', 'السلة'),
        ),
        ProjectFeature(
          icon: Icons.star_outline_rounded,
          label: L18n('Reviews', 'تقييمات'),
        ),
        ProjectFeature(
          icon: Icons.payment_outlined,
          label: L18n('Payments', 'دفع'),
        ),
      ],
      gradient: [Color(0xFF4C1D95), Color(0xFF6D28D9), Color(0xFFA855F7)],
      accent: Color(0xFFC4B5FD),
      coverImage: 'assets/images/ecommerce/cover.webp',
    ),
    images: [
      'assets/images/ecommerce/IMG-20250411-WA0101.webp',
      'assets/images/ecommerce/IMG-20250411-WA0090.webp',
      'assets/images/ecommerce/IMG-20250411-WA0088.webp',
      'assets/images/ecommerce/IMG-20250411-WA0096.webp',
      'assets/images/ecommerce/IMG-20250411-WA0099.webp',
      'assets/images/ecommerce/IMG-20250411-WA0104.webp',
    ],
    apkUrl:
        'https://drive.google.com/file/d/1yba65wJUIX7U2GLL6KZBKq-VDvyL71lK/view?usp=sharing',
    repoUrl: 'https://github.com/Engineer-Mostafa-Badr/E-commerce-App',
    techs: ['Flutter', 'Supabase'],
    statusLabel: L18n('Internal Demo', 'نسخة تجريبية'),
    statusColor: Colors.purple,
    impactHighlights: [
      L18n(
        'Realtime — cart and inventory stay in sync through Supabase.',
        'تحديث فوري — سلة الشراء والمخزون متزامنان عبر Supabase.',
      ),
      L18n(
        'Shopping flow — product reviews, filters and checkout.',
        'رحلة الشراء — تقييمات المنتجات والتصفية وصفحة الدفع.',
      ),
    ],
  ),
  ProjectItem(
    slug: 'captain-drive',
    categories: [ProjectCategory.rideHailing],
    title: L18n(
      'Captain Drive – Ride-Hailing Platform',
      'كابتن درايف — منصة طلب رحلات',
    ),
    shortDescription: L18n(
      'Captain Drive connects customers and owners (captains) on a single platform dedicated to passenger trips.',
      'منصة واحدة تصل العملاء بالكباتن، مخصصة لرحلات الركاب.',
    ),
    cover: ProjectCoverSpec(
      logoText: 'CD',
      appName: L18n('Captain Drive', 'كابتن درايف'),
      subtitle: L18n(
        'Ride-hailing connecting captains & passengers in real time.',
        'طلب رحلات يصل الكباتن بالركاب فورًا.',
      ),
      features: [
        ProjectFeature(
          icon: Icons.local_taxi_outlined,
          label: L18n('Rides', 'رحلات'),
        ),
        ProjectFeature(
          icon: Icons.route_outlined,
          label: L18n('Routes', 'مسارات'),
        ),
        ProjectFeature(
          icon: Icons.payments_outlined,
          label: L18n('Payments', 'مدفوعات'),
        ),
        ProjectFeature(
          icon: Icons.notifications_active_outlined,
          label: L18n('Alerts', 'تنبيهات'),
        ),
      ],
      gradient: [Color(0xFF1E3A8A), Color(0xFF2563EB), Color(0xFF3B82F6)],
      accent: Color(0xFF93C5FD),
      coverImage: 'assets/images/captain_drive/cover.webp',
    ),
    images: [
      'assets/images/captain_drive/iPhone 14 & 15 Pro Max - 86.webp',
      'assets/images/captain_drive/iPhone 14 & 15 Pro Max - 89.webp',
      'assets/images/captain_drive/iPhone 14 & 15 Pro Max - 75.webp',
      'assets/images/captain_drive/iPhone 14 & 15 Pro Max - 76.webp',
      'assets/images/captain_drive/iPhone 14 & 15 Pro Max - 77.webp',
      'assets/images/captain_drive/iPhone 14 & 15 Pro Max - 84.webp',
    ],
    apkUrl:
        'https://drive.google.com/file/d/1-XcYMLJmfAivH3k5Ny2VG7U4hBrdpc1o/view?usp=sharing',
    repoUrl: 'https://github.com/Engineer-Mostafa-Badr/Captain-Drive',
    techs: ['Flutter', 'Laravel'],
    statusLabel: L18n('Completed', 'مكتمل'),
    statusColor: Colors.blueGrey,
    impactHighlights: [
      L18n(
        'Two roles — ride flows for captains and passengers.',
        'دوران — مسارات للكباتن والركاب.',
      ),
      L18n(
        'Ready to ride — OTP login, payment split and push notifications.',
        'تجهيزات الرحلة — تسجيل دخول برمز OTP وتقسيم المدفوعات والإشعارات الفورية.',
      ),
    ],
  ),
];

/// Projects that are published on the stores. Drives every "live apps" figure
/// on the site (hero, sticky banner, about pill) so the numbers never drift
/// from the cards below.
int get liveProjectsCount =>
    projectsData.where((p) => p.statusColor == Colors.green).length;

/// Projects built as Odoo companions.
int get odooProjectsCount => projectsData
    .where((p) => p.categories.contains(ProjectCategory.erp))
    .length;
