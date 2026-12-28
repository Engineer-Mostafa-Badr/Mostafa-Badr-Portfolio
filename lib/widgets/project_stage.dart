import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/models/project_item.dart';
import 'package:mostafa_badr_portfolio/widgets/common/safe_asset_image.dart';

/// The devices, lit from behind in the project's own colour. On hover they
/// open out slightly; otherwise nothing here moves.
class ProjectStage extends StatelessWidget {
  final ProjectItem project;
  final bool hovering;

  const ProjectStage({
    required this.project,
    this.hovering = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final accent = project.cover.accent;
    final still = MediaQuery.disableAnimationsOf(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, 0.25),
          radius: 0.85,
          colors: [accent.withValues(alpha: 0.30), accent.withValues(alpha: 0)],
        ),
      ),
      child: ClipRect(
        child: LayoutBuilder(
          builder: (context, constraints) => TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: hovering && !still ? 1 : 0),
            duration: const Duration(milliseconds: 420),
            curve: Curves.easeOutCubic,
            builder: (context, open, _) => Stack(
              children: project.screenStyle == ScreenStyle.window
                  ? _windows(constraints.biggest, open)
                  : _phones(constraints.biggest, open),
            ),
          ),
        ),
      ),
    );
  }

  /// First image in the middle, the other two leaning away behind it.
  List<Widget> _phones(Size stage, double open) {
    final width = (stage.width * 0.31).clamp(0.0, 208.0);
    final top = stage.height < 300 ? 16.0 : 40.0;
    final centre = stage.width / 2 - width / 2;
    final screens = project.screens;

    Widget phone(int image, double side) {
      final isCentre = side == 0;
      return Positioned(
        left: centre + side * width * (0.86 + 0.07 * open),
        top: isCentre ? top - 8 * open : top + width * 0.21,
        width: width,
        height: width * ScreenFrame.heightFactor(project.screenStyle),
        child: Transform.rotate(
          angle: side * (0.122 + 0.035 * open),
          child: Transform.scale(
            scale: isCentre ? 1 : 0.92,
            child: ScreenFrame(
              path: screens[image],
              width: width,
              style: project.screenStyle,
            ),
          ),
        ),
      );
    }

    return [
      if (screens.length > 1) phone(1, -1),
      if (screens.length > 2) phone(2, 1),
      phone(0, 0),
    ];
  }

  /// First image in front, the second one above and behind it.
  List<Widget> _windows(Size stage, double open) {
    final width = stage.width * 0.80;
    final screens = project.screens;

    Widget window(int image, double left, double top, double scale) {
      return Positioned(
        left: left,
        top: top,
        width: width,
        child: Transform.scale(
          scale: scale,
          child: ScreenFrame(
            path: screens[image],
            width: width,
            style: project.screenStyle,
          ),
        ),
      );
    }

    return [
      if (screens.length > 1)
        window(1, stage.width * (0.17 + 0.02 * open),
            stage.height * 0.07 - 6 * open, 0.9),
      window(0, stage.width * (0.05 - 0.01 * open), stage.height * 0.235, 1),
    ];
  }
}

/// One screen, framed the way [style] asks for.
class ScreenFrame extends StatelessWidget {
  final String path;
  final double width;
  final ScreenStyle style;

  const ScreenFrame({
    required this.path,
    required this.width,
    required this.style,
    super.key,
  });

  /// Height of a frame, as a multiple of its width.
  static double heightFactor(ScreenStyle style) => switch (style) {
        ScreenStyle.phone => 2.145,
        ScreenStyle.poster => 16 / 9,
        ScreenStyle.window => 0.68,
      };

  @override
  Widget build(BuildContext context) => switch (style) {
        ScreenStyle.phone => _PhoneFrame(path: path, width: width),
        ScreenStyle.window => _WindowFrame(path: path, width: width),
        ScreenStyle.poster => _PosterFrame(path: path, width: width),
      };
}

const List<BoxShadow> _deviceShadow = [
  BoxShadow(color: Color(0x99000000), blurRadius: 32, offset: Offset(0, 18)),
];

/// An iPhone: metal edge, side buttons, black bezel, rounded screen.
///
/// The camera cut-out belongs to the screenshot, since most of them were taken
/// with one.
class _PhoneFrame extends StatelessWidget {
  final String path;
  final double width;

  const _PhoneFrame({required this.path, required this.width});

  static const Color _button = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    final radius = width * 0.155;
    final edge = width < 140 ? 1.2 : 2.0;
    final bezel = width < 140 ? 2.4 : 4.0;
    final reach = width < 140 ? 1.0 : 1.8;

    // Physical buttons, so they stay on the same side in Arabic.
    Widget button({required bool left, required double top, required double h}) =>
        Positioned(
          left: left ? -reach : null,
          right: left ? null : -reach,
          top: width * top,
          width: reach + 2,
          height: width * h,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: _button,
              borderRadius: BorderRadius.circular(reach),
            ),
          ),
        );

    return Stack(
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: [
        button(left: true, top: 0.42, h: 0.08),
        button(left: true, top: 0.57, h: 0.15),
        button(left: true, top: 0.76, h: 0.15),
        button(left: false, top: 0.62, h: 0.24),
        Container(
          padding: EdgeInsets.all(edge),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFB4BAC6),
                Color(0xFF4B5160),
                Color(0xFF868D9B),
                Color(0xFF343947),
              ],
              stops: [0, 0.35, 0.7, 1],
            ),
            boxShadow: _deviceShadow,
          ),
          child: Container(
            padding: EdgeInsets.all(bezel),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(radius - edge),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(radius - edge - bezel),
              child: SizedBox.expand(
                child: SafeAssetImage(
                  path: path,
                  alignment: Alignment.topCenter,
                  displayWidth: width,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _WindowFrame extends StatelessWidget {
  final String path;
  final double width;

  const _WindowFrame({required this.path, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF14161F),
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
        boxShadow: _deviceShadow,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: width < 400 ? 14 : 20,
            child: Row(
              children: [
                const SizedBox(width: AppSizes.sm),
                for (var i = 0; i < 3; i++)
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsetsDirectional.only(end: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.26),
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
          AspectRatio(
            aspectRatio: 1440 / 900,
            child: SafeAssetImage(path: path, displayWidth: width),
          ),
        ],
      ),
    );
  }
}

class _PosterFrame extends StatelessWidget {
  final String path;
  final double width;

  const _PosterFrame({required this.path, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF05070F),
        borderRadius: BorderRadius.circular(width * 0.08),
        border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
        boxShadow: _deviceShadow,
      ),
      child: SizedBox.expand(
        child: SafeAssetImage(path: path, displayWidth: width),
      ),
    );
  }
}
