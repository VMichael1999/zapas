import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';
import 'package:zapas/features/checkout/presentation/bloc/checkout_bloc.dart';

class CouponsPage extends StatelessWidget {
  const CouponsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final coupons = context.watch<AccountBloc>().state.data?.coupons ?? const [];

    return ZScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ZTopBar(title: l10n.couponsTitle),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final coupon in coupons)
                    Opacity(
                      opacity: coupon.isActive ? 1.0 : 0.45,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: ZColors.card,
                          borderRadius: BorderRadius.circular(ZRadius.orderCard),
                          border: ZDecorations.panelBorder,
                        ),
                        child: IntrinsicHeight(
                          child: Row(
                            children: [
                              Container(width: 5, color: ZColors.acc),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 74,
                                        child: Text(
                                          coupon.discountLabel,
                                          textAlign: TextAlign.center,
                                          style: ZTypography.inter(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: -0.04 * 22,
                                            color: ZColors.acc,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              coupon.code,
                                              style: ZTypography.inter(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.04 * 14,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              l10n.couponMeta(
                                                coupon.title,
                                                coupon.subtitle,
                                              ),
                                              style: ZTypography.inter(
                                                fontSize: 11.5,
                                                color: ZColors.ink2,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      if (coupon.isActive)
                                        GestureDetector(
                                          onTap: () {
                                            context.read<CheckoutBloc>().add(
                                                  CheckoutCouponToggled(
                                                    forceValue: coupon.code ==
                                                        'VERANO10',
                                                  ),
                                                );
                                            ZToast.show(
                                              context,
                                              l10n.couponReadyToast(coupon.code),
                                            );
                                          },
                                          child: Container(
                                            height: 34,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                            ),
                                            decoration: BoxDecoration(
                                              color: ZColors.accSoft,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            alignment: Alignment.center,
                                            child: Text(
                                              l10n.useCoupon,
                                              style: ZTypography.inter(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                color: ZColors.acc2,
                                              ),
                                            ),
                                          ),
                                        )
                                      else
                                        Text(
                                          l10n.usedCoupon,
                                          style: ZTypography.label,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 2),
                  Text(l10n.couponsNote, style: ZTypography.label),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
