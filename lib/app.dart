import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/di/injection.dart';
import 'package:zapas/core/router/app_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_theme.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';
import 'package:zapas/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:zapas/features/checkout/presentation/bloc/checkout_bloc.dart';
import 'package:zapas/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:zapas/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:zapas/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:zapas/features/product/presentation/bloc/product_bloc.dart';
import 'package:zapas/l10n/generated/app_localizations.dart';

class ZapasApp extends StatefulWidget {
  const ZapasApp({super.key, this.initialLocation = AppRoutes.splash});

  final String initialLocation;

  @override
  State<ZapasApp> createState() => _ZapasAppState();
}

class _ZapasAppState extends State<ZapasApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(initialLocation: widget.initialLocation);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>.value(value: getIt<AuthBloc>()),
        BlocProvider<CatalogBloc>.value(
          value: getIt<CatalogBloc>()..add(const CatalogStarted()),
        ),
        BlocProvider<ProductBloc>.value(value: getIt<ProductBloc>()),
        BlocProvider<FavoritesBloc>.value(
          value: getIt<FavoritesBloc>()..add(const FavoritesLoaded()),
        ),
        BlocProvider<CartBloc>.value(
          value: getIt<CartBloc>()..add(const CartStarted()),
        ),
        BlocProvider<CheckoutBloc>.value(value: getIt<CheckoutBloc>()),
        BlocProvider<OrdersBloc>.value(
          value: getIt<OrdersBloc>()..add(const OrdersLoaded()),
        ),
        BlocProvider<AccountBloc>.value(
          value: getIt<AccountBloc>()..add(const AccountLoaded()),
        ),
        BlocProvider<NotificationsBloc>.value(
          value: getIt<NotificationsBloc>()..add(const NotificationsLoaded()),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Zapas',
        theme: ZTheme.dark,
        locale: const Locale('es'),
        supportedLocales: const [Locale('es')],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routerConfig: _router,
      ),
    );
  }
}
