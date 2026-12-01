import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/product/domain/repositories/product_repository.dart';

@lazySingleton
class GetProductDetailUseCase extends UseCase<Product, String> {
  GetProductDetailUseCase(this._repository);

  final ProductRepository _repository;

  @override
  Future<Either<Failure, Product>> call(String productId) {
    return _repository.getProductDetail(productId);
  }
}
