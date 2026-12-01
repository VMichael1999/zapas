import 'dart:async';

import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/product_card_large.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';

/// Carrusel de Destacados idéntico al prototipo:
/// - Tarjetas de 252 px + 14 px de separación (paso 266 px), activa centrada.
/// - Vecinas en opacidad 0.2 y escala 0.9; activa en 1 y 1.
/// - Autoavance cada 2.2 s con deslizamiento de 580 ms en Cubic(.3, 1, .35, 1).
/// - Ciclo infinito sin salto visible.
/// - Arrastrar pausa el autoavance y no dispara tap.
class SpotlightCarousel extends StatefulWidget {
  const SpotlightCarousel({
    super.key,
    required this.products,
    required this.brandNameBuilder,
    required this.colorwayBuilder,
    required this.isFavoriteBuilder,
    required this.onProductTap,
    required this.onFavoriteTap,
    required this.onQuickAddTap,
    this.autoPlayInterval = ZDuration.carouselAutoplay,
    this.enableAutoPlay = true,
  });

  final List<Product> products;
  final String Function(Product) brandNameBuilder;
  final Colorway Function(Product) colorwayBuilder;
  final bool Function(Product) isFavoriteBuilder;
  final ValueChanged<Product> onProductTap;
  final ValueChanged<Product> onFavoriteTap;
  final ValueChanged<Product> onQuickAddTap;
  final Duration autoPlayInterval;
  final bool enableAutoPlay;

  @override
  State<SpotlightCarousel> createState() => SpotlightCarouselState();
}

class SpotlightCarouselState extends State<SpotlightCarousel> {
  static const double _cardWidth = 252;
  static const double _cardGap = 14;
  static const double _pitch = _cardWidth + _cardGap;
  static const int _virtualLoopMultiplier = 1000;

  PageController? _controller;
  double _lastViewportFraction = 0.6;
  late int _virtualPage;
  int _activeIndex = 0;
  Timer? _autoTimer;
  bool _isDragging = false;

  int get activeIndex => _activeIndex;

  @override
  void initState() {
    super.initState();
    _virtualPage = widget.products.isEmpty
        ? 0
        : widget.products.length * _virtualLoopMultiplier;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _restartAutoPlay();
  }

  @override
  void didUpdateWidget(covariant SpotlightCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.enableAutoPlay != widget.enableAutoPlay ||
        oldWidget.autoPlayInterval != widget.autoPlayInterval ||
        oldWidget.products.length != widget.products.length) {
      _restartAutoPlay();
    }
  }

  void _ensureController(double maxWidth) {
    final targetFraction = (_pitch / maxWidth).clamp(0.55, 0.85);
    if (_controller == null ||
        (targetFraction - _lastViewportFraction).abs() > 0.01) {
      _controller?.dispose();
      _lastViewportFraction = targetFraction;
      _controller = PageController(
        initialPage: _virtualPage,
        viewportFraction: targetFraction,
      );
    }
  }

  void _restartAutoPlay() {
    _autoTimer?.cancel();
    if (!widget.enableAutoPlay ||
        widget.products.length <= 1 ||
        context.reduceMotion) {
      return;
    }
    _autoTimer = Timer.periodic(widget.autoPlayInterval, (_) {
      if (!mounted || _isDragging) return;
      advanceToNext();
    });
  }

  void advanceToNext() {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.hasClients || widget.products.isEmpty) return;
    final next = _virtualPage + 1;
    if (context.reduceMotion) {
      ctrl.jumpToPage(next);
    } else {
      ctrl.animateToPage(
        next,
        duration: ZDuration.carouselSlide,
        curve: ZCurve.standard,
      );
    }
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 262,
          child: LayoutBuilder(
            builder: (context, constraints) {
              _ensureController(constraints.maxWidth);
              final controller = _controller!;

              return Listener(
                onPointerDown: (_) {
                  _isDragging = true;
                  _autoTimer?.cancel();
                },
                onPointerUp: (_) {
                  _isDragging = false;
                  _restartAutoPlay();
                },
                onPointerCancel: (_) {
                  _isDragging = false;
                  _restartAutoPlay();
                },
                child: NotificationListener<ScrollNotification>(
                  onNotification: (notification) {
                    if (notification is ScrollStartNotification &&
                        notification.dragDetails != null) {
                      _isDragging = true;
                      _autoTimer?.cancel();
                    } else if (notification is ScrollEndNotification) {
                      _isDragging = false;
                      _restartAutoPlay();
                    }
                    return false;
                  },
                  child: PageView.builder(
                  controller: controller,
                  padEnds: true,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (page) {
                    setState(() {
                      _virtualPage = page;
                      _activeIndex = page % widget.products.length;
                    });
                  },
                  itemBuilder: (context, index) {
                    final product =
                        widget.products[index % widget.products.length];
                    final isCurrent = index == _virtualPage;

                    return AnimatedBuilder(
                      animation: controller,
                      builder: (context, child) {
                        double proximity = isCurrent ? 1.0 : 0.0;
                        if (controller.hasClients &&
                            controller.position.haveDimensions) {
                          final page =
                              controller.page ?? _virtualPage.toDouble();
                          proximity = (1.0 - (page - index).abs()).clamp(0, 1);
                        }
                        final opacity = 0.2 + 0.8 * proximity;
                        final scale = 0.9 + 0.1 * proximity;

                        return Center(
                          child: AnimatedOpacity(
                            duration: context.motionDuration(
                              ZDuration.carouselFade,
                            ),
                            opacity: opacity,
                            child: Transform.scale(
                              scale: scale,
                              child: child,
                            ),
                          ),
                        );
                      },
                      child: SizedBox(
                        width: _cardWidth,
                        child: ProductCardLarge(
                          product: product,
                          brandName: widget.brandNameBuilder(product),
                          colorway: widget.colorwayBuilder(product),
                          isFavorite: widget.isFavoriteBuilder(product),
                          onTap: () => widget.onProductTap(product),
                          onFavoriteTap: () => widget.onFavoriteTap(product),
                          onQuickAddTap: () => widget.onQuickAddTap(product),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < widget.products.length; i++) ...[
              if (i > 0) const SizedBox(width: 7),
              AnimatedContainer(
                key: ValueKey('spot_dot_$i'),
                duration: context.motionDuration(
                  const Duration(milliseconds: 340),
                ),
                width: i == _activeIndex ? 22 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: i == _activeIndex ? ZColors.acc : ZColors.line,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
