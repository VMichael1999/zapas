import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/catalog/domain/repositories/catalog_repository.dart';

class QueryProductsParams extends Equatable {
  const QueryProductsParams({
    this.brandId = 'todas',
    this.query = '',
    this.usage = ProductUsage.all,
    this.sort = ProductSort.relevance,
  });

  final String brandId;
  final String query;
  final ProductUsage usage;
  final ProductSort sort;

  @override
  List<Object?> get props => [brandId, query, usage, sort];
}

@lazySingleton
class QueryProductsUseCase extends UseCase<List<Product>, QueryProductsParams> {
  QueryProductsUseCase(this._repository);

  final CatalogRepository _repository;

  @override
  Future<Either<Failure, List<Product>>> call(QueryProductsParams params) {
    return _repository.queryProducts(
      brandId: params.brandId,
      query: params.query,
      usage: params.usage,
      sort: params.sort,
    );
  }
}
