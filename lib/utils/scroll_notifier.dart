import 'package:flutter/foundation.dart';

/// Global scroll offset (current pixels) the [PortfolioHome] keeps in sync
/// with its [ScrollController], so widgets like [ScrollReveal] can follow it
/// without prop-drilling.
class AppScroll {
  const AppScroll._();

  static final ValueNotifier<double> offset = ValueNotifier(0.0);
}
