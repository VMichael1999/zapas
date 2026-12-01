// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:zapas/core/database/app_database.dart' as _i826;
import 'package:zapas/core/di/register_module.dart' as _i933;
import 'package:zapas/core/network/api_client.dart' as _i1016;
import 'package:zapas/features/account/data/repositories/account_repository_impl.dart'
    as _i523;
import 'package:zapas/features/account/domain/repositories/account_repository.dart'
    as _i578;
import 'package:zapas/features/account/domain/usecases/account_usecases.dart'
    as _i895;
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart'
    as _i948;
import 'package:zapas/features/auth/data/repositories/auth_repository_impl.dart'
    as _i916;
import 'package:zapas/features/auth/domain/repositories/auth_repository.dart'
    as _i957;
import 'package:zapas/features/auth/domain/usecases/auth_usecases.dart'
    as _i770;
import 'package:zapas/features/auth/presentation/bloc/auth_bloc.dart' as _i503;
import 'package:zapas/features/cart/data/datasources/cart_local_datasource.dart'
    as _i427;
import 'package:zapas/features/cart/data/datasources/cart_remote_datasource.dart'
    as _i482;
import 'package:zapas/features/cart/data/repositories/cart_repository_impl.dart'
    as _i278;
import 'package:zapas/features/cart/domain/repositories/cart_repository.dart'
    as _i834;
import 'package:zapas/features/cart/domain/usecases/add_to_cart_usecase.dart'
    as _i500;
import 'package:zapas/features/cart/domain/usecases/calculate_cart_totals_usecase.dart'
    as _i615;
import 'package:zapas/features/cart/domain/usecases/clear_cart_usecase.dart'
    as _i797;
import 'package:zapas/features/cart/domain/usecases/get_cart_usecase.dart'
    as _i806;
import 'package:zapas/features/cart/domain/usecases/remove_cart_item_usecase.dart'
    as _i319;
import 'package:zapas/features/cart/domain/usecases/update_cart_quantity_usecase.dart'
    as _i852;
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart' as _i308;
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart'
    as _i621;
import 'package:zapas/features/catalog/data/datasources/catalog_remote_datasource.dart'
    as _i63;
import 'package:zapas/features/catalog/data/repositories/catalog_repository_impl.dart'
    as _i461;
import 'package:zapas/features/catalog/domain/repositories/catalog_repository.dart'
    as _i751;
import 'package:zapas/features/catalog/domain/usecases/get_catalog_usecase.dart'
    as _i158;
import 'package:zapas/features/catalog/domain/usecases/query_products_usecase.dart'
    as _i119;
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart'
    as _i764;
import 'package:zapas/features/checkout/data/repositories/checkout_repository_impl.dart'
    as _i948;
import 'package:zapas/features/checkout/domain/repositories/checkout_repository.dart'
    as _i709;
import 'package:zapas/features/checkout/domain/usecases/checkout_usecases.dart'
    as _i696;
import 'package:zapas/features/checkout/presentation/bloc/checkout_bloc.dart'
    as _i65;
import 'package:zapas/features/favorites/data/datasources/favorites_local_datasource.dart'
    as _i336;
import 'package:zapas/features/favorites/data/datasources/favorites_remote_datasource.dart'
    as _i959;
import 'package:zapas/features/favorites/data/repositories/favorites_repository_impl.dart'
    as _i107;
import 'package:zapas/features/favorites/domain/repositories/favorites_repository.dart'
    as _i829;
import 'package:zapas/features/favorites/domain/usecases/get_favorites_usecase.dart'
    as _i968;
import 'package:zapas/features/favorites/domain/usecases/sync_favorites_usecase.dart'
    as _i313;
import 'package:zapas/features/favorites/domain/usecases/toggle_favorite_usecase.dart'
    as _i85;
import 'package:zapas/features/favorites/presentation/bloc/favorites_bloc.dart'
    as _i737;
import 'package:zapas/features/notifications/data/repositories/notifications_repository_impl.dart'
    as _i567;
import 'package:zapas/features/notifications/domain/usecases/notifications_usecases.dart'
    as _i247;
import 'package:zapas/features/notifications/presentation/bloc/notifications_bloc.dart'
    as _i776;
import 'package:zapas/features/onboarding/data/repositories/onboarding_repository_impl.dart'
    as _i99;
import 'package:zapas/features/onboarding/domain/usecases/onboarding_usecases.dart'
    as _i593;
import 'package:zapas/features/onboarding/presentation/bloc/onboarding_bloc.dart'
    as _i937;
