import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/checkout/domain/entities/shipping_option.dart';
import 'package:zapas/features/checkout/domain/repositories/checkout_repository.dart';

abstract class CheckoutLocalDataSource {
  Future<List<ShippingOption>> getShippingOptions();
}

@LazySingleton(as: CheckoutLocalDataSource)
class CheckoutLocalDataSourceImpl implements CheckoutLocalDataSource {
  static const List<ShippingOption> options = [
    ShippingOption(
      id: 'std',
      name: 'Estándar',
      subtitle: '3 a 5 días hábiles',
      cost: CartSummary.standardShippingCost,
      qualifiesForFreeOverThreshold: true,
    ),
    ShippingOption(
      id: 'exp',
      name: 'Exprés',
      subtitle: 'Mañana antes de las 7 p.m.',
      cost: 24,
      qualifiesForFreeOverThreshold: false,
    ),
  ];

  @override
  Future<List<ShippingOption>> getShippingOptions() async => options;
}

@LazySingleton(as: CheckoutRepository)
class CheckoutRepositoryImpl implements CheckoutRepository {
  CheckoutRepositoryImpl(this._localDataSource);

  final CheckoutLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, List<ShippingOption>>> getShippingOptions() async {
    try {
      return Right(await _localDataSource.getShippingOptions());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
