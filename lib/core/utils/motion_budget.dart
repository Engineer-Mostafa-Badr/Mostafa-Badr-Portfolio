import 'package:flutter/foundation.dart';

/// Tells the page's endless animations to rest on a device that cannot keep
/// them smooth.
///
/// The backdrop reports every frame it draws. When the pace stays low for two
/// readings in a row, [light] turns on and stays on for the visit: endless
/// movement stops, and the time it took goes to scrolling and tapping.
abstract final class MotionBudget {
  /// True once the device has shown it cannot keep up.
  static final ValueNotifier<bool> light = ValueNotifier<bool>(false);

  /// Frames per second below which movement looks broken. Kept under 30, the
  /// rate browsers fall back to on battery saver, which still looks fine.
  static const double _lowestPace = 24;

  /// Opening the page is always busy, so the first seconds are not counted.
  static const Duration _warmUp = Duration(seconds: 4);
  static const Duration _reading = Duration(seconds: 3);

  /// A single longer pause is a hidden tab, not a slow device.
  static const Duration _pause = Duration(milliseconds: 1500);

  static final Stopwatch _clock = Stopwatch();
  static Duration _last = Duration.zero;
  static Duration _counted = Duration.zero;
  static int _frames = 0;
  static int _pauses = 0;
  static int _slowReadings = 0;

  /// Call once for every frame drawn.
  static void onFrame() {
    if (light.value) return;
    if (!_clock.isRunning) {
      _clock.start();
      return;
    }

    final now = _clock.elapsed;
    final step = now - _last;
    _last = now;
    if (now < _warmUp) return;

    if (step > _pause) {
      // Several in a row, though, is a device drawing one frame at a time.
      if (++_pauses >= 3) light.value = true;
      return;
    }
    _pauses = 0;
    _frames++;
    _counted += step;
    if (_counted < _reading) return;

    final pace = _frames * 1000 / _counted.inMilliseconds;
    _slowReadings = pace < _lowestPace ? _slowReadings + 1 : 0;
    _frames = 0;
    _counted = Duration.zero;
    if (_slowReadings >= 2) light.value = true;
  }
}
