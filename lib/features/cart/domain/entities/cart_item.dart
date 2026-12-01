import 'package:equatable/equatable.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';

class CartItem extends Equatable {
  const CartItem({
    required this.product,
    required this.colorway,
    required this.size,
    required this.quantity,
  });

  final Product product;
  final Colorway colorway;
  final int size;
  final int quantity;

  double get lineTotal => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      colorway: colorway,
      size: size,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [product, colorway, size, quantity];
}

class CartSummary extends Equatable {
  const CartSummary({
    required this.items,
    required this.subtotal,
    required this.shippingCost,
    required this.discountAmount,
    required this.total,
    required this.totalCount,
  });

  static const double standardShippingCost = 12;
  static const double freeShippingThreshold = 200;

  static const empty = CartSummary(
    items: [],
    subtotal: 0,
    shippingCost: 0,
    discountAmount: 0,
    total: 0,
    totalCount: 0,
  );

  final List<CartItem> items;
  final double subtotal;
  final double shippingCost;
  final double discountAmount;
  final double total;
  final int totalCount;

  bool get isEmpty => items.isEmpty;
  bool get isFreeShipping => subtotal >= freeShippingThreshold;

  @override
  List<Object?> get props => [
        items,
        subtotal,
        shippingCost,
        discountAmount,
        total,
        totalCount,
      ];
}
