import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/repositories/cart_repository.dart';
import 'package:zapas/features/cart/domain/usecases/calculate_cart_totals_usecase.dart';

@lazySingleton
class GetCartUseCase extends UseCase<CartSummary, NoParams> {
  GetCartUseCase(this._repository, this._calculateTotals);

  final CartRepository _repository;
  final CalculateCartTotalsUseCase _calculateTotals;

  @override
  Future<Either<Failure, CartSummary>> call(NoParams params) async {
    final result = await _repository.getCartItems();
    return result.fold(
      Left.new,
      (items) => Right(
        _calculateTotals.compute(CalculateCartTotalsParams(items: items)),
      ),
    );
  }
}
