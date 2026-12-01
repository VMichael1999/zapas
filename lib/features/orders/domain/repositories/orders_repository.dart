import 'package:dartz/dartz.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/orders/domain/entities/order_entity.dart';

abstract class OrdersRepository {
  Future<Either<Failure, List<OrderEntity>>> getOrders();

  Future<Either<Failure, OrderEntity>> createOrder({
    required List<OrderLine> lines,
    required double total,
    required String addressDetail,
    required String shippingMethodName,
  });

  Future<Either<Failure, OrderEntity>> advanceStage({
    required String orderId,
    required OrderStage stage,
  });
}
