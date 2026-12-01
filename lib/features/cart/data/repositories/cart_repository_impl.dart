import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/cart/data/datasources/cart_local_datasource.dart';
import 'package:zapas/features/cart/data/datasources/cart_remote_datasource.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/repositories/cart_repository.dart';
import 'package:zapas/features/catalog/domain/repositories/catalog_repository.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl(
    this._localDataSource,
    this._remoteDataSource,
    this._catalogRepository,
  );

  final CartLocalDataSource _localDataSource;
  final CartRemoteDataSource _remoteDataSource;
  final CatalogRepository _catalogRepository;

  Future<Either<Failure, List<CartItem>>> _hydrate(
    List<CartItemRecord> records,
  ) async {
    final catalogResult = await _catalogRepository.getCatalog();
    return catalogResult.fold(
      Left.new,
      (bundle) {
        final items = <CartItem>[];
        for (final record in records) {
          final product = bundle.productById(record.productId);
          if (product != null) {
            items.add(
              CartItem(
                product: product,
                colorway: bundle.colorwayById(record.colorwayId),
                size: record.size,
                quantity: record.quantity,
              ),
            );
          }
        }
        return Right(items);
      },
    );
  }

  @override
  Future<Either<Failure, List<CartItem>>> getCartItems() async {
    try {
      final records = await _localDataSource.getItems();
      return _hydrate(records);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> addItem({
    required String productId,
    required String colorwayId,
    required int size,
  }) async {
    try {
      final records = await _localDataSource.addItem(
        productId: productId,
        colorwayId: colorwayId,
        size: size,
      );
      return _hydrate(records);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> updateQuantity({
    required String productId,
    required String colorwayId,
    required int size,
    required int delta,
  }) async {
    try {
      final records = await _localDataSource.updateQuantity(
        productId: productId,
        colorwayId: colorwayId,
        size: size,
        delta: delta,
      );
      return _hydrate(records);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> removeItem({
    required String productId,
    required String colorwayId,
    required int size,
  }) async {
    try {
      final records = await _localDataSource.removeItem(
        productId: productId,
        colorwayId: colorwayId,
        size: size,
      );
      return _hydrate(records);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> clearCart() async {
    try {
      await _localDataSource.clear();
      return const Right([]);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> syncCart() async {
    try {
      final records = await _localDataSource.getItems();
      await _remoteDataSource.syncCart(records);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
