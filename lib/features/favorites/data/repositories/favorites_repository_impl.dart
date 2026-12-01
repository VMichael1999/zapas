import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/favorites/data/datasources/favorites_local_datasource.dart';
import 'package:zapas/features/favorites/data/datasources/favorites_remote_datasource.dart';
import 'package:zapas/features/favorites/domain/repositories/favorites_repository.dart';

@LazySingleton(as: FavoritesRepository)
class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._localDataSource, this._remoteDataSource);

  final FavoritesLocalDataSource _localDataSource;
  final FavoritesRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, Set<String>>> getFavoriteIds() async {
    try {
      final ids = await _localDataSource.getFavoriteIds();
      return Right(ids);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Set<String>>> toggleFavorite(String productId) async {
    try {
      final ids = await _localDataSource.toggleFavorite(productId);
      return Right(ids);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> syncFavorites() async {
    try {
      final ids = await _localDataSource.getFavoriteIds();
      await _remoteDataSource.syncFavorites(ids);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
