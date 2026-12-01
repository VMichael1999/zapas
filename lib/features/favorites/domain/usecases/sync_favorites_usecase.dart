import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/favorites/domain/repositories/favorites_repository.dart';

@lazySingleton
class SyncFavoritesUseCase extends UseCase<Unit, NoParams> {
  SyncFavoritesUseCase(this._repository);

  final FavoritesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return _repository.syncFavorites();
  }
}
