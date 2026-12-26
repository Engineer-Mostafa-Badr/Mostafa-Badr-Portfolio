import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_assets.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/models/project_item.dart';
import 'package:mostafa_badr_portfolio/widgets/project_stage.dart';

/// Proportions of the laptop, as fractions of the window's width. The keyboard
/// photo was made for these, so the lid has to follow them.
class HeroGeometry {
  const HeroGeometry._();

  static const double lidTop = 28;
  static const double _lidInsetTop = 119 / 1920;
  static const double _lidInsetBottom = 90 / 1920;
  static const double _bezel = 16;

  static double keyboardHeight(double width) => width * 350 / 1920;

  /// Room to leave at the sides so that content stays on the screen.
  static double gutter(double width, double pageGutter) =>
      math.max(pageGutter, width * _lidInsetTop + _bezel + 20);
}

/// The laptop seen from slightly above: an editor on its screen, Mostafa in
/// front of it with two of his apps, and the lit keyboard below.
class HeroScene extends StatelessWidget {
  final double width;

  /// Where the screen meets the keyboard.
  final double hinge;

  /// Side of the square portrait.
  final double portraitSize;
  final double portraitCentre;
  final double codeLeft;
  final double codeTop;
  final bool showLeftPhone;
  final bool showRightPhone;

  /// Darkens the side that carries the text.
  final bool textAtSide;

  /// Where the pointer is, from -1 to 1 on each axis.
  final ValueNotifier<Offset> pointer;