import 'package:zapas/features/orders/data/repositories/orders_repository_impl.dart'
    as _i751;
import 'package:zapas/features/orders/domain/repositories/orders_repository.dart'
    as _i899;
import 'package:zapas/features/orders/domain/usecases/orders_usecases.dart'
    as _i60;
import 'package:zapas/features/orders/presentation/bloc/orders_bloc.dart'
    as _i119;
import 'package:zapas/features/product/data/datasources/product_local_datasource.dart'
    as _i645;
import 'package:zapas/features/product/data/repositories/product_repository_impl.dart'
    as _i653;
import 'package:zapas/features/product/domain/repositories/product_repository.dart'
    as _i1068;
import 'package:zapas/features/product/domain/usecases/get_product_detail_usecase.dart'
    as _i137;
import 'package:zapas/features/product/domain/usecases/get_product_reviews_usecase.dart'
    as _i382;
import 'package:zapas/features/product/presentation/bloc/product_bloc.dart'
    as _i758;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i826.AppDatabase>(() => registerModule.appDatabase);
    gh.lazySingleton<_i615.CalculateCartTotalsUseCase>(
      () => _i615.CalculateCartTotalsUseCase(),
    );
    gh.lazySingleton<_i645.ProductLocalDataSource>(
      () => _i645.ProductLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i567.NotificationsLocalDataSource>(
      () => _i567.NotificationsLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i916.AuthLocalDataSource>(
      () => _i916.AuthLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i948.CheckoutLocalDataSource>(
      () => _i948.CheckoutLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i621.CatalogLocalDataSource>(
      () => _i621.CatalogLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i1016.ApiClient>(
      () => registerModule.apiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i593.OnboardingRepository>(
      () => _i99.OnboardingRepositoryImpl(),
    );
    gh.lazySingleton<_i247.NotificationsRepository>(
      () => _i567.NotificationsRepositoryImpl(
        gh<_i567.NotificationsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i523.AccountLocalDataSource>(
      () => _i523.AccountLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i751.OrdersLocalDataSource>(
      () => _i751.OrdersLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i427.CartLocalDataSource>(
      () => _i427.CartLocalDataSourceImpl(gh<_i826.AppDatabase>()),
    );
    gh.lazySingleton<_i63.CatalogRemoteDataSource>(
      () => _i63.CatalogRemoteDataSourceImpl(gh<_i1016.ApiClient>()),
    );
    gh.lazySingleton<_i482.CartRemoteDataSource>(
      () => _i482.CartRemoteDataSourceImpl(gh<_i1016.ApiClient>()),
    );
    gh.lazySingleton<_i957.AuthRepository>(
      () => _i916.AuthRepositoryImpl(gh<_i916.AuthLocalDataSource>()),
    );
    gh.lazySingleton<_i959.FavoritesRemoteDataSource>(
      () => _i959.FavoritesRemoteDataSourceImpl(gh<_i1016.ApiClient>()),
    );
    gh.lazySingleton<_i578.AccountRepository>(
      () => _i523.AccountRepositoryImpl(gh<_i523.AccountLocalDataSource>()),
    );
    gh.lazySingleton<_i336.FavoritesLocalDataSource>(
      () => _i336.FavoritesLocalDataSourceImpl(gh<_i826.AppDatabase>()),
    );
    gh.lazySingleton<_i751.CatalogRepository>(
      () => _i461.CatalogRepositoryImpl(
        gh<_i621.CatalogLocalDataSource>(),
        gh<_i63.CatalogRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i709.CheckoutRepository>(
      () => _i948.CheckoutRepositoryImpl(gh<_i948.CheckoutLocalDataSource>()),
    );
    gh.lazySingleton<_i829.FavoritesRepository>(
      () => _i107.FavoritesRepositoryImpl(
        gh<_i336.FavoritesLocalDataSource>(),
        gh<_i959.FavoritesRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i85.ToggleFavoriteUseCase>(
      () => _i85.ToggleFavoriteUseCase(gh<_i829.FavoritesRepository>()),
    );
    gh.lazySingleton<_i313.SyncFavoritesUseCase>(
      () => _i313.SyncFavoritesUseCase(gh<_i829.FavoritesRepository>()),
    );
    gh.lazySingleton<_i968.GetFavoritesUseCase>(
      () => _i968.GetFavoritesUseCase(gh<_i829.FavoritesRepository>()),
    );
    gh.lazySingleton<_i1068.ProductRepository>(
      () => _i653.ProductRepositoryImpl(
        gh<_i751.CatalogRepository>(),
        gh<_i645.ProductLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i247.GetNotificationsUseCase>(
      () => _i247.GetNotificationsUseCase(gh<_i247.NotificationsRepository>()),
    );
    gh.lazySingleton<_i247.MarkAllNotificationsReadUseCase>(
      () => _i247.MarkAllNotificationsReadUseCase(
        gh<_i247.NotificationsRepository>(),
      ),
    );
    gh.lazySingleton<_i696.GetShippingOptionsUseCase>(
      () => _i696.GetShippingOptionsUseCase(gh<_i709.CheckoutRepository>()),
    );
    gh.lazySingleton<_i593.GetOnboardingStepsUseCase>(
      () => _i593.GetOnboardingStepsUseCase(gh<_i593.OnboardingRepository>()),
    );
    gh.lazySingleton<_i593.CompleteOnboardingUseCase>(
      () => _i593.CompleteOnboardingUseCase(gh<_i593.OnboardingRepository>()),
    );
    gh.lazySingleton<_i770.SignInUseCase>(
      () => _i770.SignInUseCase(gh<_i957.AuthRepository>()),
    );
    gh.lazySingleton<_i770.RegisterUseCase>(
      () => _i770.RegisterUseCase(gh<_i957.AuthRepository>()),
    );
    gh.lazySingleton<_i770.OAuthSignInUseCase>(
      () => _i770.OAuthSignInUseCase(gh<_i957.AuthRepository>()),
    );
    gh.lazySingleton<_i770.GuestSignInUseCase>(
      () => _i770.GuestSignInUseCase(gh<_i957.AuthRepository>()),
    );
    gh.lazySingleton<_i770.SignOutUseCase>(
      () => _i770.SignOutUseCase(gh<_i957.AuthRepository>()),
    );
    gh.lazySingleton<_i770.ResetPasswordUseCase>(
      () => _i770.ResetPasswordUseCase(gh<_i957.AuthRepository>()),
    );
    gh.lazySingleton<_i899.OrdersRepository>(
      () => _i751.OrdersRepositoryImpl(gh<_i751.OrdersLocalDataSource>()),
    );
    gh.lazySingleton<_i737.FavoritesBloc>(
      () => _i737.FavoritesBloc(
        gh<_i968.GetFavoritesUseCase>(),
        gh<_i85.ToggleFavoriteUseCase>(),
      ),
    );
    gh.lazySingleton<_i834.CartRepository>(
      () => _i278.CartRepositoryImpl(
        gh<_i427.CartLocalDataSource>(),
        gh<_i482.CartRemoteDataSource>(),
        gh<_i751.CatalogRepository>(),
      ),
    );
    gh.lazySingleton<_i119.QueryProductsUseCase>(
      () => _i119.QueryProductsUseCase(gh<_i751.CatalogRepository>()),
    );
    gh.lazySingleton<_i158.GetCatalogUseCase>(
      () => _i158.GetCatalogUseCase(gh<_i751.CatalogRepository>()),
    );
    gh.lazySingleton<_i895.GetAccountDataUseCase>(
      () => _i895.GetAccountDataUseCase(gh<_i578.AccountRepository>()),
    );
    gh.lazySingleton<_i895.UpdateProfileUseCase>(
      () => _i895.UpdateProfileUseCase(gh<_i578.AccountRepository>()),
    );
    gh.lazySingleton<_i895.AddAddressUseCase>(
      () => _i895.AddAddressUseCase(gh<_i578.AccountRepository>()),
    );
    gh.lazySingleton<_i895.SetDefaultAddressUseCase>(
      () => _i895.SetDefaultAddressUseCase(gh<_i578.AccountRepository>()),
    );
    gh.lazySingleton<_i895.AddPaymentMethodUseCase>(
      () => _i895.AddPaymentMethodUseCase(gh<_i578.AccountRepository>()),
    );
    gh.lazySingleton<_i895.SetDefaultPaymentMethodUseCase>(
      () => _i895.SetDefaultPaymentMethodUseCase(gh<_i578.AccountRepository>()),
    );
    gh.lazySingleton<_i797.ClearCartUseCase>(
      () => _i797.ClearCartUseCase(gh<_i834.CartRepository>()),
    );
    gh.lazySingleton<_i797.SyncCartUseCase>(
      () => _i797.SyncCartUseCase(gh<_i834.CartRepository>()),
    );
    gh.lazySingleton<_i500.AddToCartUseCase>(
      () => _i500.AddToCartUseCase(
        gh<_i834.CartRepository>(),
        gh<_i615.CalculateCartTotalsUseCase>(),
      ),
    );
    gh.lazySingleton<_i319.RemoveCartItemUseCase>(
      () => _i319.RemoveCartItemUseCase(
        gh<_i834.CartRepository>(),
        gh<_i615.CalculateCartTotalsUseCase>(),
      ),
    );
    gh.lazySingleton<_i806.GetCartUseCase>(
      () => _i806.GetCartUseCase(
        gh<_i834.CartRepository>(),
        gh<_i615.CalculateCartTotalsUseCase>(),
      ),
    );
    gh.lazySingleton<_i852.UpdateCartQuantityUseCase>(
      () => _i852.UpdateCartQuantityUseCase(
        gh<_i834.CartRepository>(),
        gh<_i615.CalculateCartTotalsUseCase>(),
      ),
    );
    gh.lazySingleton<_i382.GetProductReviewsUseCase>(
      () => _i382.GetProductReviewsUseCase(gh<_i1068.ProductRepository>()),
    );
    gh.lazySingleton<_i137.GetProductDetailUseCase>(
      () => _i137.GetProductDetailUseCase(gh<_i1068.ProductRepository>()),
    );
    gh.lazySingleton<_i764.CatalogBloc>(
      () => _i764.CatalogBloc(
        gh<_i158.GetCatalogUseCase>(),
        gh<_i119.QueryProductsUseCase>(),
      ),
    );
    gh.factory<_i937.OnboardingBloc>(
      () => _i937.OnboardingBloc(
        gh<_i593.GetOnboardingStepsUseCase>(),
        gh<_i593.CompleteOnboardingUseCase>(),
      ),
    );
    gh.lazySingleton<_i948.AccountBloc>(
      () => _i948.AccountBloc(
        gh<_i895.GetAccountDataUseCase>(),
        gh<_i895.UpdateProfileUseCase>(),
        gh<_i895.AddAddressUseCase>(),
        gh<_i895.SetDefaultAddressUseCase>(),
        gh<_i895.AddPaymentMethodUseCase>(),
        gh<_i895.SetDefaultPaymentMethodUseCase>(),
      ),
    );
    gh.lazySingleton<_i60.GetOrdersUseCase>(
      () => _i60.GetOrdersUseCase(gh<_i899.OrdersRepository>()),
    );
    gh.lazySingleton<_i60.AdvanceOrderStageUseCase>(
      () => _i60.AdvanceOrderStageUseCase(gh<_i899.OrdersRepository>()),
    );
    gh.lazySingleton<_i776.NotificationsBloc>(
      () => _i776.NotificationsBloc(
        gh<_i247.GetNotificationsUseCase>(),
        gh<_i247.MarkAllNotificationsReadUseCase>(),
      ),
    );
    gh.lazySingleton<_i696.PlaceOrderUseCase>(
      () => _i696.PlaceOrderUseCase(
        gh<_i899.OrdersRepository>(),
        gh<_i834.CartRepository>(),
      ),
    );
    gh.lazySingleton<_i758.ProductBloc>(
      () => _i758.ProductBloc(
        gh<_i137.GetProductDetailUseCase>(),
        gh<_i382.GetProductReviewsUseCase>(),
      ),
    );
    gh.lazySingleton<_i503.AuthBloc>(
      () => _i503.AuthBloc(
        gh<_i770.SignInUseCase>(),
        gh<_i770.RegisterUseCase>(),
        gh<_i770.OAuthSignInUseCase>(),
        gh<_i770.GuestSignInUseCase>(),
        gh<_i770.SignOutUseCase>(),
        gh<_i770.ResetPasswordUseCase>(),
        gh<_i797.SyncCartUseCase>(),
        gh<_i313.SyncFavoritesUseCase>(),
      ),
    );
    gh.lazySingleton<_i308.CartBloc>(
      () => _i308.CartBloc(
        gh<_i806.GetCartUseCase>(),
        gh<_i500.AddToCartUseCase>(),
        gh<_i852.UpdateCartQuantityUseCase>(),
        gh<_i319.RemoveCartItemUseCase>(),
        gh<_i797.ClearCartUseCase>(),
      ),
    );
    gh.lazySingleton<_i119.OrdersBloc>(
      () => _i119.OrdersBloc(
        gh<_i60.GetOrdersUseCase>(),
        gh<_i60.AdvanceOrderStageUseCase>(),
      ),
    );
    gh.lazySingleton<_i65.CheckoutBloc>(
      () => _i65.CheckoutBloc(
        gh<_i696.GetShippingOptionsUseCase>(),
        gh<_i615.CalculateCartTotalsUseCase>(),
        gh<_i696.PlaceOrderUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i933.RegisterModule {}
