import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/utils/motion_budget.dart';

/// Shows [moving] normally, and [still] when the visitor asked for reduced
/// motion or the device cannot keep an endless animation smooth.
class RestingMotion extends StatelessWidget {
  final Widget still;
  final Widget moving;

  const RestingMotion({required this.still, required this.moving, super.key});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return still;
    return ValueListenableBuilder<bool>(
      valueListenable: MotionBudget.light,
      builder: (context, light, _) => light ? still : moving,
    );
  }
}
