import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/utils/motion_budget.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';

/// The looks the page backdrop can take. The order matches `uStyle` in
/// `shaders/backdrop.frag`.
enum BackdropStyle {
  /// Soft light beams from above, over a fine grid.
  beams,

  /// The glowing edge of a large sphere rising from the bottom of the page.
  horizon,
}

/// The backdrop behind the whole page, drawn on the GPU by
/// `shaders/backdrop.frag`.
///
/// It moves slowly at one constant pace and ignores the mouse and the scroll
/// on purpose: nothing here should pull the eye away from the text in front.
/// On a device too slow to keep it smooth it stops and stays as a picture.
class AnimatedBackground extends StatefulWidget {
  /// Change this one word to switch the look of the whole site.
  static const BackdropStyle style = BackdropStyle.beams;

  /// One full, seamless loop. Longer means slower.
  static const Duration loop = Duration(seconds: 75);

  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _time = AnimationController(
    vsync: this,
    duration: AnimatedBackground.loop,
  );

  ui.FragmentShader? _shader;

  @override
  void initState() {
    super.initState();
    _time.addListener(MotionBudget.onFrame);
    MotionBudget.light.addListener(_rest);
    _loadShader();
  }

  void _rest() {
    if (MotionBudget.light.value) _time.stop();
  }

  Future<void> _loadShader() async {
    try {
      final program = await ui.FragmentProgram.fromAsset(
        'shaders/backdrop.frag',
      );
      if (!mounted) return;
      setState(() => _shader = program.fragmentShader());
    } catch (error) {
      // Decoration only: without the shader the plain gradient stays.
      debugPrint('Backdrop shader unavailable: $error');
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Honour the system's "reduce motion" setting with a still backdrop.
    if (MediaQuery.disableAnimationsOf(context) || MotionBudget.light.value) {
      _time.stop();
    } else if (!_time.isAnimating) {
      _time.repeat();
    }
  }

  @override
  void dispose() {
    MotionBudget.light.removeListener(_rest);
    _time.dispose();
    _shader?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = isLightMode(context);
    final shader = _shader;

    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isLight ? AppColors.backdropLight : AppColors.backdropDark,
          ),
        ),
        child: SizedBox.expand(
          // Fades in over the gradient once the shader has loaded.
          child: AnimatedOpacity(
            opacity: shader == null ? 0 : 1,
            duration: const Duration(milliseconds: 900),
            child: shader == null
                ? null
                : CustomPaint(
                    painter: _BackdropPainter(
                      shader: shader,
                      time: _time,
                      isLight: isLight,
                    ),
                    size: Size.infinite,
                  ),
          ),
        ),
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  final ui.FragmentShader shader;
  final Animation<double> time;
  final bool isLight;

  _BackdropPainter({
    required this.shader,
    required this.time,
    required this.isLight,
  }) : super(repaint: time);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    shader
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, time.value)
      ..setFloat(3, AnimatedBackground.style.index.toDouble())
      ..setFloat(4, isLight ? 1 : 0);
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(covariant _BackdropPainter old) =>
      old.isLight != isLight || old.shader != shader;
}
