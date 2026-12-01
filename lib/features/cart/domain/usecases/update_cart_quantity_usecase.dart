import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/repositories/cart_repository.dart';
import 'package:zapas/features/cart/domain/usecases/calculate_cart_totals_usecase.dart';

class UpdateCartQuantityParams extends Equatable {
  const UpdateCartQuantityParams({
    required this.productId,
    required this.colorwayId,
    required this.size,
    required this.delta,
  });

  final String productId;
  final String colorwayId;
  final int size;
  final int delta;

  @override
  List<Object?> get props => [productId, colorwayId, size, delta];
}

@lazySingleton
class UpdateCartQuantityUseCase
    extends UseCase<CartSummary, UpdateCartQuantityParams> {
  UpdateCartQuantityUseCase(this._repository, this._calculateTotals);

  final CartRepository _repository;
  final CalculateCartTotalsUseCase _calculateTotals;

  @override
  Future<Either<Failure, CartSummary>> call(
    UpdateCartQuantityParams params,
  ) async {
    final result = await _repository.updateQuantity(
      productId: params.productId,
      colorwayId: params.colorwayId,
      size: params.size,
      delta: params.delta,
    );
    return result.fold(
      Left.new,
      (items) => Right(
        _calculateTotals.compute(CalculateCartTotalsParams(items: items)),
      ),
    );
  }
}
