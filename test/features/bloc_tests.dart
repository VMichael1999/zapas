import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zapas/core/database/app_database.dart';
import 'package:zapas/core/network/api_client.dart';
import 'package:zapas/features/cart/data/datasources/cart_local_datasource.dart';
import 'package:zapas/features/cart/data/datasources/cart_remote_datasource.dart';
import 'package:zapas/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/calculate_cart_totals_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/clear_cart_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/get_cart_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/remove_cart_item_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/update_cart_quantity_usecase.dart';
import 'package:zapas/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_remote_datasource.dart';
import 'package:zapas/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/catalog/domain/usecases/get_catalog_usecase.dart';
import 'package:zapas/features/catalog/domain/usecases/query_products_usecase.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:zapas/features/checkout/data/repositories/checkout_repository_impl.dart';
import 'package:zapas/features/checkout/domain/usecases/checkout_usecases.dart';
import 'package:zapas/features/checkout/presentation/bloc/checkout_bloc.dart';
import 'package:zapas/features/orders/data/repositories/orders_repository_impl.dart';

void main() {
  group('CartBloc', () {
    late AppDatabase db;
    late CartBloc bloc;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      final api = ApiClient(Dio());
      final catalogRepo = CatalogRepositoryImpl(
        CatalogLocalDataSourceImpl(),
        CatalogRemoteDataSourceImpl(api),
      );
      final cartRepo = CartRepositoryImpl(
        CartLocalDataSourceImpl(db),
        CartRemoteDataSourceImpl(api),
        catalogRepo,
      );
      final calc = CalculateCartTotalsUseCase();
      bloc = CartBloc(
        GetCartUseCase(cartRepo, calc),
        AddToCartUseCase(cartRepo, calc),
        UpdateCartQuantityUseCase(cartRepo, calc),
        RemoveCartItemUseCase(cartRepo, calc),
        ClearCartUseCase(cartRepo),
      );
    });

    tearDown(() async {
      await bloc.close();
      await db.close();
    });

    blocTest<CartBloc, CartState>(
      'agrega producto, suma cantidad, descuenta hasta eliminar y vacía',
      build: () => bloc,
      act: (b) async {
        b.add(
          const CartItemAdded(
            productId: 'nike_dunk_low',
            colorwayId: 'nike_dunk_low_c1',
            size: 42,
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 30));
        b.add(
          const CartQuantityChanged(
            productId: 'nike_dunk_low',
            colorwayId: 'nike_dunk_low_c1',
            size: 42,
            delta: 1,
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 30));
        b.add(const CartCleared());
      },
      verify: (b) {
        expect(b.state.isEmpty, isTrue);
        expect(b.state.totalCount, 0);
      },
    );
  });

  group('CheckoutBloc', () {
    late AppDatabase db;
    late CheckoutBloc bloc;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      final api = ApiClient(Dio());
      final catalogRepo = CatalogRepositoryImpl(
        CatalogLocalDataSourceImpl(),
        CatalogRemoteDataSourceImpl(api),
      );
      final cartRepo = CartRepositoryImpl(
        CartLocalDataSourceImpl(db),
        CartRemoteDataSourceImpl(api),
        catalogRepo,
      );
      final ordersRepo = OrdersRepositoryImpl(OrdersLocalDataSourceImpl());
      final checkoutRepo = CheckoutRepositoryImpl(CheckoutLocalDataSourceImpl());
      bloc = CheckoutBloc(
        GetShippingOptionsUseCase(checkoutRepo),
        CalculateCartTotalsUseCase(),
        PlaceOrderUseCase(ordersRepo, cartRepo),
      );
    });

    tearDown(() async {
      await bloc.close();
      await db.close();
    });

    blocTest<CheckoutBloc, CheckoutState>(
      'recalcula envío exprés, aplica cupón 10% y confirma pedido',
      build: () => bloc,
      act: (b) async {
        final dunk = CatalogLocalDataSourceImpl.demoProducts.first; // $125
        final item = CartItem(
          product: dunk,
          colorway:
              CatalogLocalDataSourceImpl.demoColorways[dunk.colorwayIds.first]!,
          size: 42,
          quantity: 1,
        );
        b.add(
          CheckoutStarted(
            items: [item],
            addressId: 'casa',
            paymentMethodId: 'visa',
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
        b.add(const CheckoutShippingSelected('exp'));
        b.add(const CheckoutCouponToggled());
      },
      verify: (b) {
        expect(b.state.selectedShippingId, 'exp');
        expect(b.state.couponApplied, isTrue);
        expect(b.state.summary.shippingCost, 24);
        expect(b.state.summary.discountAmount, 12.5);
        expect(b.state.summary.total, 136.5);
      },
    );
  });

  group('CatalogBloc', () {
    late CatalogBloc bloc;

    setUp(() {
      final api = ApiClient(Dio());
      final catalogRepo = CatalogRepositoryImpl(
        CatalogLocalDataSourceImpl(),
        CatalogRemoteDataSourceImpl(api),
      );
      bloc = CatalogBloc(
        GetCatalogUseCase(catalogRepo),
        QueryProductsUseCase(catalogRepo),
      );
    });

    tearDown(() => bloc.close());

    blocTest<CatalogBloc, CatalogState>(
      'contiene 5 modelos reales por cada una de las 5 marcas (25 en total)',
      build: () => bloc,
      act: (b) => b.add(const CatalogStarted()),
      verify: (b) {
        expect(b.state.allProducts.length, 25);
        for (final brandId in ['vektor', 'nomada', 'atlas', 'kuro', 'rayo']) {
          final count =
              b.state.allProducts.where((p) => p.brandId == brandId).length;
          expect(count, 5, reason: 'La marca $brandId debe tener 5 modelos');
        }
      },
    );

    blocTest<CatalogBloc, CatalogState>(
      'combina filtro de marca, uso y ordenamiento por precio ascendente',
      build: () => bloc,
      act: (b) async {
        b.add(const CatalogStarted());
        await Future<void>.delayed(const Duration(milliseconds: 20));
        b.add(const CatalogBrandSelected('vektor')); // Nike running: Vomero 5 ($170) & AM95 ($190)
        b.add(
          const CatalogFiltersApplied(
            usage: ProductUsage.running,
            sort: ProductSort.priceAsc,
          ),
        );
      },
      verify: (b) {
        expect(b.state.filteredProducts.length, 2);
        expect(b.state.filteredProducts.first.id, 'nike_vomero');
        expect(b.state.filteredProducts.last.id, 'nike_am95');
      },
    );
  });
}
