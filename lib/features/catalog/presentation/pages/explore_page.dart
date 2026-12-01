import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/brand_row.dart';
import 'package:zapas/core/widgets/empty_state.dart';
import 'package:zapas/core/widgets/filters_sheet.dart';
import 'package:zapas/core/widgets/product_card.dart';
import 'package:zapas/core/widgets/quick_add_sheet.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_nav_bar.dart';
import 'package:zapas/core/widgets/z_round_button.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:zapas/features/favorites/presentation/bloc/favorites_bloc.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: context.read<CatalogBloc>().state.searchQuery,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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

    final query = catalog.searchQuery.trim().toLowerCase();
    final count = catalog.allProducts.where((p) {
      final matchesBrand =
          catalog.selectedBrandId == 'todas' || p.brandId == catalog.selectedBrandId;
      final brandName = catalog.brandById(p.brandId).name;
      final matchesQuery = query.isEmpty ||
          '${p.name} $brandName ${p.category}'.toLowerCase().contains(query);
      final matchesUsage =
          result.usage == ProductUsage.all || p.category == result.usage.key;
      return matchesBrand && matchesQuery && matchesUsage;
    }).length;

    ZToast.show(
      context,
      result.usage == ProductUsage.all
          ? l10n.modelsCount(count)
          : l10n.modelsCountByUsage(count, result.usage.key),
    );
  }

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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final catalog = context.watch<CatalogBloc>().state;
    final favorites = context.watch<FavoritesBloc>().state;
    final cartCount = context.watch<CartBloc>().state.totalCount;
    final products = catalog.filteredProducts;

    final resultCountLabel = catalog.selectedBrandId == 'todas'
        ? l10n.modelsCount(products.length)
        : l10n.modelsCountInBrand(
            products.length,
            catalog.brandById(catalog.selectedBrandId).name,
          );

    return ZScaffold(
      navBar: ZNavBar(
        activeTab: ZNavTab.explore,
        bagCount: cartCount,
        onTabSelected: (tab) => _onNavTab(context, tab),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ZTopBar(
              title: l10n.explore,
              onBack: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.home),
              trailing: ZRoundButton(
                icon: ZIconName.filter,
                semanticLabel: l10n.filters,
                onPressed: () => _openFilters(context, catalog),
              ),
            ),
          ),

          // Buscador en vivo
          SliverToBoxAdapter(
            child: Container(
              height: 50,
              margin: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              padding: const EdgeInsets.fromLTRB(15, 0, 8, 0),
              decoration: BoxDecoration(
                color: ZColors.soft,
                borderRadius: BorderRadius.circular(ZRadius.field),
              ),
              child: Row(
                children: [
                  const ZIcon(ZIconName.search, size: 18, color: ZColors.ink2),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) => context
                          .read<CatalogBloc>()
                          .add(CatalogSearchChanged(value)),
                      cursorColor: ZColors.acc,
                      style: ZTypography.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: l10n.searchPlaceholder,
                        hintStyle: ZTypography.inter(
                          fontSize: 14,
                          color: ZColors.ink3,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: BrandRow(
              brands: catalog.brands,
              selectedBrandId: catalog.selectedBrandId,
              onBrandSelected: (id) =>
                  context.read<CatalogBloc>().add(CatalogBrandSelected(id)),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Text(resultCountLabel, style: ZTypography.label),
            ),
          ),

          if (products.isEmpty)
            SliverToBoxAdapter(
              child: EmptyState(
                title: l10n.emptySearchTitle,
                message: l10n.emptySearchDesc,
                showBoxIllustration: false,
              ),
            )
          else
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
                    final product = products[index];
                    return ProductCard(
                      key: ValueKey('ex_pc_${product.id}'),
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
                  childCount: products.length,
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
