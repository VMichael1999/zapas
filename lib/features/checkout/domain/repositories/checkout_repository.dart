import 'package:dartz/dartz.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/checkout/domain/entities/shipping_option.dart';

abstract class CheckoutRepository {
  Future<Either<Failure, List<ShippingOption>>> getShippingOptions();
}
