import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/favorites/domain/repositories/favorites_repository.dart';

@lazySingleton
class ToggleFavoriteUseCase extends UseCase<Set<String>, String> {
  ToggleFavoriteUseCase(this._repository);

  final FavoritesRepository _repository;

  @override
  Future<Either<Failure, Set<String>>> call(String productId) {
    return _repository.toggleFavorite(productId);
  }
}
