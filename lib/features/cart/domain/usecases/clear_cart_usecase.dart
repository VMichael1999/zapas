import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/repositories/cart_repository.dart';

@lazySingleton
class ClearCartUseCase extends UseCase<CartSummary, NoParams> {
  ClearCartUseCase(this._repository);

  final CartRepository _repository;

  @override
  Future<Either<Failure, CartSummary>> call(NoParams params) async {
    final result = await _repository.clearCart();
    return result.fold(Left.new, (_) => const Right(CartSummary.empty));
  }
}

@lazySingleton
class SyncCartUseCase extends UseCase<Unit, NoParams> {
  SyncCartUseCase(this._repository);

  final CartRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return _repository.syncCart();
  }
}