  const HeroScene({
    required this.width,
    required this.hinge,
    required this.portraitSize,
    required this.portraitCentre,
    required this.codeLeft,
    required this.codeTop,
    required this.showLeftPhone,
    required this.showRightPhone,
    required this.textAtSide,
    required this.pointer,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final keyboardHeight = HeroGeometry.keyboardHeight(width);
    final phone = portraitSize * 0.31;
    final phoneTop = hinge - portraitSize * 0.72;

    // Everything is placed for a left-to-right page, then mirrored.
    double x(double left, double size) => rtl ? width - left - size : left;

    final portraitLeft = portraitCentre - portraitSize / 2;
    final leftPhone = portraitLeft - portraitSize * 0.147;
    final rightPhone = portraitLeft + portraitSize * 0.823;

    return SizedBox(
      width: width,
      height: hinge + keyboardHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            bottom: keyboardHeight,
            child: RepaintBoundary(
              child: _Screen(
                codeLeft: codeLeft,
                codeTop: codeTop,
                glowAt: (rtl ? width - portraitCentre : portraitCentre) / width,
                textAtSide: textAtSide,
              ),
            ),
          ),
          Positioned(
            left: width * 0.054,
            right: width * 0.054,
            top: hinge - 1,
            height: 18,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF05070F), Color(0xFF242C47)],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            width: width,
            height: hinge,
            child: ClipRect(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  if (showLeftPhone)
                    Positioned(
                      left: x(leftPhone, phone),
                      top: phoneTop,
                      width: phone,
                      height: phone * ScreenFrame.heightFactor(ScreenStyle.phone),
                      child: _FloatingPhone(
                        path: AppAssets.heroSaqqar,
                        width: phone,
                        angle: rtl ? 0.122 : -0.122,
                        drift: 9,
                        pointer: pointer,
                      ),
                    ),
                  if (showRightPhone)
                    Positioned(
                      left: x(rightPhone, phone),
                      top: phoneTop,
                      width: phone,
                      height: phone * ScreenFrame.heightFactor(ScreenStyle.phone),
                      child: _FloatingPhone(
                        path: AppAssets.heroSprints,
                        width: phone,
                        angle: rtl ? -0.122 : 0.122,
                        drift: 14,
                        pointer: pointer,
                      ),
                    ),
                  Positioned(
                    left: x(portraitLeft, portraitSize),
                    top: hinge - portraitSize + 4,
                    width: portraitSize,
                    height: portraitSize,
                    child: Image.asset(
                      AppAssets.portraitCutout,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.medium,
                      excludeFromSemantics: true,
                    ),
                  ),
                  // Settles the portrait and phones into the foot of the
                  // screen. Clipped to the lid, so no shade shows past it.
                  Positioned.fill(
                    child: ClipPath(
                      clipper: const _ScreenClipper(wholeLid: true),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: SizedBox(
                          width: width,
                          height: portraitSize * 0.2,
                          child: const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0x0005070F), Color(0xCC05070F)],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: hinge + 3,
            width: width,
            height: keyboardHeight,
            child: Image.asset(
              AppAssets.heroKeyboard,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true,
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------- Phones ---------------------

/// Leans, and drifts a few pixels with the pointer.
class _FloatingPhone extends StatelessWidget {
  final String path;
  final double width;
  final double angle;
  final double drift;
  final ValueNotifier<Offset> pointer;

  const _FloatingPhone({
    required this.path,
    required this.width,
    required this.angle,
    required this.drift,
    required this.pointer,
  });

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);

    return ValueListenableBuilder<Offset>(
      valueListenable: pointer,
      child: Transform.rotate(
        angle: angle,
        child: ScreenFrame(path: path, width: width, style: ScreenStyle.phone),
      ),
      builder: (context, at, child) => AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(
          still ? 0 : -at.dx * drift,
          still ? 0 : -at.dy * drift * 0.6,
          0,
        ),
        child: child,
      ),
    );
  }
}

// --------------------- Screen ---------------------

class _Screen extends StatelessWidget {
  final double codeLeft;
  final double codeTop;
  final double glowAt;
  final bool textAtSide;

  const _Screen({
    required this.codeLeft,
    required this.codeTop,
    required this.glowAt,
    required this.textAtSide,
  });

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    const night = Color(0xFF0A1026);

    return CustomPaint(
      painter: const _LidPainter(),
      child: ClipPath(
        clipper: const _ScreenClipper(),
        child: Stack(
          children: [
            const Positioned.fill(child: ColoredBox(color: Color(0xFF0D1326))),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: codeTop - 14,
              child: const ColoredBox(color: Color(0xFF11182E)),
            ),
            Positioned(
              left: codeLeft,
              top: codeTop - 54,
              child: const _EditorTabs(),
            ),
            Positioned(
              left: codeLeft,
              top: codeTop,
              child: const _TypedCode(),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(glowAt * 2 - 1, 0.25),
                    radius: 0.9,
                    colors: const [
                      Color(0x663F7CFF),
                      Color(0x335B3FE0),
                      Color(0x00000000),
                    ],
                    stops: const [0, 0.5, 1],
                  ),
                ),
              ),
            ),
            if (textAtSide)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: rtl ? Alignment.centerRight : Alignment.centerLeft,
                      end: rtl ? Alignment.centerLeft : Alignment.centerRight,
                      colors: [
                        night.withValues(alpha: 0.92),
                        night.withValues(alpha: 0.90),
                        night.withValues(alpha: 0.42),
                        night.withValues(alpha: 0.18),
                        night.withValues(alpha: 0.34),
                      ],
                      stops: const [0, 0.35, 0.52, 0.72, 1],
                    ),
                  ),
                ),
              )
            else
              Positioned.fill(
                child: ColoredBox(color: night.withValues(alpha: 0.45)),
              ),
          ],
        ),
      ),
    );
  }
}

/// The lid is narrower at the top, because the camera looks down on it.
Path _lidPath(Size size, double inset) {
  final top = HeroGeometry.lidTop + inset;
  final topInset = size.width * HeroGeometry._lidInsetTop + inset;
  final bottomInset = size.width * HeroGeometry._lidInsetBottom + inset;
  final radius = math.max(6.0, math.min(28.0, size.width * 0.03) - inset);
  final bottom = size.height - inset;

  return Path()
    ..moveTo(bottomInset, bottom)
    ..lineTo(topInset, top + radius)
    ..quadraticBezierTo(topInset, top, topInset + radius, top)
    ..lineTo(size.width - topInset - radius, top)
    ..quadraticBezierTo(
      size.width - topInset,
      top,
      size.width - topInset,
      top + radius,
    )
    ..lineTo(size.width - bottomInset, bottom)
    ..close();
}

double _bezelFor(Size size) => size.width < 700 ? 7 : HeroGeometry._bezel;

class _LidPainter extends CustomPainter {
  const _LidPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final lid = _lidPath(size, 0);
    canvas
      ..drawPath(
        lid,
        Paint()
          ..color = const Color(0x553F7CFF)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40),
      )
      ..drawPath(lid, Paint()..color = const Color(0xFF05070F))
      ..drawPath(
        lid,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = const Color(0xFF55628C),
      );
  }

  @override
  bool shouldRepaint(_LidPainter oldDelegate) => false;
}

