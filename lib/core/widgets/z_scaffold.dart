import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/widgets/z_nav_bar.dart';

class ZScaffold extends StatelessWidget {
  const ZScaffold({
    super.key,
    required this.body,
    this.backgroundColor = ZColors.bg,
    this.showTopScrim = true,
    this.showHomeTint = false,
    this.bottomDock,
    this.navBar,
  });

  final Widget body;
  final Color backgroundColor;
  final bool showTopScrim;
  final bool showHomeTint;
  final Widget? bottomDock;
  final ZNavBar? navBar;

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    final bottomPad = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          if (showHomeTint)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0, -1.0),
                      radius: 1.05,
                      colors: [
                        ZColors.acc.withValues(alpha: 0.28),
                        ZColors.acc.withValues(alpha: 0.06),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.48, 0.72],
                    ),
                  ),
                ),
              ),
            ),
          Positioned.fill(child: body),
          if (bottomDock != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.fromLTRB(
                  20,
                  26,
                  20,
                  navBar != null ? bottomPad + 98 : bottomPad + 24,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      ZColors.bg,
                      ZColors.bg.withValues(alpha: 0.86),
                      Colors.transparent,
                    ],
                    stops: const [0.42, 0.72, 1.0],
                  ),
                ),
                child: bottomDock,
              ),
            ),
          if (navBar != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: bottomPad + 16,
              child: Center(child: navBar!),
            ),
          if (showTopScrim)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: topPad + 16,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        ZColors.bg.withValues(alpha: 0.94),
                        ZColors.bg.withValues(alpha: 0.78),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.48, 1.0],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
