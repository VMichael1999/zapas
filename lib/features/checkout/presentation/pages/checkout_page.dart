import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/price_formatter.dart';
import 'package:zapas/core/widgets/option_tile.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/checkout/presentation/bloc/checkout_bloc.dart';
import 'package:zapas/features/orders/presentation/bloc/orders_bloc.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  @override
  void initState() {
    super.initState();
    final cartItems = context.read<CartBloc>().state.items;
    final account = context.read<AccountBloc>().state.data;
    context.read<CheckoutBloc>().add(
          CheckoutStarted(
            items: cartItems,
            addressId: account?.defaultAddressId ?? 'casa',
            paymentMethodId: account?.defaultPaymentMethodId ?? 'visa',
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = context.watch<AccountBloc>().state.data;

    return BlocConsumer<CheckoutBloc, CheckoutState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == CheckoutStatus.confirmed &&
            state.confirmedOrder != null) {
          context.read<CartBloc>().add(const CartStarted());
          context.read<OrdersBloc>().add(OrderRegistered(state.confirmedOrder!));
          context.read<CheckoutBloc>().add(const CheckoutReset());
          context.go(AppRoutes.orderConfirmed);
        }
      },
      builder: (context, checkout) {
        final addresses = account?.addresses ?? const [];
        final payments = account?.paymentMethods ?? const [];
        final shippingOptions = checkout.shippingOptions;
        final summary = checkout.summary;

        String selectedAddressDetail() {
          for (final a in addresses) {
            if (a.id == checkout.selectedAddressId) return a.detail;
          }
          return addresses.isNotEmpty
              ? addresses.first.detail
              : 'Av. Pardo 1240, dpto 502 · Miraflores';
        }

        return ZScaffold(
          bottomDock: ZButton(
            label: l10n.payAmount(PriceFormatter.exact(summary.total)),
            enabled: !summary.isEmpty &&
                checkout.status != CheckoutStatus.submitting,
            onPressed: () => context.read<CheckoutBloc>().add(
                  CheckoutSubmitted(addressDetail: selectedAddressDetail()),
                ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 130),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ZTopBar(title: l10n.checkoutTitle),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _GroupLabel(l10n.deliverTo),
                      for (final addr in addresses)
                        OptionTile(
                          icon: ZIcon.fromKey(addr.iconKey),
                          title: addr.label,
                          subtitle: addr.detail,
                          selected: checkout.selectedAddressId == addr.id,
                          onTap: () {
                            context
                                .read<CheckoutBloc>()
                                .add(CheckoutAddressSelected(addr.id));
                            context
                                .read<AccountBloc>()
                                .add(AccountDefaultAddressChanged(addr.id));
                          },
                        ),
                      const SizedBox(height: 12),
                      _GroupLabel(l10n.shipping),
                      for (final opt in shippingOptions)
                        OptionTile(
                          icon: ZIconName.truck,
                          title: opt.name,
                          subtitle: opt.subtitle,
                          selected: checkout.selectedShippingId == opt.id,
                          onTap: () => context
                              .read<CheckoutBloc>()
                              .add(CheckoutShippingSelected(opt.id)),
                        ),
                      const SizedBox(height: 12),
                      _GroupLabel(l10n.payWith),
                      for (final pm in payments)
                        OptionTile(
                          icon: ZIcon.fromKey(pm.iconKey),
                          title: pm.title,
                          subtitle: pm.subtitle,
                          selected: checkout.selectedPaymentMethodId == pm.id,
                          onTap: () {
                            context
                                .read<CheckoutBloc>()
                                .add(CheckoutPaymentSelected(pm.id));
                            context
                                .read<AccountBloc>()
                                .add(AccountDefaultPaymentChanged(pm.id));
                          },
                        ),
                      const SizedBox(height: 12),
                      _GroupLabel(l10n.coupon),
                      OptionTile(
                        icon: ZIconName.ticket,
                        title: l10n.couponCodeVerano,
                        subtitle: checkout.couponApplied
                            ? l10n.couponAppliedSubtitle
                            : l10n.couponTapToApply,
                        selected: checkout.couponApplied,
                        onTap: () {
                          final willApply = !checkout.couponApplied;
                          context
                              .read<CheckoutBloc>()
                              .add(const CheckoutCouponToggled());
                          ZToast.show(
                            context,
                            willApply
                                ? l10n.couponAppliedToast
                                : l10n.couponRemovedToast,
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      _CheckoutSummaryRow(
                        label: l10n.subtotalPairs(summary.totalCount),
                        value: PriceFormatter.exact(summary.subtotal),
                      ),
                      _CheckoutSummaryRow(
                        label: l10n.shipping,
                        value: summary.shippingCost == 0
                            ? l10n.free
                            : PriceFormatter.exact(summary.shippingCost),
                      ),
                      if (checkout.couponApplied)
                        _CheckoutSummaryRow(
                          label: l10n.couponCodeVerano,
                          value: l10n.discountNegative(
                            PriceFormatter.exact(summary.discountAmount),
                          ),
                          valueColor: ZColors.ok,
                        ),
                      _CheckoutSummaryRow(
                        label: l10n.total,
                        value: PriceFormatter.exact(summary.total),
                        isTotal: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 9),
      child: Text(text.toUpperCase(), style: ZTypography.groupHeader),
    );
  }
}

class _CheckoutSummaryRow extends StatelessWidget {
  const _CheckoutSummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool isTotal;
  final Color? valueColor;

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
                    color: valueColor ?? ZColors.ink,
                  ),
          ),
        ],
      ),
    );
  }
}
