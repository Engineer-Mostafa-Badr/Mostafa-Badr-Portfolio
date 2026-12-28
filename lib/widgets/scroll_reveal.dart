import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/utils/scroll_notifier.dart';

/// Fades its child in with a short rise, once, when it scrolls into view.
///
/// Deliberately plain: no tilt, no zoom, no sideways travel. The movement is
/// over in about half a second and never repeats.
class ScrollReveal extends StatefulWidget {
  final Widget child;

  /// How far below its final place the child starts, in pixels.
  final double rise;

  const ScrollReveal({required this.child, this.rise = 20, super.key});

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 550),
  );

  late final Animation<double> _shown = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOut,
  );

  double _viewportHeight = 0;
  bool _revealed = false;
  bool _checkScheduled = false;

  @override
  void initState() {
    super.initState();
    AppScroll.offset.addListener(_scheduleCheck);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _viewportHeight = MediaQuery.sizeOf(context).height;
    if (MediaQuery.disableAnimationsOf(context)) {
      _revealed = true;
      _controller.value = 1;
      return;
    }
    _scheduleCheck();
  }

  @override
  void dispose() {
    AppScroll.offset.removeListener(_scheduleCheck);
    _controller.dispose();
    super.dispose();
  }

  /// Checks after layout, so the position read is the one on screen.
  void _scheduleCheck() {
    if (_checkScheduled || _revealed) return;
    _checkScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      if (mounted) _check();
    });
  }

  void _check() {
    final box = context.findRenderObject();
    if (_revealed || box is! RenderBox || !box.hasSize) return;

    // Starts before the block enters the window.
    final top = box.localToGlobal(Offset.zero).dy;
    if (top > _viewportHeight + 160) return;
    _revealed = true;

    // A fast scroll can land deep inside a block. Show it at once then, rather
    // than an empty area that fills in late.
    if (top < _viewportHeight * 0.6) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shown,
      child: widget.child,
      builder: (context, child) => Opacity(
        opacity: _shown.value,
        child: Transform.translate(
          offset: Offset(0, widget.rise * (1 - _shown.value)),
          child: child,
        ),
      ),
    );
  }
}
