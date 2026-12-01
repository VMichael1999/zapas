import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/repositories/cart_repository.dart';
import 'package:zapas/features/checkout/domain/entities/shipping_option.dart';
import 'package:zapas/features/checkout/domain/repositories/checkout_repository.dart';
import 'package:zapas/features/orders/domain/entities/order_entity.dart';
import 'package:zapas/features/orders/domain/repositories/orders_repository.dart';

@lazySingleton
class GetShippingOptionsUseCase
    extends UseCase<List<ShippingOption>, NoParams> {
  GetShippingOptionsUseCase(this._repository);

  final CheckoutRepository _repository;

  @override
  Future<Either<Failure, List<ShippingOption>>> call(NoParams params) {
    return _repository.getShippingOptions();
  }
}

class PlaceOrderParams extends Equatable {
  const PlaceOrderParams({
    required this.items,
    required this.total,
    required this.addressDetail,
    required this.shippingMethodName,
  });

  final List<CartItem> items;
  final double total;
  final String addressDetail;
  final String shippingMethodName;

  @override
  List<Object?> get props => [items, total, addressDetail, shippingMethodName];
}

@lazySingleton
class PlaceOrderUseCase extends UseCase<OrderEntity, PlaceOrderParams> {
  PlaceOrderUseCase(this._ordersRepository, this._cartRepository);

  final OrdersRepository _ordersRepository;
  final CartRepository _cartRepository;

  @override
  Future<Either<Failure, OrderEntity>> call(PlaceOrderParams params) async {
    if (params.items.isEmpty) {
      return const Left(ValidationFailure('La bolsa está vacía'));
    }

    final lines = params.items
        .map(
          (item) => OrderLine(
            productId: item.product.id,
            productName: item.product.name,
            colorway: item.colorway,
            size: item.size,
            quantity: item.quantity,
            unitPrice: item.product.price,
          ),
        )
        .toList();

    final orderResult = await _ordersRepository.createOrder(
      lines: lines,
      total: params.total,
      addressDetail: params.addressDetail,
      shippingMethodName: params.shippingMethodName,
    );

    return orderResult.fold(
      Left.new,
      (order) async {
        await _cartRepository.clearCart();
        return Right(order);
      },
    );
  }
}
