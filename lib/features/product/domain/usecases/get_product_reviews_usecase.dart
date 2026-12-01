import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/product/domain/entities/review.dart';
import 'package:zapas/features/product/domain/repositories/product_repository.dart';

@lazySingleton
class GetProductReviewsUseCase extends UseCase<ProductReviewsBundle, String> {
  GetProductReviewsUseCase(this._repository);

  final ProductRepository _repository;

  @override
  Future<Either<Failure, ProductReviewsBundle>> call(String productId) {
    return _repository.getProductReviews(productId);
  }
}
