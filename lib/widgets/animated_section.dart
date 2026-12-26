import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/widgets/scroll_reveal.dart';

/// A page section that reveals itself as the visitor scrolls to it.
class AnimatedSection extends StatelessWidget {
  final Widget child;

  const AnimatedSection({required this.child, super.key});

  @override
  Widget build(BuildContext context) => ScrollReveal(child: child);
}
