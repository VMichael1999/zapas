import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/favorites/domain/repositories/favorites_repository.dart';

@lazySingleton
class GetFavoritesUseCase extends UseCase<Set<String>, NoParams> {
  GetFavoritesUseCase(this._repository);

  final FavoritesRepository _repository;

  @override
  Future<Either<Failure, Set<String>>> call(NoParams params) {
    return _repository.getFavoriteIds();
  }
}
