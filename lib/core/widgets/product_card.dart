import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/utils/price_formatter.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.brandName,
    required this.colorway,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
    required this.onQuickAddTap,
    this.staggerIndex = 0,
  });

  final Product product;
  final String brandName;
  final Colorway colorway;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback onQuickAddTap;
  final int staggerIndex;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    Future<void>.delayed(
      Duration(milliseconds: widget.staggerIndex * 50),
      () {
        if (mounted) _controller.forward();
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final discount = widget.product.discountPercent;
    final reduce = context.reduceMotion;

    final card = AnimatedScale(
      scale: _pressed ? 0.975 : 1.0,
      duration: context.motionDuration(ZDuration.press),
      curve: Curves.easeOut,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(ZRadius.productCard),
        child: Ink(
          decoration: ZDecorations.card(radius: ZRadius.productCard),
          child: InkWell(
            onTap: widget.onTap,
            onHighlightChanged: (h) {
              if (mounted && _pressed != h) setState(() => _pressed = h);
            },
            borderRadius: BorderRadius.circular(ZRadius.productCard),
            splashColor: Colors.white.withValues(alpha: 0.04),
            highlightColor: Colors.white.withValues(alpha: 0.03),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IgnorePointer(
                        child: SizedBox(
                          height: 108,
                          width: double.infinity,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            child: ProductShoeArt(
                              colorway: widget.colorway,
                              productId: widget.product.id,
                              imageUrl: widget.product.imageUrl,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Text(
                          widget.product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ZTypography.inter(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02 * 13.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Text(
                          widget.brandName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ZTypography.inter(
                            fontSize: 11,
                            color: ZColors.ink2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              PriceFormatter.whole(widget.product.price),
                              style: ZTypography.priceCard,
                            ),
                            Row(
                              children: [
                                ZMiniActionButton(
                                  icon: widget.isFavorite
                                      ? ZIconName.heartFilled
                                      : ZIconName.heart,
                                  active: widget.isFavorite,
                                  semanticLabel: l10n.favorite,
                                  onTap: widget.onFavoriteTap,
                                ),
                                const SizedBox(width: 7),
                                ZMiniActionButton(
                                  icon: ZIconName.bag,
                                  semanticLabel: l10n.add,
                                  onTap: widget.onQuickAddTap,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (discount != null)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: IgnorePointer(
                        child: Container(
                          height: 22,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: ZColors.acc,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            l10n.discountOff(discount),
                            style: ZTypography.inter(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (reduce) return card;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = ZCurve.entrance.transform(_controller.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, 14 * (1 - t)),
            child: child,
          ),
        );
      },
      child: card,
    );
  }
}

class ZMiniActionButton extends StatefulWidget {
  const ZMiniActionButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.semanticLabel,
    this.active = false,
  });

  final ZIconName icon;
  final VoidCallback onTap;
  final String semanticLabel;
  final bool active;

  @override
  State<ZMiniActionButton> createState() => _ZMiniActionButtonState();
}

class _ZMiniActionButtonState extends State<ZMiniActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: _pressed ? 0.88 : 1.0,
          duration: context.motionDuration(ZDuration.press),
          child: AnimatedContainer(
            duration: context.motionDuration(const Duration(milliseconds: 160)),
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: widget.active ? ZColors.accSoft : ZColors.soft,
              borderRadius: BorderRadius.circular(11),
            ),
            alignment: Alignment.center,
            child: ZIcon(
              widget.icon,
              size: 16,
              color: widget.active ? ZColors.acc2 : ZColors.ink2,
            ),
          ),
        ),
      ),
    );
  }
}
