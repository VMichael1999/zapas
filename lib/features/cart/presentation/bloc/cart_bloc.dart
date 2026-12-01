import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/clear_cart_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/get_cart_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/remove_cart_item_usecase.dart';
import 'package:zapas/features/cart/domain/usecases/update_cart_quantity_usecase.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => const [];
}

class CartStarted extends CartEvent {
  const CartStarted();
}

class CartItemAdded extends CartEvent {
  const CartItemAdded({
    required this.productId,
    required this.colorwayId,
    required this.size,
  });

  final String productId;
  final String colorwayId;
  final int size;

  @override
  List<Object?> get props => [productId, colorwayId, size];
}

class CartQuantityChanged extends CartEvent {
  const CartQuantityChanged({
    required this.productId,
    required this.colorwayId,
    required this.size,
    required this.delta,
  });

  final String productId;
  final String colorwayId;
  final int size;
  final int delta;

  @override
  List<Object?> get props => [productId, colorwayId, size, delta];
}

class CartItemRemoved extends CartEvent {
  const CartItemRemoved({
    required this.productId,
    required this.colorwayId,
    required this.size,
  });

  final String productId;
  final String colorwayId;
  final int size;

  @override
  List<Object?> get props => [productId, colorwayId, size];
}

class CartCleared extends CartEvent {
  const CartCleared();
}

class CartState extends Equatable {
  const CartState({
    this.summary = CartSummary.empty,
    this.errorMessage,
  });

  final CartSummary summary;
  final String? errorMessage;

  List<CartItem> get items => summary.items;
  double get subtotal => summary.subtotal;
  double get shippingCost => summary.shippingCost;
  double get total => summary.total;
  int get totalCount => summary.totalCount;
  bool get isEmpty => summary.isEmpty;

  CartState copyWith({
    CartSummary? summary,
    String? errorMessage,
  }) {
    return CartState(
      summary: summary ?? this.summary,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [summary, errorMessage];
}

@lazySingleton
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc(
    this._getCart,
    this._addToCart,
    this._updateQuantity,
    this._removeItem,
    this._clearCart,
  ) : super(const CartState()) {
    on<CartStarted>(_onStarted);
    on<CartItemAdded>(_onAdded);
    on<CartQuantityChanged>(_onQuantityChanged);
    on<CartItemRemoved>(_onRemoved);
    on<CartCleared>(_onCleared);
  }

  final GetCartUseCase _getCart;
  final AddToCartUseCase _addToCart;
  final UpdateCartQuantityUseCase _updateQuantity;
  final RemoveCartItemUseCase _removeItem;
  final ClearCartUseCase _clearCart;

  Future<void> _onStarted(CartStarted event, Emitter<CartState> emit) async {
    final result = await _getCart(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (summary) => emit(state.copyWith(summary: summary)),
    );
  }

  Future<void> _onAdded(CartItemAdded event, Emitter<CartState> emit) async {
    final result = await _addToCart(
      AddToCartParams(
        productId: event.productId,
        colorwayId: event.colorwayId,
        size: event.size,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (summary) => emit(state.copyWith(summary: summary)),
    );
  }

  Future<void> _onQuantityChanged(
    CartQuantityChanged event,
    Emitter<CartState> emit,
  ) async {
    final result = await _updateQuantity(
      UpdateCartQuantityParams(
        productId: event.productId,
        colorwayId: event.colorwayId,
        size: event.size,
        delta: event.delta,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (summary) => emit(state.copyWith(summary: summary)),
    );
  }

  Future<void> _onRemoved(
    CartItemRemoved event,
    Emitter<CartState> emit,
  ) async {
    final result = await _removeItem(
      RemoveCartItemParams(
        productId: event.productId,
        colorwayId: event.colorwayId,
        size: event.size,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (summary) => emit(state.copyWith(summary: summary)),
    );
  }

  Future<void> _onCleared(CartCleared event, Emitter<CartState> emit) async {
    final result = await _clearCart(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (summary) => emit(state.copyWith(summary: summary)),
    );
  }
}
