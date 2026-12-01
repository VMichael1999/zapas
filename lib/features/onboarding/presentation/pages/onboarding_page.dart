import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/di/injection.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:zapas/features/onboarding/presentation/bloc/onboarding_bloc.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OnboardingBloc>(
      create: (_) => getIt<OnboardingBloc>()..add(const OnboardingStarted()),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  (String title, String body) _stepCopy(BuildContext context, int index) {
    final l10n = context.l10n;
    return switch (index) {
      0 => (l10n.onbTitle1, l10n.onbDesc1),
      1 => (l10n.onbTitle2, l10n.onbDesc2),
      _ => (l10n.onbTitle3, l10n.onbDesc3),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final topPad = MediaQuery.paddingOf(context).top;
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    final catalogColorways = context.watch<CatalogBloc>().state.colorways;

    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listener: (context, state) {
        if (state.completed) {
          context.go(AppRoutes.login);
        }
      },
      builder: (context, state) {
        final step = state.currentStep;
        final colorway = catalogColorways[step.colorwayId] ??
            CatalogLocalDataSourceImpl.demoColorways[step.colorwayId] ??
            CatalogLocalDataSourceImpl.demoColorways['rojo']!;
        final (title, description) = _stepCopy(context, state.currentIndex);
        final reduce = context.reduceMotion;

        return Scaffold(
          backgroundColor: ZColors.splashBg,
          body: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // Halo carmín atenuado (.6)
              Positioned(
                top: -120,
                left: (MediaQuery.sizeOf(context).width - 620) / 2,
                child: Opacity(
                  opacity: 0.6,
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

              SafeArea(
                top: false,
                bottom: false,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(20, topPad + 12, 18, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () => context
                              .read<OnboardingBloc>()
                              .add(const OnboardingSkipped()),
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                              l10n.skip,
                              style: ZTypography.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: ZColors.ink2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(flex: 2),

                    // Arte de zapatilla con entrada desde abajo
                    SizedBox(
                      height: 250,
                      child: AnimatedSwitcher(
                        duration: reduce
                            ? Duration.zero
                            : const Duration(milliseconds: 550),
                        switchInCurve: ZCurve.entrance,
                        transitionBuilder: (child, anim) {
                          if (reduce) return child;
                          return FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.08),
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            ),
                          );
                        },
                        child: Center(
                          key: ValueKey('onb_shoe_${state.currentIndex}'),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: SizedBox(
                              width: 370,
                              height: 230,
                              child: ProductShoeArt(colorway: colorway),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const Spacer(flex: 1),

                    // Titular + párrafo
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 34),
                      child: AnimatedSwitcher(
                        duration: reduce
                            ? Duration.zero
                            : const Duration(milliseconds: 550),
                        switchInCurve: ZCurve.entrance,
                        transitionBuilder: (child, anim) {
                          if (reduce) return child;
                          return FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.12),
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            ),
                          );
                        },
                        child: Column(
                          key: ValueKey('onb_copy_${state.currentIndex}'),
                          children: [
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: ZTypography.inter(
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.04 * 30,
                                height: 1.14,
                              ),
                            ),
                            const SizedBox(height: 13),
                            Text(
                              description,
                              textAlign: TextAlign.center,
                              style: ZTypography.inter(
                                fontSize: 14.5,
                                color: ZColors.ink2,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Spacer(flex: 3),

                    // Indicadores + botón
                    Padding(
                      padding: EdgeInsets.fromLTRB(24, 0, 24, bottomPad + 28),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (var i = 0; i < state.steps.length; i++) ...[
                                if (i > 0) const SizedBox(width: 7),
                                AnimatedContainer(
                                  duration: context.motionDuration(
                                    const Duration(milliseconds: 320),
                                  ),
                                  width: i == state.currentIndex ? 22 : 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: i == state.currentIndex
                                        ? ZColors.acc
                                        : ZColors.dotInactive,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 22),
                          ZButton(
                            label: state.isLast ? l10n.start : l10n.next,
                            onPressed: () => context
                                .read<OnboardingBloc>()
                                .add(const OnboardingNextPressed()),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
