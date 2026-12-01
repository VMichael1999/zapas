import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key, this.autoNavigate = true});

  final bool autoNavigate;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final AnimationController _glowController;
  late final AnimationController _introController;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..forward();

    if (widget.autoNavigate) {
      _navTimer = Timer(ZDuration.splash, () {
        if (mounted) {
          context.go(AppRoutes.onboarding);
        }
      });
    }
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _glowController.dispose();
    _introController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduce = context.reduceMotion;
    final catalogState = context.watch<CatalogBloc>().state;
    final redColorway = catalogState.colorways['rojo'] ??
        CatalogLocalDataSourceImpl.demoColorways['rojo']!;

    final wmAnim = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.0, 0.45, curve: ZCurve.entrance),
    );
    final subAnim = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.075, 0.525, curve: ZCurve.entrance),
    );
    final shoeAnim = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.10, 0.65, curve: ZCurve.entrance),
    );
    final barAnim = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.10, 1.0, curve: Curves.easeInOut),
    );

    return Scaffold(
      backgroundColor: ZColors.splashBg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final h = constraints.maxHeight;
          return Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // Halo carmín superior pulsante
              Positioned(
                top: -120,
                left: (constraints.maxWidth - 620) / 2,
                child: AnimatedBuilder(
                  animation: _glowController,
                  builder: (context, child) {
                    final t = reduce ? 0.5 : _glowController.value;
                    final scale = 0.95 + 0.13 * t;
                    final opacity = 0.85 + 0.15 * t;
                    return Opacity(
                      opacity: opacity,
                      child: Transform.scale(scale: scale, child: child),
                    );
                  },
                  child: Container(
                    width: 620,
                    height: 620,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          ZColors.acc.withValues(alpha: 0.42),
                          ZColors.acc.withValues(alpha: 0.08),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.46, 0.68],
                      ),
                    ),
                  ),
                ),
              ),

              // Zapatilla roja entrando desde la derecha con rotación
              Positioned(
                top: h * 0.37,
                left: 0,
                right: 0,
                child: Center(
                  child: AnimatedBuilder(
                    animation: shoeAnim,
                    builder: (context, child) {
                      final t = reduce ? 1.0 : shoeAnim.value;
                      return Opacity(
                        opacity: t,
                        child: Transform.translate(
                          offset: Offset(70 * (1 - t), 0),
                          child: Transform.rotate(
                            angle: (6 * math.pi / 180) * (1 - t),
                            child: Transform.scale(
                              scale: 0.9 + 0.1 * t,
                              child: child,
                            ),
                          ),
                        ),
                      );
                    },
                    child: SizedBox(
                      width: math.min(constraints.maxWidth * 0.95, 420),
                      height: 245,
                      child: ProductShoeArt(colorway: redColorway),
                    ),
                  ),
                ),
              ),

              // Wordmark ZAPAS + subtítulo
              Positioned(
                top: h * 0.195,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    AnimatedBuilder(
                      animation: wmAnim,
                      builder: (context, _) {
                        final t = reduce ? 1.0 : wmAnim.value;
                        final spacing = (0.4 - 0.2 * t) * 52;
                        return Opacity(
                          opacity: t,
                          child: Transform.translate(
                            offset: Offset(0, 16 * (1 - t)),
                            child: Padding(
                              padding: EdgeInsets.only(left: spacing),
                              child: Text(
                                l10n.splashWordmark,
                                style: ZTypography.inter(
                                  fontSize: 52,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: spacing,
                                  height: 1.0,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    AnimatedBuilder(
                      animation: subAnim,
                      builder: (context, _) {
                        final t = reduce ? 1.0 : subAnim.value;
                        return Opacity(
                          opacity: t,
                          child: Transform.translate(
                            offset: Offset(0, 14 * (1 - t)),
                            child: Text(
                              l10n.splashSubtitle,
                              style: ZTypography.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.42 * 11,
                                color: Colors.white.withValues(alpha: 0.42),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Barra de carga 120 px
              Positioned(
                bottom: h * 0.155,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 120,
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    alignment: Alignment.centerLeft,
                    child: AnimatedBuilder(
                      animation: barAnim,
                      builder: (context, _) {
                        final t = reduce ? 1.0 : barAnim.value;
                        return Container(
                          width: 120 * t,
                          height: 2.5,
                          decoration: BoxDecoration(
                            color: ZColors.acc,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
