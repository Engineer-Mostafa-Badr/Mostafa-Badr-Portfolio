import 'package:flutter/material.dart';

/// Holds back [builder] until the visitor scrolls near it, then keeps it.
///
/// The page is built in one piece, so without this every picture on it would
/// download at once, before the visitor has seen the first screen. The space
/// has to be sized by the parent, because [placeholder] fills it.
class LoadNearView extends StatefulWidget {
  final WidgetBuilder builder;
  final Widget placeholder;

  const LoadNearView({
    required this.builder,
    required this.placeholder,
    super.key,
  });

  @override
  State<LoadNearView> createState() => _LoadNearViewState();
}

class _LoadNearViewState extends State<LoadNearView> {
  /// How far outside the window loading starts, in pixels. Enough for a
  /// picture to arrive before an ordinary scroll reaches it.
  static const double _reach = 600;

  /// Every list or page this sits in, since any of them can bring it closer.
  final List<ScrollPosition> _positions = [];

  Size _window = Size.zero;
  bool _near = false;
  bool _checkScheduled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_near) return;
    _window = MediaQuery.sizeOf(context);

    _stopListening();
    var scrollable = Scrollable.maybeOf(context);
    while (scrollable != null) {
      _positions.add(scrollable.position..addListener(_scheduleCheck));
      scrollable = Scrollable.maybeOf(scrollable.context);
    }
    _scheduleCheck();
  }

  @override
  void didUpdateWidget(LoadNearView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _scheduleCheck();
  }

  @override
  void dispose() {
    _stopListening();
    super.dispose();
  }

  void _stopListening() {
    for (final position in _positions) {
      position.removeListener(_scheduleCheck);
    }
    _positions.clear();
  }

  /// Checks after layout, so the position read is the one on screen.
  void _scheduleCheck() {
    if (_checkScheduled || _near) return;
    _checkScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      if (mounted) _check();
    });
  }

  void _check() {
    final box = context.findRenderObject();
    if (_near || box is! RenderBox || !box.hasSize) return;

    final place = box.localToGlobal(Offset.zero) & box.size;
    if (!(Offset.zero & _window).inflate(_reach).overlaps(place)) return;
    _stopListening();
    setState(() => _near = true);
  }

  @override
  Widget build(BuildContext context) =>
      _near ? widget.builder(context) : widget.placeholder;
}
