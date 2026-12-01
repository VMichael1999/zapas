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

class AddressesPage extends StatelessWidget {
  const AddressesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = context.watch<AccountBloc>().state.data;
    final addresses = account?.addresses ?? const [];
    final defaultId = account?.defaultAddressId ?? 'casa';

    return ZScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ZTopBar(
              title: l10n.addressesTitle,
              trailing: ZRoundButton(
                icon: ZIconName.plus,
                semanticLabel: l10n.add,
                onPressed: () => context.push(AppRoutes.newAddress),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final addr in addresses)
                    OptionTile(
                      icon: ZIcon.fromKey(addr.iconKey),
                      title: addr.id == defaultId
                          ? '${addr.label}${l10n.defaultSuffix}'
                          : addr.label,
                      subtitle: addr.detail,
                      selected: addr.id == defaultId,
                      onTap: () => context
                          .read<AccountBloc>()
                          .add(AccountDefaultAddressChanged(addr.id)),
                    ),
                  const SizedBox(height: 4),
                  Text(l10n.tapAddressDefaultHint, style: ZTypography.label),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
