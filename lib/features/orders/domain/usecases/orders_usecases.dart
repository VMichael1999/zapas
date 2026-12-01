import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/orders/domain/entities/order_entity.dart';
import 'package:zapas/features/orders/domain/repositories/orders_repository.dart';

@lazySingleton
class GetOrdersUseCase extends UseCase<List<OrderEntity>, NoParams> {
  GetOrdersUseCase(this._repository);

  final OrdersRepository _repository;

  @override
  Future<Either<Failure, List<OrderEntity>>> call(NoParams params) {
    return _repository.getOrders();
  }
}

class AdvanceOrderStageParams extends Equatable {
  const AdvanceOrderStageParams({
    required this.orderId,
    required this.stage,
  });

  final String orderId;
  final OrderStage stage;

  @override
  List<Object?> get props => [orderId, stage];
}

@lazySingleton
class AdvanceOrderStageUseCase
    extends UseCase<OrderEntity, AdvanceOrderStageParams> {
  AdvanceOrderStageUseCase(this._repository);

  final OrdersRepository _repository;

  @override
  Future<Either<Failure, OrderEntity>> call(AdvanceOrderStageParams params) {
    return _repository.advanceStage(
      orderId: params.orderId,
      stage: params.stage,
    );
  }
}
