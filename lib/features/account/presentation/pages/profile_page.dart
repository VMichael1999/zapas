import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/confirm_sheet.dart';
import 'package:zapas/core/widgets/setting_row.dart';
import 'package:zapas/core/widgets/size_guide_sheet.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_nav_bar.dart';
import 'package:zapas/core/widgets/z_round_button.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';
import 'package:zapas/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:zapas/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:zapas/features/orders/presentation/bloc/orders_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = context.watch<AccountBloc>().state.data;
    final ordersCount = context.watch<OrdersBloc>().state.orders.length;
    final favsCount = context.watch<FavoritesBloc>().state.favoriteIds.length;
    final cartCount = context.watch<CartBloc>().state.totalCount;
    final unreadNotifs = context.watch<NotificationsBloc>().state.unreadCount;

    final profile = account?.profile;
    final addressesCount = account?.addresses.length ?? 2;
    final paymentsCount = account?.paymentMethods.length ?? 3;
    final activeCoupons = account?.activeCouponsCount ?? 2;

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ZTopBar(
              title: l10n.profile,
              trailing: ZRoundButton(
                icon: ZIconName.edit,
                semanticLabel: l10n.edit,
                onPressed: () => context.push(AppRoutes.editProfile),
              ),
            ),

            // Tarjeta de identidad
            Container(
              margin: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ZColors.card,
                borderRadius: BorderRadius.circular(ZRadius.productCard),
                border: ZDecorations.panelBorder,
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(ZRadius.buttonLarge),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [ZColors.acc2, ZColors.acc],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      profile?.initials ?? 'MD',
                      style: ZTypography.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile?.name ?? 'Michael Dev',
                          style: ZTypography.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.02 * 16,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          profile?.email ?? 'michaeldev@gmail.com',
                          style: ZTypography.inter(
                            fontSize: 12,
                            color: ZColors.ink2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Grupo Compras
            _ProfileGroup(
              title: l10n.purchasesSection,
              children: [
                SettingRow(
                  icon: ZIconName.box,
                  label: l10n.myOrdersTitle,
                  value: '${ordersCount > 0 ? ordersCount : 1}',
                  onTap: () => context.push(AppRoutes.orders),
                ),
                SettingRow(
                  icon: ZIconName.heart,
                  label: l10n.favoritesTitle,
                  value: '$favsCount',
                  onTap: () => context.go(AppRoutes.favorites),
                ),
                SettingRow(
                  icon: ZIconName.pin,
                  label: l10n.addressesTitle,
                  value: '$addressesCount',
                  onTap: () => context.push(AppRoutes.addresses),
                ),
                SettingRow(
                  icon: ZIconName.card,
                  label: l10n.paymentMethodsTitle,
                  value: '$paymentsCount',
                  showDivider: false,
                  onTap: () => context.push(AppRoutes.paymentMethods),
                ),
              ],
            ),

            // Grupo Preferencias
            _ProfileGroup(
              title: l10n.preferencesSection,
              children: [
                SettingRow(
                  icon: ZIconName.ruler,
                  label: l10n.mySize,
                  value: l10n.mySizeValue(profile?.shoeSizeEu ?? 42),
                  onTap: () => showSizeGuideSheet(context),
                ),
                SettingRow(
                  icon: ZIconName.bell,
                  label: l10n.notificationsTitle,
                  value: l10n.newCountTag(unreadNotifs),
                  onTap: () => context.push(AppRoutes.notifications),
                ),
                SettingRow(
                  icon: ZIconName.ticket,
                  label: l10n.couponsTitle,
                  value: l10n.activeCouponsTag(activeCoupons),
                  showDivider: false,
                  onTap: () => context.push(AppRoutes.coupons),
                ),
              ],
            ),

            // Cerrar sesión con confirmación
            _ProfileGroup(
              children: [
                SettingRow(
                  icon: ZIconName.logout,
                  label: l10n.logout,
                  labelColor: ZColors.acc2,
                  showChevron: false,
                  showDivider: false,
                  onTap: () => showConfirmSheet(
                    context: context,
                    title: l10n.logoutConfirmTitle,
                    message: l10n.logoutConfirmDesc,
                    confirmLabel: l10n.logout,
                    onConfirm: () {
                      context.read<AuthBloc>().add(const AuthSignOutRequested());
                      ZToast.show(context, l10n.sessionClosed);
                      context.go(AppRoutes.login);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileGroup extends StatelessWidget {
  const _ProfileGroup({this.title, required this.children});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 9),
              child: Text(title!.toUpperCase(), style: ZTypography.groupHeader),
            ),
          Container(
            decoration: BoxDecoration(
              color: ZColors.card,
              borderRadius: BorderRadius.circular(ZRadius.button),
              border: ZDecorations.panelBorder,
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
