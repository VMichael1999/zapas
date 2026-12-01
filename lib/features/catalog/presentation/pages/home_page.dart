import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/brand_row.dart';
import 'package:zapas/core/widgets/filters_sheet.dart';
import 'package:zapas/core/widgets/product_card.dart';
import 'package:zapas/core/widgets/quick_add_sheet.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/spotlight_carousel.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_nav_bar.dart';
import 'package:zapas/core/widgets/z_round_button.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:zapas/features/favorites/presentation/bloc/favorites_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _toggleFavorite(BuildContext context, Product product) {
    final l10n = context.l10n;
    final wasFav = context.read<FavoritesBloc>().state.isFavorite(product.id);
    context.read<FavoritesBloc>().add(FavoriteToggled(product.id));
    ZToast.show(
      context,
      wasFav
          ? l10n.removedFromFavoritesToast(product.name)
          : l10n.savedToFavoritesToast(product.name),
    );
  }

  void _openQuickAdd(
    BuildContext context,
    CatalogState catalog,
    Product product,
  ) {
    final l10n = context.l10n;
    final colorway = catalog.colorwayById(product.colorwayIds.first);
    showQuickAddSheet(
      context: context,
      product: product,
      brandName: catalog.brandById(product.brandId).name,
      colorway: colorway,
      onAddToBag: (size) {
        context.read<CartBloc>().add(
              CartItemAdded(
                productId: product.id,
                colorwayId: colorway.id,
                size: size,
              ),
            );
        ZToast.show(context, l10n.addedToBagToast(product.name, size));
      },
      onViewFullDetail: () => context.push(AppRoutes.productDetail(product.id)),
    );
  }

  Future<void> _openFilters(BuildContext context, CatalogState catalog) async {
    final l10n = context.l10n;
    final result = await showFiltersSheet(
      context: context,
      initialUsage: catalog.usage,
      initialSort: catalog.sort,
    );
    if (result == null || !context.mounted) return;
    context.read<CatalogBloc>().add(
          CatalogFiltersApplied(usage: result.usage, sort: result.sort),
        );

    final count = catalog.allProducts.where((p) {
      final matchesBrand =
          catalog.selectedBrandId == 'todas' || p.brandId == catalog.selectedBrandId;
      final matchesUsage =
          result.usage == ProductUsage.all || p.category == result.usage.key;
      return matchesBrand && matchesUsage;
    }).length;

    ZToast.show(
      context,
      result.usage == ProductUsage.all
          ? l10n.modelsCount(count)
          : l10n.modelsCountByUsage(count, result.usage.key),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final topPad = MediaQuery.paddingOf(context).top;
    final catalog = context.watch<CatalogBloc>().state;
    final favorites = context.watch<FavoritesBloc>().state;
    final cartCount = context.watch<CartBloc>().state.totalCount;
    final profile = context.watch<AccountBloc>().state.data?.profile;
    final whiteColorway = catalog.colorways['blanco'] ??
        CatalogLocalDataSourceImpl.demoColorways['blanco']!;

    return ZScaffold(
      showHomeTint: true,
      navBar: ZNavBar(
        activeTab: ZNavTab.home,
        bagCount: cartCount,
        onTabSelected: (tab) => _onNavTab(context, tab),
      ),
      body: CustomScrollView(
        slivers: [
          // Encabezado
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, topPad + 14, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.push(AppRoutes.profile),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [ZColors.acc2, ZColors.acc],
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        profile?.initials ?? 'MD',
                        style: ZTypography.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.greeting,
                          style: ZTypography.inter(
                            fontSize: 11.5,
                            color: ZColors.ink2,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          profile?.name ?? 'Michael Dev',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ZTypography.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.02 * 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ZRoundButton(
                    icon: ZIconName.search,
                    semanticLabel: l10n.search,
                    onPressed: () => context.go(AppRoutes.explore),
                  ),
                  const SizedBox(width: 10),
                  ZRoundButton(
                    icon: ZIconName.bag,
                    semanticLabel: l10n.bag,
                    badgeCount: cartCount,
                    onPressed: () => context.go(AppRoutes.bag),
                  ),
                ],
              ),
            ),
          ),

          // Tarjeta Hero
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: GestureDetector(
                onTap: () =>
                    context.push(AppRoutes.productDetail('adidas_samba')),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(ZRadius.largeCard),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(ZRadius.largeCard),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          ZColors.heroStart,
                          ZColors.heroMid,
                          ZColors.heroEnd,
                        ],
                        stops: [0.0, 0.55, 1.0],
                      ),
                      border: ZDecorations.panelBorder,
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          right: -40,
                          top: -60,
                          child: Container(
                            width: 220,
                            height: 220,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  ZColors.acc.withValues(alpha: 0.35),
                                  Colors.transparent,
                                ],
                                stops: const [0.0, 0.68],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: -36,
                          bottom: 2,
                          child: IgnorePointer(
                            child: Transform.rotate(
                              angle: -8 * math.pi / 180,
                              child: SizedBox(
                                width: 240,
                                height: 150,
                                child: ProductShoeArt(
                                  colorway: whiteColorway,
                                  productId: 'featured',
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(22),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ConstrainedBox(
                                constraints:
                                    const BoxConstraints(maxWidth: 175),
                                child: Text(
                                  l10n.heroTitle,
                                  style: ZTypography.inter(
                                    fontSize: 25,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.035 * 25,
                                    height: 1.18,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              GestureDetector(
                                onTap: () => context.go(AppRoutes.explore),
                                child: Container(
                                  height: 42,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(21),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        l10n.seeAll,
                                        style: ZTypography.inter(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF111111),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
          ),

          // Destacados
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: l10n.featured,
              actionLabel: l10n.seeAll,
              actionTrailingIcon: ZIconName.chev,
              onAction: () => context.go(AppRoutes.explore),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 16),
              child: SpotlightCarousel(
                products: catalog.spotlightProducts,
                brandNameBuilder: (p) => catalog.brandById(p.brandId).name,
                colorwayBuilder: (p) => catalog.colorwayById(p.colorwayIds.first),
                isFavoriteBuilder: (p) => favorites.isFavorite(p.id),
                onProductTap: (p) =>
                    context.push(AppRoutes.productDetail(p.id)),
                onFavoriteTap: (p) => _toggleFavorite(context, p),
                onQuickAddTap: (p) => _openQuickAdd(context, catalog, p),
              ),
            ),
          ),

          // Tiendas
          SliverToBoxAdapter(
            child: _SectionHeader(title: l10n.stores),
          ),
          SliverToBoxAdapter(
            child: BrandRow(
              brands: catalog.brands,
              selectedBrandId: catalog.selectedBrandId,
              onBrandSelected: (id) =>
                  context.read<CatalogBloc>().add(CatalogBrandSelected(id)),
            ),
          ),

          // Populares
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: l10n.popular,
              actionLabel: l10n.filter,
              actionLeadingIcon: ZIconName.filter,
              onAction: () => _openFilters(context, catalog),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 130),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 13,
                crossAxisSpacing: 13,
                mainAxisExtent: 205,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = catalog.filteredProducts[index];
                  return ProductCard(
                    key: ValueKey('home_pc_${product.id}'),
                    product: product,
                    brandName: catalog.brandById(product.brandId).name,
                    colorway: catalog.colorwayById(product.colorwayIds.first),
                    isFavorite: favorites.isFavorite(product.id),
                    staggerIndex: index,
                    onTap: () =>
                        context.push(AppRoutes.productDetail(product.id)),
                    onFavoriteTap: () => _toggleFavorite(context, product),
                    onQuickAddTap: () =>
                        _openQuickAdd(context, catalog, product),
                  );
                },
                childCount: catalog.filteredProducts.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void _onNavTab(BuildContext context, ZNavTab tab) {
    switch (tab) {
      case ZNavTab.home:
        context.go(AppRoutes.home);
      case ZNavTab.explore:
        context.go(AppRoutes.explore);
      case ZNavTab.favorites:
        context.go(AppRoutes.favorites);
      case ZNavTab.bag:
        context.go(AppRoutes.bag);
    }
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.actionLeadingIcon,
    this.actionTrailingIcon,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final ZIconName? actionLeadingIcon;
  final ZIconName? actionTrailingIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: ZTypography.sectionTitle),
          ),
          if (actionLabel != null && onAction != null)
            GestureDetector(
              onTap: onAction,
              behavior: HitTestBehavior.opaque,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (actionLeadingIcon != null) ...[
                    ZIcon(actionLeadingIcon!, size: 14, color: ZColors.ink2),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    actionLabel!,
                    style: ZTypography.inter(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: ZColors.ink2,
                    ),
                  ),
                  if (actionTrailingIcon != null) ...[
                    const SizedBox(width: 3),
                    ZIcon(actionTrailingIcon!, size: 14, color: ZColors.ink2),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}
