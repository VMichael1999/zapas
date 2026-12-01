import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/empty_state.dart';
import 'package:zapas/core/widgets/product_card.dart';
import 'package:zapas/core/widgets/quick_add_sheet.dart';
import 'package:zapas/core/widgets/z_nav_bar.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:zapas/features/favorites/presentation/bloc/favorites_bloc.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final catalog = context.watch<CatalogBloc>().state;
    final favorites = context.watch<FavoritesBloc>().state;
    final cartCount = context.watch<CartBloc>().state.totalCount;

    final savedProducts = catalog.allProducts
        .where((p) => favorites.isFavorite(p.id))
        .toList();

    return ZScaffold(
      navBar: ZNavBar(
        activeTab: ZNavTab.favorites,
        bagCount: cartCount,
        onTabSelected: (tab) => _onNavTab(context, tab),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ZTopBar(
              title: l10n.favoritesTitle,
              onBack: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.home),
            ),
          ),
          if (savedProducts.isEmpty)
            SliverToBoxAdapter(
              child: EmptyState(
                title: l10n.emptyFavoritesTitle,
                message: l10n.emptyFavoritesDesc,
                actionLabel: l10n.exploreModels,
                onAction: () => context.go(AppRoutes.explore),
              ),
            )
          else ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Text(
                  l10n.savedCount(savedProducts.length),
                  style: ZTypography.label,
                ),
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
                    final product = savedProducts[index];
                    final colorway =
                        catalog.colorwayById(product.colorwayIds.first);
                    final brandName = catalog.brandById(product.brandId).name;
                    return ProductCard(
                      key: ValueKey('fav_pc_${product.id}'),
                      product: product,
                      brandName: brandName,
                      colorway: colorway,
                      isFavorite: true,
                      staggerIndex: index,
                      onTap: () =>
                          context.push(AppRoutes.productDetail(product.id)),
                      onFavoriteTap: () {
                        context
                            .read<FavoritesBloc>()
                            .add(FavoriteToggled(product.id));
                        ZToast.show(
                          context,
                          l10n.removedFromFavoritesToast(product.name),
                        );
                      },
                      onQuickAddTap: () => showQuickAddSheet(
                        context: context,
                        product: product,
                        brandName: brandName,
                        colorway: colorway,
                        onAddToBag: (size) {
                          context.read<CartBloc>().add(
                                CartItemAdded(
                                  productId: product.id,
                                  colorwayId: colorway.id,
                                  size: size,
                                ),
                              );
                          ZToast.show(
                            context,
                            l10n.addedToBagToast(product.name, size),
                          );
                        },
                        onViewFullDetail: () =>
                            context.push(AppRoutes.productDetail(product.id)),
                      ),
                    );
                  },
                  childCount: savedProducts.length,
                ),
              ),
            ),
          ],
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
