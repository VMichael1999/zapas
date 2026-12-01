import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_remote_datasource.dart';
import 'package:zapas/features/catalog/domain/entities/catalog_bundle.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/catalog/domain/repositories/catalog_repository.dart';

@LazySingleton(as: CatalogRepository)
class CatalogRepositoryImpl implements CatalogRepository {
  CatalogRepositoryImpl(this._localDataSource, this._remoteDataSource);

  final CatalogLocalDataSource _localDataSource;
  final CatalogRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, CatalogBundle>> getCatalog() async {
    try {
      final remote = await _remoteDataSource.fetchCatalogIfAvailable();
      if (remote != null) {
        return Right(remote);
      }
      final local = await _localDataSource.getCatalog();
      return Right(local);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> getProductById(String id) async {
    final result = await getCatalog();
    return result.fold(
      Left.new,
      (bundle) {
        final product = bundle.productById(id);
        if (product == null) {
          return const Left(NotFoundFailure('Producto no encontrado'));
        }
        return Right(product);
      },
    );
  }

  @override
  Future<Either<Failure, List<Product>>> queryProducts({
    String brandId = 'todas',
    String query = '',
    ProductUsage usage = ProductUsage.all,
    ProductSort sort = ProductSort.relevance,
  }) async {
    final result = await getCatalog();
    return result.fold(
      Left.new,
      (bundle) {
        final normalized = query.trim().toLowerCase();
        var list = bundle.products.where((p) {
          final matchesBrand = brandId == 'todas' || p.brandId == brandId;
          final brandName = bundle.brandById(p.brandId).name;
          final haystack = '${p.name} $brandName ${p.category}'.toLowerCase();
          final matchesQuery =
              normalized.isEmpty || haystack.contains(normalized);
          final matchesUsage =
              usage == ProductUsage.all || p.category == usage.key;
          return matchesBrand && matchesQuery && matchesUsage;
        }).toList();

        switch (sort) {
          case ProductSort.relevance:
            break;
          case ProductSort.priceAsc:
            list = [...list]..sort((a, b) => a.price.compareTo(b.price));
          case ProductSort.priceDesc:
            list = [...list]..sort((a, b) => b.price.compareTo(a.price));
          case ProductSort.rating:
            list = [...list]..sort((a, b) => b.rating.compareTo(a.rating));
        }

        return Right(list);
      },
    );
  }
}