class _ScreenClipper extends CustomClipper<Path> {
  /// Includes the bezel around the screen.
  final bool wholeLid;

  const _ScreenClipper({this.wholeLid = false});

  @override
  Path getClip(Size size) => _lidPath(size, wholeLid ? 0 : _bezelFor(size));

  @override
  bool shouldReclip(_ScreenClipper oldClipper) =>
      oldClipper.wholeLid != wholeLid;
}

// --------------------- Editor ---------------------

class _EditorTabs extends StatelessWidget {
  const _EditorTabs();

  @override
  Widget build(BuildContext context) {
    const files = ['sync_queue.dart', 'odoo_client.dart', 'main.dart'];

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < files.length; i++)
            Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: i == 0 ? const Color(0xFF0D1326) : null,
                border: Border(
                  top: BorderSide(
                    width: 2,
                    color: i == 0 ? AppColors.cyan : Colors.transparent,
                  ),
                ),
              ),
              child: Text(
                files[i],
                style: TextStyle(
                  color: i == 0 ? Colors.white : const Color(0xFF93A1BD),
                  fontSize: 14,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

const String _code = '''
class SyncQueue extends Cubit<SyncState> {
  SyncQueue(this._odoo, this._store) : super(const SyncIdle());

  final OdooClient _odoo;
  final LocalStore _store;

  Future<void> flush() async {
    final pending = await _store.pendingActions();
    if (pending.isEmpty) return;

    emit(SyncRunning(pending.length));
    for (final action in pending) {
      final result = await _odoo.call(
        model: action.model,
        method: action.method,
        args: action.args,
      );
      switch (result) {
        case Success():
          await _store.markDone(action.id);
        case Failure(:final error):
          emit(SyncPaused(error));
          return;
      }
    }
    emit(const SyncIdle());
  }
}''';

final RegExp _word = RegExp(r'\w+|\W+');
const Set<String> _keywords = {
  'class', 'extends', 'final', 'const', 'await', 'async', 'if', 'for', 'in', //
  'switch', 'case', 'return', 'super', 'this', 'void',
};

final List<({String text, Color color})> _tokens = [
  for (final match in _word.allMatches(_code))
    (text: match[0]!, color: _colorOf(match[0]!)),
];

Color _colorOf(String word) {
  if (_keywords.contains(word)) return AppColors.purple;
  final first = word.codeUnitAt(0);
  final isType = first >= 65 && first <= 90;
  return isType ? AppColors.cyan : const Color(0xFFC3D0EA);
}

/// Types itself out once when the page opens, then stays as it is.
class _TypedCode extends StatefulWidget {
  const _TypedCode();

  @override
  State<_TypedCode> createState() => _TypedCodeState();
}

class _TypedCodeState extends State<_TypedCode>
    with SingleTickerProviderStateMixin {
  late final AnimationController _typing = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_typing.isCompleted || _typing.isAnimating) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _typing.value = 1;
    } else {
      _typing.forward();
    }
  }

  @override
  void dispose() {
    _typing.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = GoogleFonts.jetBrainsMono(fontSize: 15.5, height: 1.7);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _typing,
          builder: (context, _) {
            final shown = (_code.length * _typing.value).round();
            final lines = '\n'.allMatches(_code.substring(0, shown)).length + 1;

            return Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 42,
                  child: Text(
                    [for (var i = 1; i <= lines; i++) '$i'].join('\n'),
                    textAlign: TextAlign.right,
                    style: style.copyWith(color: const Color(0xFF5D6B88)),
                  ),
                ),
                const SizedBox(width: 24),
                Text.rich(
                  TextSpan(children: _spans(shown)),
                  softWrap: false,
                  style: style,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  static List<TextSpan> _spans(int shown) {
    final spans = <TextSpan>[];
    var left = shown;
    for (final token in _tokens) {
      if (left <= 0) break;
      final text = token.text.length <= left
          ? token.text
          : token.text.substring(0, left);
      spans.add(TextSpan(text: text, style: TextStyle(color: token.color)));
      left -= token.text.length;
    }
    return spans;
  }
}
