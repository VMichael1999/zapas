import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/price_formatter.dart';
import 'package:zapas/core/widgets/order_status_chip.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_nav_bar.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/orders/domain/entities/order_entity.dart';
import 'package:zapas/features/orders/presentation/bloc/orders_bloc.dart';

class OrdersListPage extends StatelessWidget {
  const OrdersListPage({super.key});

  String _stageLabel(BuildContext context, OrderStage stage) {
    final l10n = context.l10n;
    return switch (stage) {
      OrderStage.confirmed => l10n.stageConfirmed,
      OrderStage.packed => l10n.stagePacked,
      OrderStage.onTheWay => l10n.stageOnTheWay,
      OrderStage.delivered => l10n.stageDelivered,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final orders = context.watch<OrdersBloc>().state.orders;
    final cartCount = context.watch<CartBloc>().state.totalCount;

    return ZScaffold(
      navBar: ZNavBar(
        activeTab: null,
        bagCount: cartCount,
        onTabSelected: (tab) {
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
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 130),
        child: Column(
          children: [
            ZTopBar(title: l10n.myOrdersTitle),
            const SizedBox(height: 14),
            for (final order in orders)
              GestureDetector(
                onTap: () => context.push(AppRoutes.orderTracking(order.id)),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  padding: const EdgeInsets.all(15),
                  decoration: ZDecorations.card(radius: ZRadius.orderCard),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const ZIcon(ZIconName.box, size: 18),
                          const SizedBox(width: 9),
                          Text(
                            order.id,
                            style: ZTypography.inter(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          OrderStatusChip(
                            label: _stageLabel(context, order.stage),
                            isDelivered: order.isDelivered,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          for (final line in order.lines.take(2)) ...[
                            Container(
                              width: 76,
                              height: 56,
                              margin: const EdgeInsets.only(right: 10),
                              decoration: BoxDecoration(
                                color: ZColors.card2,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              padding: const EdgeInsets.all(4),
                              child: ProductShoeArt(
                                colorway: line.colorway,
                                productId: line.productId,
                              ),
                            ),
                          ],
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  order.lines
                                      .map((l) => l.productName)
                                      .join(', '),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: ZTypography.inter(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.orderCardMeta(
                                    order.dateLabel,
                                    order.totalPairs,
                                  ),
                                  style: ZTypography.inter(
                                    fontSize: 11.5,
                                    color: ZColors.ink2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 12),
                        padding: const EdgeInsets.only(top: 12),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: ZColors.line, width: 1),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              order.isDelivered
                                  ? l10n.stageDelivered
                                  : l10n.inProgress,
                              style: ZTypography.inter(
                                fontSize: 12.5,
                                color: ZColors.ink2,
                              ),
                            ),
                            Text(
                              PriceFormatter.exact(order.total),
                              style: ZTypography.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.03 * 16,
                              ),
                            ),
                          ],
                        ),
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
