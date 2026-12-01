import 'package:dartz/dartz.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/catalog/domain/entities/catalog_bundle.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';

abstract class CatalogRepository {
  Future<Either<Failure, CatalogBundle>> getCatalog();

  Future<Either<Failure, Product>> getProductById(String id);

  Future<Either<Failure, List<Product>>> queryProducts({
    String brandId = 'todas',
    String query = '',
    ProductUsage usage = ProductUsage.all,
    ProductSort sort = ProductSort.relevance,
  });
}
