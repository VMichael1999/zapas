import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/price_formatter.dart';
import 'package:zapas/core/widgets/option_tile.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/step_tracker.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/orders/domain/entities/order_entity.dart';
import 'package:zapas/features/orders/presentation/bloc/orders_bloc.dart';

class OrderTrackingPage extends StatefulWidget {
  const OrderTrackingPage({super.key, this.orderId});

  final String? orderId;

  @override
  State<OrderTrackingPage> createState() => _OrderTrackingPageState();
}

class _OrderTrackingPageState extends State<OrderTrackingPage> {
  @override
  void initState() {
    super.initState();
    final id = widget.orderId;
    if (id != null && id.isNotEmpty) {
      context.read<OrdersBloc>().add(OrderOpened(id));
    } else {
      context.read<OrdersBloc>().add(const OrdersLoaded());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<OrdersBloc>().state;
    final order = state.activeOrder ??
        (state.orders.isNotEmpty ? state.orders.first : null);

    if (order == null) {
      return const ZScaffold(
        body: Center(child: CircularProgressIndicator(color: ZColors.acc)),
      );
    }

    final stageIndex = order.stage.stepIndex;
    final headline = switch (order.stage) {
      OrderStage.confirmed => l10n.trackingHeadline0,
      OrderStage.packed => l10n.trackingHeadline1,
      OrderStage.onTheWay => l10n.trackingHeadline2,
      OrderStage.delivered => l10n.trackingHeadline3,
    };
    final subtext = switch (order.stage) {
      OrderStage.confirmed => l10n.trackingSub0,
      OrderStage.packed => l10n.trackingSub1,
      OrderStage.onTheWay => l10n.trackingSub2,
      OrderStage.delivered => l10n.trackingSub3(order.dateLabel),
    };

    return ZScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ZTopBar(
              title: l10n.orderTitle(order.id),
              onBack: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.orders),
            ),
            StepTracker(
              currentStepIndex: stageIndex,
              labels: [
                l10n.stageConfirmed,
                l10n.stagePacked,
                l10n.stageOnTheWay,
                l10n.stageDelivered,
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 26, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tarjeta de estado actual con zapatilla
                  ClipRRect(
                    borderRadius: BorderRadius.circular(ZRadius.largeCard),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(ZRadius.largeCard),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            ZColors.trackingCardStart,
                            ZColors.trackingCardEnd,
                          ],
                        ),
                        border: ZDecorations.panelBorder,
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          if (order.lines.isNotEmpty)
                            Positioned(
                              right: -18,
                              bottom: -4,
                              child: IgnorePointer(
                                child: Transform.rotate(
                                  angle: -8 * math.pi / 180,
                                  child: SizedBox(
                                    width: 176,
                                    height: 104,
                                    child: ProductShoeArt(
                                      colorway: order.lines.first.colorway,
                                      productId: order.lines.first.productId,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.all(22),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 210),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    headline,
                                    style: ZTypography.inter(
                                      fontSize: 21,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.035 * 21,
                                      height: 1.18,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    subtext,
                                    style: ZTypography.inter(
                                      fontSize: 13,
                                      color: ZColors.ink2,
                                      height: 1.45,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Repartidor en estado "En camino"
                  if (order.stage == OrderStage.onTheWay) ...[
                    const SizedBox(height: 16),
                    OptionTile(
                      icon: ZIconName.truck,
                      title: l10n.courierName,
                      subtitle: l10n.courierDetails,
                      accentIcon: true,
                      trailing: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: ZColors.accSoft,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const ZIcon(
                          ZIconName.bell,
                          size: 18,
                          color: ZColors.acc2,
                        ),
                      ),
                    ),
                  ],

                  // Lo que viene
                  const SizedBox(height: 22),
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 9),
                    child: Text(
                      l10n.whatsComing.toUpperCase(),
                      style: ZTypography.groupHeader,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: ZColors.card,
                      borderRadius: BorderRadius.circular(ZRadius.button),
                      border: ZDecorations.panelBorder,
                    ),
                    child: Column(
                      children: [
                        for (var i = 0; i < order.lines.length; i++)
                          _OrderLineTile(
                            line: order.lines[i],
                            showDivider: i < order.lines.length - 1,
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  _TrackingInfoRow(
                    label: l10n.addressLabel,
                    value: order.addressDetail,
                  ),
                  _TrackingInfoRow(
                    label: l10n.shipping,
                    value: order.shippingMethodName,
                  ),
                  _TrackingInfoRow(
                    label: l10n.totalPaid,
                    value: PriceFormatter.exact(order.total),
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
}

class _OrderLineTile extends StatelessWidget {
  const _OrderLineTile({
    required this.line,
    required this.showDivider,
  });

  final OrderLine line;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: showDivider
          ? const BoxDecoration(
              border: Border(bottom: BorderSide(color: ZColors.line, width: 1)),
            )
          : null,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 40,
            decoration: BoxDecoration(
              color: ZColors.card2,
              borderRadius: BorderRadius.circular(13),
            ),
            padding: const EdgeInsets.all(3),
            child: ProductShoeArt(
              colorway: line.colorway,
              productId: line.productId,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.productName,
                  style: ZTypography.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  l10n.orderLineMeta(
                    line.size,
                    line.colorway.name,
                    line.quantity,
                  ),
                  style: ZTypography.inter(
                    fontSize: 11.5,
                    color: ZColors.ink2,
                  ),
                ),
              ],
            ),
          ),
          Text(
            PriceFormatter.whole(line.lineTotal),
            style: ZTypography.inter(fontSize: 12, color: ZColors.ink2),
          ),
        ],
      ),
    );
  }
}

class _TrackingInfoRow extends StatelessWidget {
  const _TrackingInfoRow({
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
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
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
          ),
        ],
      ),
    );
  }
}
