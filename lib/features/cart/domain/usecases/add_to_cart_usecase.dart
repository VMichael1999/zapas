import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/repositories/cart_repository.dart';
import 'package:zapas/features/cart/domain/usecases/calculate_cart_totals_usecase.dart';

class AddToCartParams extends Equatable {
  const AddToCartParams({
    required this.productId,
    required this.colorwayId,
    required this.size,
  });

  final String productId;
  final String colorwayId;
  final int size;

  @override
  List<Object?> get props => [productId, colorwayId, size];
}

@lazySingleton
class AddToCartUseCase extends UseCase<CartSummary, AddToCartParams> {
  AddToCartUseCase(this._repository, this._calculateTotals);

  final CartRepository _repository;
  final CalculateCartTotalsUseCase _calculateTotals;

  @override
  Future<Either<Failure, CartSummary>> call(AddToCartParams params) async {
    final result = await _repository.addItem(
      productId: params.productId,
      colorwayId: params.colorwayId,
      size: params.size,
    );
    return result.fold(
      Left.new,
      (items) => Right(
        _calculateTotals.compute(CalculateCartTotalsParams(items: items)),
      ),
    );
  }
}
