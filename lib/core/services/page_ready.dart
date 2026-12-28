import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_assets.dart';
import 'package:web/web.dart' as web;

/// Tells `web/index.html` that the opening is complete, so the skeleton there
/// gives way to a finished page and not to one still missing its pictures.
class PageReady {
  const PageReady._();

  /// The opening fades its text in. The skeleton stays until that is over.
  static const Duration _entrance = Duration(milliseconds: 650);

  /// A slow connection still gets the page after this long.
  static const Duration _patience = Duration(seconds: 4);

  /// Call once, after the first frame.
  static Future<void> announce(BuildContext context) async {
    try {
      await Future.wait<void>([
        for (final path in const [
          AppAssets.portraitCutout,
          AppAssets.heroKeyboard,
        ])
          precacheImage(AssetImage(path), context, onError: (_, _) {}),
        GoogleFonts.pendingFonts(),
        Future<void>.delayed(_entrance),
      ]).timeout(_patience);
    } on Object catch (error) {
      // Late pictures or fonts are no reason to hold the page back.
      debugPrint('Opening shown before everything loaded: $error');
    }
    await WidgetsBinding.instance.endOfFrame;
    web.window.dispatchEvent(web.Event('mb-ready'));
  }
}
