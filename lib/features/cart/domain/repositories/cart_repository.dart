import 'package:dartz/dartz.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartItem>>> getCartItems();

  Future<Either<Failure, List<CartItem>>> addItem({
    required String productId,
    required String colorwayId,
    required int size,
  });

  Future<Either<Failure, List<CartItem>>> updateQuantity({
    required String productId,
    required String colorwayId,
    required int size,
    required int delta,
  });

  Future<Either<Failure, List<CartItem>>> removeItem({
    required String productId,
    required String colorwayId,
    required int size,
  });

  Future<Either<Failure, List<CartItem>>> clearCart();

  Future<Either<Failure, Unit>> syncCart();
}
