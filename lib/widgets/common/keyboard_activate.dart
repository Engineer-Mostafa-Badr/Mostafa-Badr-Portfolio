import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';

/// Lets the keyboard reach a tappable child that is not a button: Tab moves to
/// it, a cyan ring marks it, and Enter or Space opens it.
///
/// Mouse and touch are left to the child.
class KeyboardActivate extends StatefulWidget {
  final VoidCallback onActivate;
  final double radius;
  final Widget child;

  const KeyboardActivate({
    required this.onActivate,
    required this.radius,
    required this.child,
    super.key,
  });

  @override
  State<KeyboardActivate> createState() => _KeyboardActivateState();
}

class _KeyboardActivateState extends State<KeyboardActivate> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      // The web sends Enter and Space as two different intents.
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onActivate();
            return null;
          },
        ),
        ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
          onInvoke: (_) {
            widget.onActivate();
            return null;
          },
        ),
      },
      onShowFocusHighlight: (focused) => setState(() => _focused = focused),
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.radius),
          border: _focused
              ? Border.all(color: AppColors.cyan, width: 2.5)
              : null,
        ),
        child: widget.child,
      ),
    );
  }
}
