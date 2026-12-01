import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/option_tile.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_round_button.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = context.watch<AccountBloc>().state.data;
    final payments = account?.paymentMethods ?? const [];
    final defaultId = account?.defaultPaymentMethodId ?? 'visa';

    return ZScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ZTopBar(
              title: l10n.paymentMethodsTitle,
              trailing: ZRoundButton(
                icon: ZIconName.plus,
                semanticLabel: l10n.add,
                onPressed: () => context.push(AppRoutes.newCard),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final pm in payments)
                    OptionTile(
                      icon: ZIcon.fromKey(pm.iconKey),
                      title: pm.id == defaultId
                          ? '${pm.title}${l10n.defaultMascSuffix}'
                          : pm.title,
                      subtitle: pm.subtitle,
                      selected: pm.id == defaultId,
                      onTap: () => context
                          .read<AccountBloc>()
                          .add(AccountDefaultPaymentChanged(pm.id)),
                    ),
                  const SizedBox(height: 4),
                  Text(l10n.prototypeDemoDataHint, style: ZTypography.label),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
