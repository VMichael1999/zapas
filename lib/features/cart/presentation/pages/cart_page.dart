import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/price_formatter.dart';
import 'package:zapas/core/widgets/confirm_sheet.dart';
import 'package:zapas/core/widgets/empty_state.dart';
import 'package:zapas/core/widgets/qty_stepper.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_nav_bar.dart';
import 'package:zapas/core/widgets/z_round_button.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cartState = context.watch<CartBloc>().state;
    final catalog = context.watch<CatalogBloc>().state;
    final items = cartState.items;

    return ZScaffold(
      navBar: ZNavBar(
        activeTab: ZNavTab.bag,
        bagCount: cartState.totalCount,
        onTabSelected: (tab) => _onNavTab(context, tab),
      ),
      bottomDock: items.isNotEmpty
          ? ZButton(
              label: l10n.continueWithTotal(
                PriceFormatter.exact(cartState.total),
              ),
              onPressed: () => context.push(AppRoutes.checkout),
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 190),
        child: Column(
          children: [
            ZTopBar(
              title: l10n.yourBagTitle,
              onBack: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.home),
              trailing: items.isNotEmpty
                  ? ZRoundButton(
                      icon: ZIconName.trash,
                      semanticLabel: l10n.clearBagAction,
                      onPressed: () => showConfirmSheet(
                        context: context,
                        title: l10n.clearBagDialogTitle,
                        message: l10n.clearBagDialogDesc(cartState.totalCount),
                        confirmLabel: l10n.clearBagConfirm,
                        onConfirm: () {
                          context.read<CartBloc>().add(const CartCleared());
                          ZToast.show(context, l10n.bagClearedToast);
                        },
                      ),
                    )
                  : null,
            ),
            if (items.isEmpty)
              EmptyState(
                title: l10n.emptyBagTitle,
                message: l10n.emptyBagDesc,
                actionLabel: l10n.seeModels,
                onAction: () => context.go(AppRoutes.explore),
              )
            else
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                child: Column(
                  children: [
                    for (final item in items)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: ZColors.line, width: 1),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => context.push(
                                  AppRoutes.productDetail(item.product.id),
                                ),
                                behavior: HitTestBehavior.opaque,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 100,
                                      height: 76,
                                      decoration: BoxDecoration(
                                        color: ZColors.card,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                      ),
                                      child: ProductShoeArt(
                                        colorway: item.colorway,
                                        productId: item.product.id,
                                        imageUrl: item.product.imageUrl,
                                      ),
                                    ),
                                    const SizedBox(width: 13),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.product.name,
                                            style: ZTypography.inter(
                                              fontSize: 14.5,
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: -0.02 * 14.5,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            l10n.bagLineMeta(
                                              catalog
                                                  .brandById(
                                                    item.product.brandId,
                                                  )
                                                  .name,
                                              item.colorway.name,
                                              item.size,
                                            ),
                                            style: ZTypography.inter(
                                              fontSize: 11.5,
                                              color: ZColors.ink2,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            PriceFormatter.whole(
                                              item.lineTotal,
                                            ),
                                            style: ZTypography.inter(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                              color: ZColors.acc,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            QtyStepper(
                              quantity: item.quantity,
                              decrementLabel: l10n.removeOne,
                              incrementLabel: l10n.addOne,
                              onDecrement: () => context.read<CartBloc>().add(
                                    CartQuantityChanged(
                                      productId: item.product.id,
                                      colorwayId: item.colorway.id,
                                      size: item.size,
                                      delta: -1,
                                    ),
                                  ),
                              onIncrement: () => context.read<CartBloc>().add(
                                    CartQuantityChanged(
                                      productId: item.product.id,
                                      colorwayId: item.colorway.id,
                                      size: item.size,
                                      delta: 1,
                                    ),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 18),
                    _SummaryRow(
                      label: l10n.subtotal,
                      value: PriceFormatter.exact(cartState.subtotal),
                    ),
                    _SummaryRow(
                      label: l10n.shipping,
                      value: cartState.summary.isFreeShipping
                          ? l10n.free
                          : PriceFormatter.exact(cartState.shippingCost),
                    ),
                    _SummaryRow(
                      label: l10n.total,
                      value: PriceFormatter.exact(cartState.total),
                      isTotal: true,
                    ),
                  ],
                ),
              ),
          ],
        ),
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

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: isTotal ? const EdgeInsets.only(top: 8) : null,
      padding: EdgeInsets.symmetric(vertical: isTotal ? 14 : 9),
      decoration: isTotal
          ? const BoxDecoration(
              border: Border(top: BorderSide(color: ZColors.line, width: 1)),
            )
          : null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: ZTypography.inter(
              fontSize: isTotal ? 15 : 13.5,
              color: ZColors.ink2,
            ),
          ),
          Text(
            value,
            style: isTotal
                ? ZTypography.inter(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.03 * 21,
                    color: ZColors.acc,
                  )
                : ZTypography.inter(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: ZColors.ink,
                  ),
          ),
        ],
      ),
    );
  }
}
