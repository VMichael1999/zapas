import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/utils/price_formatter.dart';
import 'package:zapas/core/widgets/product_card.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';

class ProductCardLarge extends StatefulWidget {
  const ProductCardLarge({
    super.key,
    required this.product,
    required this.brandName,
    required this.colorway,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
    required this.onQuickAddTap,
  });

  final Product product;
  final String brandName;
  final Colorway colorway;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback onQuickAddTap;

  @override
  State<ProductCardLarge> createState() => _ProductCardLargeState();
}

class _ProductCardLargeState extends State<ProductCardLarge> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnimatedScale(
      scale: _pressed ? 0.98 : 1.0,
      duration: context.motionDuration(ZDuration.press),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(ZRadius.carouselCard),
        child: Ink(
          width: 252,
          decoration: ZDecorations.card(radius: ZRadius.carouselCard),
          child: InkWell(
            onTap: widget.onTap,
            onHighlightChanged: (h) {
              if (mounted && _pressed != h) setState(() => _pressed = h);
            },
            borderRadius: BorderRadius.circular(ZRadius.carouselCard),
            splashColor: Colors.white.withValues(alpha: 0.04),
            highlightColor: Colors.white.withValues(alpha: 0.03),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  IgnorePointer(
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(ZRadius.carouselCard),
                        ),
                        gradient: RadialGradient(
                          center: const Alignment(0, 0.4),
                          radius: 0.65,
                          colors: [
                            Colors.white.withValues(alpha: 0.07),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                      child: ProductShoeArt(
                        colorway: widget.colorway,
                        productId: widget.product.id,
                        imageUrl: widget.product.imageUrl,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      widget.product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ZTypography.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.02 * 15,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      l10n.brandAndCategory(
                        widget.brandName,
                        widget.product.category,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ZTypography.inter(
                        fontSize: 11.5,
                        color: ZColors.ink2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          PriceFormatter.whole(widget.product.price),
                          style: ZTypography.priceCarousel,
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
                              semanticLabel: l10n.addToBag,
                              onTap: widget.onQuickAddTap,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
