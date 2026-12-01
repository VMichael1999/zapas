import 'package:dartz/dartz.dart';
import 'package:zapas/core/error/failures.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, Set<String>>> getFavoriteIds();

  Future<Either<Failure, Set<String>>> toggleFavorite(String productId);

  Future<Either<Failure, Unit>> syncFavorites();
}
