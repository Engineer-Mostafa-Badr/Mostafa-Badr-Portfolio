import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_colors.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/widgets/common/load_near_view.dart';

/// Bundled image that degrades gracefully and decodes at display size.
///
/// Three problems this solves:
///
/// * **A missing or corrupt asset shows an explanation**, not a bare grey
///   `broken_image` glyph. The visitor learns the artwork failed to load,
///   which is honest, instead of wondering whether the layout is broken.
/// * **Decode cost is capped.** The project screenshots ship at up to 3.6 MB
///   and full phone resolution; without `cacheWidth` the engine decodes every
///   one at native size into memory. Passing the layout width lets the decoder
///   downsample first, which is the single largest rendering win available
///   here short of re-encoding the files.
/// * **Nothing downloads before it is needed.** A picture is requested when the
///   visitor scrolls near it, see [LoadNearView].
class SafeAssetImage extends StatelessWidget {
  final String path;
  final BoxFit fit;
  final Alignment alignment;

  /// Logical width the image will occupy. Multiplied by the device pixel ratio
  /// and by [_oversample] to pick a decode target.
  ///
  /// Omit only when the size is genuinely unknown. The picture then loads at
  /// once, because there is no sized space to hold for it.
  final double? displayWidth;

  /// Decoding to twice the size on screen shrinks a screenshot in two gentle
  /// steps. The web shrinks each step with a plain bilinear filter, and one big
  /// step drops whole strokes from small text.
  static const int _oversample = 2;

  /// Shown instead of the built-in message when the asset cannot be decoded.
  final Widget? fallback;

  const SafeAssetImage({
    required this.path,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.displayWidth,
    this.fallback,
    super.key,
  });

  static const Widget _placeholder = ColoredBox(color: Color(0xFF151C36));

  @override
  Widget build(BuildContext context) {
    if (displayWidth == null) return _picture(context);
    return LoadNearView(
      placeholder: const SizedBox.expand(child: _placeholder),
      builder: _picture,
    );
  }

  Widget _picture(BuildContext context) {
    final ratio = MediaQuery.devicePixelRatioOf(context);
    final cacheWidth = displayWidth == null
        ? null
        : (displayWidth! * ratio * _oversample).round().clamp(1, 4096);

    return Image.asset(
      path,
      fit: fit,
      alignment: alignment,
      cacheWidth: cacheWidth,
      filterQuality: FilterQuality.medium,
      frameBuilder: (context, child, frame, wasReady) {
        if (wasReady) return child;
        // Until the picture is decoded, a quiet block holds its place.
        return Stack(
          fit: StackFit.passthrough,
          children: [
            if (frame == null)
              const Positioned.fill(child: _placeholder),
            AnimatedOpacity(
              opacity: frame == null ? 0 : 1,
              duration: const Duration(milliseconds: 280),
              child: child,
            ),
          ],
        );
      },
      errorBuilder: (context, error, stack) =>
          fallback ?? _ImageUnavailable(path: path),
    );
  }
}

class _ImageUnavailable extends StatelessWidget {
  final String path;
  const _ImageUnavailable({required this.path});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Below this the icon plus two lines of text cannot fit; show the
        // glyph alone rather than clipping the copy.
        final compact = constraints.maxHeight < 120;

        return Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(AppSizes.md),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: AppColors.cardSheen,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.image_not_supported_outlined,
                size: compact ? 22 : 34,
                color: Colors.white.withValues(alpha: 0.45),
              ),
              if (!compact) ...[
                const SizedBox(height: AppSizes.sm),
                Text(
                  Tr.k(context, 'error.imageUnavailable'),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
