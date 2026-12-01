import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zapas/core/database/app_database.dart';
import 'package:zapas/core/network/api_client.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/data/datasources/cart_local_datasource.dart';
import 'package:zapas/features/cart/data/datasources/cart_remote_datasource.dart';
import 'package:zapas/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/calculate_cart_totals_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/get_cart_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/update_cart_quantity_usecase.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_remote_datasource.dart';
import 'package:zapas/features/catalog/data/repositories/catalog_repository_impl.dart';

void main() {
  late AppDatabase db;
  late CalculateCartTotalsUseCase calculateTotals;
  late AddToCartUseCase addToCart;
  late UpdateCartQuantityUseCase updateQuantity;
  late GetCartUseCase getCart;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    final apiClient = ApiClient(Dio());
    final catalogRepo = CatalogRepositoryImpl(
      CatalogLocalDataSourceImpl(),
      CatalogRemoteDataSourceImpl(apiClient),
    );
    final cartRepo = CartRepositoryImpl(
      CartLocalDataSourceImpl(db),
      CartRemoteDataSourceImpl(apiClient),
      catalogRepo,
    );
    calculateTotals = CalculateCartTotalsUseCase();
    addToCart = AddToCartUseCase(cartRepo, calculateTotals);
    updateQuantity = UpdateCartQuantityUseCase(cartRepo, calculateTotals);
    getCart = GetCartUseCase(cartRepo, calculateTotals);
  });

  tearDown(() async {
    await db.close();
  });

  group('Cart UseCases', () {
    test('calcula subtotal, envío estándar \$12 y total bajo \$200', () async {
      final result = await addToCart(
        const AddToCartParams(
          productId: 'adidas_samba',
          colorwayId: 'adidas_samba_c3',
          size: 42,
        ),
      );

      final summary = result.getOrElse(() => CartSummary.empty);
      expect(summary.totalCount, 1);
      expect(summary.subtotal, 110);
      expect(summary.shippingCost, 12);
      expect(summary.isFreeShipping, isFalse);
      expect(summary.total, 122);
    });

    test('aplica envío gratis cuando el subtotal es \$200 o más', () async {
      final result = await addToCart(
        const AddToCartParams(
          productId: 'nb_990v6',
          colorwayId: 'nb_990v6_c1',
          size: 42,
        ),
      );

      final summary = result.getOrElse(() => CartSummary.empty);
      expect(summary.subtotal, 200);
      expect(summary.shippingCost, 0);
      expect(summary.isFreeShipping, isTrue);
      expect(summary.total, 200);
    });

    test('calcula descuento del 10% con cupón VERANO10', () async {
      final dunk = CatalogLocalDataSourceImpl.demoProducts.first; // $125
      final color =
          CatalogLocalDataSourceImpl.demoColorways[dunk.colorwayIds.first]!;
      final result = await calculateTotals(
        CalculateCartTotalsParams(
          items: [
            CartItem(product: dunk, colorway: color, size: 42, quantity: 1),
          ],
          applyTenPercentCoupon: true,
        ),
      );

      final summary = result.getOrElse(() => CartSummary.empty);
      expect(summary.subtotal, 125);
      expect(summary.shippingCost, 12);
      expect(summary.discountAmount, 12.5);
      expect(summary.total, 124.5);
    });

    test('quitar la última unidad elimina la línea del carrito', () async {
      await addToCart(
        const AddToCartParams(
          productId: 'nike_dunk_low',
          colorwayId: 'nike_dunk_low_c1',
          size: 42,
        ),
      );

      final updated = await updateQuantity(
        const UpdateCartQuantityParams(
          productId: 'nike_dunk_low',
          colorwayId: 'nike_dunk_low_c1',
          size: 42,
          delta: -1,
        ),
      );

      final summary = updated.getOrElse(() => CartSummary.empty);
      expect(summary.items, isEmpty);
      expect(summary.totalCount, 0);
      expect(summary.total, 0);

      final persisted = await getCart(const NoParams());
      expect(persisted.getOrElse(() => CartSummary.empty).isEmpty, isTrue);
    });
  });
}
