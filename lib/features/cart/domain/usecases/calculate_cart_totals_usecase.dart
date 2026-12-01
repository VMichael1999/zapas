import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';

class CalculateCartTotalsParams extends Equatable {
  const CalculateCartTotalsParams({
    required this.items,
    this.applyTenPercentCoupon = false,
    this.customShippingCost,
    this.freeShippingEligible = true,
  });

  final List<CartItem> items;
  final bool applyTenPercentCoupon;
  final double? customShippingCost;
  final bool freeShippingEligible;

  @override
  List<Object?> get props => [
        items,
        applyTenPercentCoupon,
        customShippingCost,
        freeShippingEligible,
      ];
}

@lazySingleton
class CalculateCartTotalsUseCase
    extends UseCase<CartSummary, CalculateCartTotalsParams> {
  @override
  Future<Either<Failure, CartSummary>> call(
    CalculateCartTotalsParams params,
  ) async {
    return Right(compute(params));
  }

  CartSummary compute(CalculateCartTotalsParams params) {
    if (params.items.isEmpty) {
      return CartSummary.empty;
    }

    final subtotal = params.items.fold<double>(
      0,
      (sum, item) => sum + item.lineTotal,
    );
    final totalCount = params.items.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    final baseShipping =
        params.customShippingCost ?? CartSummary.standardShippingCost;
    final shippingCost =
        (params.freeShippingEligible &&
                subtotal >= CartSummary.freeShippingThreshold)
            ? 0.0
            : baseShipping;

    final discountAmount = params.applyTenPercentCoupon
        ? (subtotal * 0.1 * 100).round() / 100
        : 0.0;

    final total =
        ((subtotal + shippingCost - discountAmount) * 100).round() / 100;

    return CartSummary(
      items: params.items,
      subtotal: subtotal,
      shippingCost: shippingCost,
      discountAmount: discountAmount,
      total: total,
      totalCount: totalCount,
    );
  }
}
