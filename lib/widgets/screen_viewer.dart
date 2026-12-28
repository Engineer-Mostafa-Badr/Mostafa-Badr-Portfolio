import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mostafa_badr_portfolio/core/constants/app_sizes.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/widgets/common/safe_asset_image.dart';
import 'package:mostafa_badr_portfolio/widgets/common/square_icon_button.dart';

/// One image at full size. Arrow keys move, Escape closes.
class ScreenViewer extends StatefulWidget {
  final List<String> screens;
  final int initial;

  const ScreenViewer({
    required this.screens,
    required this.initial,
    super.key,
  });

  static void show(BuildContext context, List<String> screens, int index) {
    showDialog<void>(
      context: context,
      barrierColor: const Color(0xF2030510),
      builder: (_) => ScreenViewer(screens: screens, initial: index),
    );
  }

  @override
  State<ScreenViewer> createState() => _ScreenViewerState();
}

class _ScreenViewerState extends State<ScreenViewer> {
  late int _index = widget.initial;

  void _step(int by) => setState(
        () => _index =
            (_index + by + widget.screens.length) % widget.screens.length,
      );

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final several = widget.screens.length > 1;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowRight): () =>
            _step(rtl ? -1 : 1),
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () =>
            _step(rtl ? 1 : -1),
      },
      child: Focus(
        autofocus: true,
        child: Material(
          type: MaterialType.transparency,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.lg),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        '${_index + 1} / ${widget.screens.length}',
                        style: const TextStyle(
                          color: Color(0xFFC3CCDA),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const Spacer(),
                      SquareIconButton(
                        onDark: true,
                        icon: Icons.close_rounded,
                        tooltip: Tr.k(context, 'common.close'),
                        onTap: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.md),
                  Expanded(
                    // A tap on the empty space around the screen closes it.
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => Navigator.of(context).pop(),
                      child: Center(
                        child: GestureDetector(
                          onTap: several ? () => _step(1) : () {},
                          child: ClipRRect(
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusXl),
                            child: SafeAssetImage(
                              path: widget.screens[_index],
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (several) ...[
                    const SizedBox(height: AppSizes.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SquareIconButton(
                          onDark: true,
                          icon: Icons.chevron_left_rounded,
                          tooltip: Tr.k(context, 'projects.previousImage'),
                          onTap: () => _step(-1),
                        ),
                        const SizedBox(width: AppSizes.md),
                        SquareIconButton(
                          onDark: true,
                          icon: Icons.chevron_right_rounded,
                          tooltip: Tr.k(context, 'projects.nextImage'),
                          onTap: () => _step(1),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
