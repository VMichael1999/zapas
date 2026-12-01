import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/price_formatter.dart';
import 'package:zapas/core/utils/sizes.dart';
import 'package:zapas/core/widgets/brand_mark.dart';
import 'package:zapas/core/widgets/color_swatch.dart';
import 'package:zapas/core/widgets/option_tile.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/size_chip.dart';
import 'package:zapas/core/widgets/size_guide_sheet.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_round_button.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:zapas/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:zapas/features/product/presentation/bloc/product_bloc.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key, required this.productId});

  final String productId;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(ProductOpened(widget.productId));
  }

  @override
  void didUpdateWidget(covariant ProductDetailPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.productId != widget.productId) {
      context.read<ProductBloc>().add(ProductOpened(widget.productId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final topPad = MediaQuery.paddingOf(context).top;
    final catalog = context.watch<CatalogBloc>().state;
    final productState = context.watch<ProductBloc>().state;
    final cartCount = context.watch<CartBloc>().state.totalCount;
    final favorites = context.watch<FavoritesBloc>().state;

    final product =
        productState.product ?? catalog.bundle?.productById(widget.productId);
    if (product == null) {
      return const ZScaffold(
        body: Center(
          child: CircularProgressIndicator(color: ZColors.acc),
        ),
      );
    }

    final brand = catalog.brandById(product.brandId);
    final selectedColorwayId =
        product.colorwayIds.contains(productState.selectedColorwayId)
            ? productState.selectedColorwayId
            : product.colorwayIds.first;
    final colorway = catalog.colorwayById(selectedColorwayId);
    final isFavorite = favorites.isFavorite(product.id);

    return ZScaffold(
      bottomDock: Row(
        children: [
          ZRoundButton(
            icon: ZIconName.heart,
            active: isFavorite,
            size: 56,
            iconSize: 22,
            borderRadius: ZRadius.button,
            semanticLabel: l10n.favorite,
            onPressed: () {
              context.read<FavoritesBloc>().add(FavoriteToggled(product.id));
              ZToast.show(
                context,
                isFavorite
                    ? l10n.removedFromFavoritesToast(product.name)
                    : l10n.savedToFavoritesToast(product.name),
              );
            },
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ZButton(
              label: l10n.addToBag,
              icon: ZIconName.bag,
              onPressed: () {
                context.read<CartBloc>().add(
                      CartItemAdded(
                        productId: product.id,
                        colorwayId: colorway.id,
                        size: productState.selectedSize,
                      ),
                    );
                ZToast.show(
                  context,
                  l10n.addedToBagToast(product.name, productState.selectedSize),
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barra superior flotante
            Padding(
              padding: EdgeInsets.fromLTRB(20, topPad + 12, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ZRoundButton(
                    icon: ZIconName.back,
                    semanticLabel: l10n.back,
                    onPressed: () => context.canPop()
                        ? context.pop()
                        : context.go(AppRoutes.home),
                  ),
                  ZRoundButton(
                    icon: ZIconName.bag,
                    semanticLabel: l10n.bag,
                    badgeCount: cartCount,
                    onPressed: () => context.go(AppRoutes.bag),
                  ),
                ],
              ),
            ),

            // Escenario de zapatilla sobre halo carmín difuminado
            SizedBox(
              height: 270,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          ZColors.acc.withValues(alpha: 0.26),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.66],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    child: ProductShoeArt(
                      colorway: colorway,
                      productId: product.id,
                      imageUrl: product.imageUrl,
                    ),
                  ),
                ],
              ),
            ),

            // Panel redondeado sobre la foto
            Transform.translate(
              offset: const Offset(0, -8),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: ZColors.bg,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(ZRadius.detailBody),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        BrandMark(
                          brand: brand,
                          color: ZColors.ink2,
                          compact: true,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          brand.name,
                          style: ZTypography.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: ZColors.ink2,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(product.name, style: ZTypography.detailName),
                    const SizedBox(height: 9),

                    // Calificación pulsable -> Opiniones
                    GestureDetector(
                      onTap: () =>
                          context.push(AppRoutes.productReviews(product.id)),
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const ZIcon(
                            ZIconName.star,
                            size: 14,
                            color: ZColors.star,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            product.rating.toStringAsFixed(1),
                            style: ZTypography.inter(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            l10n.reviewsSummary(
                              product.reviewCount,
                              product.category,
                            ),
                            style: ZTypography.inter(
                              fontSize: 12.5,
                              color: ZColors.ink2,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const ZIcon(
                            ZIconName.chev,
                            size: 14,
                            color: ZColors.ink2,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          PriceFormatter.whole(product.price),
                          style: ZTypography.priceLarge,
                        ),
                        if (product.oldPrice != null) ...[
                          const SizedBox(width: 9),
                          Text(
                            PriceFormatter.whole(product.oldPrice!),
                            style: ZTypography.inter(
                              fontSize: 15,
                              color: ZColors.ink3,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: ZColors.ink3,
                            ),
                          ),
                        ],
                      ],
                    ),

                    // Colorways
                    const SizedBox(height: 24),
                    Text(
                      l10n.colorLabel(colorway.name),
                      style: ZTypography.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.02 * 14,
                      ),
                    ),
                    const SizedBox(height: 11),
                    Row(
                      children: [
                        for (var i = 0; i < product.colorwayIds.length; i++) ...[
                          if (i > 0) const SizedBox(width: 10),
                          ZColorSwatch(
                            colorway:
                                catalog.colorwayById(product.colorwayIds[i]),
                            selected:
                                product.colorwayIds[i] == selectedColorwayId,
                            onTap: () => context.read<ProductBloc>().add(
                                  ProductColorwaySelected(
                                    product.colorwayIds[i],
                                  ),
                                ),
                          ),
                        ],
                      ],
                    ),

                    // Tallas
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.sizeLabel,
                            style: ZTypography.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.02 * 14,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => showSizeGuideSheet(context),
                          behavior: HitTestBehavior.opaque,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const ZIcon(
                                ZIconName.ruler,
                                size: 14,
                                color: ZColors.ink2,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                l10n.sizeGuide,
                                style: ZTypography.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: ZColors.ink2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 11),
                    SizedBox(
                      height: 46,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: ZSizes.all.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final size = ZSizes.all[index];
                          final outOfStock = !product.isSizeAvailable(size);
                          return SizeChip(
                            label: '$size',
                            selected: productState.selectedSize == size,
                            outOfStock: outOfStock,
                            onTap: () => context
                                .read<ProductBloc>()
                                .add(ProductSizeSelected(size)),
                          );
                        },
                      ),
                    ),

                    // Sobre el modelo
                    const SizedBox(height: 24),
                    Text(
                      l10n.aboutModel,
                      style: ZTypography.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.02 * 14,
                      ),
                    ),
                    const SizedBox(height: 11),
                    Text(product.description, style: ZTypography.body),

                    // Envío
                    const SizedBox(height: 24),
                    Text(
                      l10n.shipping,
                      style: ZTypography.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.02 * 14,
                      ),
                    ),
                    const SizedBox(height: 11),
                    OptionTile(
                      icon: ZIconName.truck,
                      title: l10n.shippingArrival,
                      subtitle: l10n.shippingStandardInfo(
                        PriceFormatter.whole(CartSummary.standardShippingCost),
                        PriceFormatter.whole(CartSummary.freeShippingThreshold),
                      ),
                      selected: true,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
