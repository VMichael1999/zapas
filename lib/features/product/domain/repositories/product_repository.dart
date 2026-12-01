import 'package:dartz/dartz.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/product/domain/entities/review.dart';

abstract class ProductRepository {
  Future<Either<Failure, Product>> getProductDetail(String productId);

  Future<Either<Failure, ProductReviewsBundle>> getProductReviews(
    String productId,
  );
}
