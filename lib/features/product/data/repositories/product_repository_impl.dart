import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:zapas/features/product/data/datasources/product_local_datasource.dart';
import 'package:zapas/features/product/domain/entities/review.dart';
import 'package:zapas/features/product/domain/repositories/product_repository.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this._catalogRepository, this._localDataSource);

  final CatalogRepository _catalogRepository;
  final ProductLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, Product>> getProductDetail(String productId) {
    return _catalogRepository.getProductById(productId);
  }

  @override
  Future<Either<Failure, ProductReviewsBundle>> getProductReviews(
    String productId,
  ) async {
    try {
      final reviews = await _localDataSource.getReviews(productId);
      return Right(reviews);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
