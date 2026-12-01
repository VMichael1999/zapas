import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/cart/domain/entities/cart_item.dart';
import 'package:zapas/features/cart/domain/usecases/calculate_cart_totals_usecase.dart';
import 'package:zapas/features/checkout/domain/entities/shipping_option.dart';
import 'package:zapas/features/checkout/domain/usecases/checkout_usecases.dart';
import 'package:zapas/features/orders/domain/entities/order_entity.dart';

sealed class CheckoutEvent extends Equatable {
  const CheckoutEvent();

  @override
  List<Object?> get props => const [];
}

class CheckoutStarted extends CheckoutEvent {
  const CheckoutStarted({
    required this.items,
    required this.addressId,
    required this.paymentMethodId,
  });

  final List<CartItem> items;
  final String addressId;
  final String paymentMethodId;

  @override
  List<Object?> get props => [items, addressId, paymentMethodId];
}

class CheckoutItemsUpdated extends CheckoutEvent {
  const CheckoutItemsUpdated(this.items);
  final List<CartItem> items;

  @override
  List<Object?> get props => [items];
}

class CheckoutAddressSelected extends CheckoutEvent {
  const CheckoutAddressSelected(this.addressId);
  final String addressId;

  @override
  List<Object?> get props => [addressId];
}

class CheckoutShippingSelected extends CheckoutEvent {
  const CheckoutShippingSelected(this.shippingId);
  final String shippingId;

  @override
  List<Object?> get props => [shippingId];
}

class CheckoutPaymentSelected extends CheckoutEvent {
  const CheckoutPaymentSelected(this.paymentMethodId);
  final String paymentMethodId;

  @override
  List<Object?> get props => [paymentMethodId];
}

class CheckoutCouponToggled extends CheckoutEvent {
  const CheckoutCouponToggled({this.forceValue});
  final bool? forceValue;

  @override
  List<Object?> get props => [forceValue];
}

class CheckoutSubmitted extends CheckoutEvent {
  const CheckoutSubmitted({required this.addressDetail});
  final String addressDetail;

  @override
  List<Object?> get props => [addressDetail];
}

class CheckoutReset extends CheckoutEvent {
  const CheckoutReset();
}

enum CheckoutStatus { idle, submitting, confirmed, failure }

class CheckoutState extends Equatable {
  const CheckoutState({
    this.status = CheckoutStatus.idle,
    this.items = const [],
    this.shippingOptions = const [],
    this.selectedAddressId = 'casa',
    this.selectedShippingId = 'std',
    this.selectedPaymentMethodId = 'visa',
    this.couponApplied = false,
    this.summary = CartSummary.empty,
    this.confirmedOrder,
    this.errorMessage,
  });

  final CheckoutStatus status;
  final List<CartItem> items;
  final List<ShippingOption> shippingOptions;
  final String selectedAddressId;
  final String selectedShippingId;
  final String selectedPaymentMethodId;
  final bool couponApplied;
  final CartSummary summary;
  final OrderEntity? confirmedOrder;
  final String? errorMessage;

  ShippingOption? get selectedShipping {
    for (final opt in shippingOptions) {
      if (opt.id == selectedShippingId) return opt;
    }
    return shippingOptions.isNotEmpty ? shippingOptions.first : null;
  }

  CheckoutState copyWith({
    CheckoutStatus? status,
    List<CartItem>? items,
    List<ShippingOption>? shippingOptions,
    String? selectedAddressId,
    String? selectedShippingId,
    String? selectedPaymentMethodId,
    bool? couponApplied,
    CartSummary? summary,
    OrderEntity? confirmedOrder,
    String? errorMessage,
  }) {
    return CheckoutState(
      status: status ?? this.status,
      items: items ?? this.items,
      shippingOptions: shippingOptions ?? this.shippingOptions,
      selectedAddressId: selectedAddressId ?? this.selectedAddressId,
      selectedShippingId: selectedShippingId ?? this.selectedShippingId,
      selectedPaymentMethodId:
          selectedPaymentMethodId ?? this.selectedPaymentMethodId,
      couponApplied: couponApplied ?? this.couponApplied,
      summary: summary ?? this.summary,
      confirmedOrder: confirmedOrder ?? this.confirmedOrder,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        items,
        shippingOptions,
        selectedAddressId,
        selectedShippingId,
        selectedPaymentMethodId,
        couponApplied,
        summary,
        confirmedOrder,
        errorMessage,
      ];
}

@lazySingleton
class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc(
    this._getShippingOptions,
    this._calculateTotals,
    this._placeOrder,
  ) : super(const CheckoutState()) {
    on<CheckoutStarted>(_onStarted);
    on<CheckoutItemsUpdated>(_onItemsUpdated);
    on<CheckoutAddressSelected>(_onAddressSelected);
    on<CheckoutShippingSelected>(_onShippingSelected);
    on<CheckoutPaymentSelected>(_onPaymentSelected);
    on<CheckoutCouponToggled>(_onCouponToggled);
    on<CheckoutSubmitted>(_onSubmitted);
    on<CheckoutReset>(_onReset);
  }

  final GetShippingOptionsUseCase _getShippingOptions;
  final CalculateCartTotalsUseCase _calculateTotals;
  final PlaceOrderUseCase _placeOrder;

  CartSummary _recalculate({
    required List<CartItem> items,
    required List<ShippingOption> options,
    required String shippingId,
    required bool couponApplied,
  }) {
    ShippingOption? opt;
    for (final o in options) {
      if (o.id == shippingId) {
        opt = o;
        break;
      }
    }
    return _calculateTotals.compute(
      CalculateCartTotalsParams(
        items: items,
        applyTenPercentCoupon: couponApplied,
        customShippingCost: opt?.cost,
        freeShippingEligible: opt?.qualifiesForFreeOverThreshold ?? true,
      ),
    );
  }

  Future<void> _onStarted(
    CheckoutStarted event,
    Emitter<CheckoutState> emit,
  ) async {
    final result = await _getShippingOptions(const NoParams());
    final options = result.fold(
      (_) => state.shippingOptions,
      (list) => list,
    );
    final summary = _recalculate(
      items: event.items,
      options: options,
      shippingId: state.selectedShippingId,
      couponApplied: state.couponApplied,
    );
    emit(
      state.copyWith(
        status: CheckoutStatus.idle,
        items: event.items,
        shippingOptions: options,
        selectedAddressId: event.addressId,
        selectedPaymentMethodId: event.paymentMethodId,
        summary: summary,
      ),
    );
  }

  void _onItemsUpdated(
    CheckoutItemsUpdated event,
    Emitter<CheckoutState> emit,
  ) {
    final summary = _recalculate(
      items: event.items,
      options: state.shippingOptions,
      shippingId: state.selectedShippingId,
      couponApplied: state.couponApplied,
    );
    emit(state.copyWith(items: event.items, summary: summary));
  }

  void _onAddressSelected(
    CheckoutAddressSelected event,
    Emitter<CheckoutState> emit,
  ) {
    emit(state.copyWith(selectedAddressId: event.addressId));
  }

  void _onShippingSelected(
    CheckoutShippingSelected event,
    Emitter<CheckoutState> emit,
  ) {
    final summary = _recalculate(
      items: state.items,
      options: state.shippingOptions,
      shippingId: event.shippingId,
      couponApplied: state.couponApplied,
    );
    emit(
      state.copyWith(
        selectedShippingId: event.shippingId,
        summary: summary,
      ),
    );
  }

  void _onPaymentSelected(
    CheckoutPaymentSelected event,
    Emitter<CheckoutState> emit,
  ) {
    emit(state.copyWith(selectedPaymentMethodId: event.paymentMethodId));
  }

  void _onCouponToggled(
    CheckoutCouponToggled event,
    Emitter<CheckoutState> emit,
  ) {
    final nextCoupon = event.forceValue ?? !state.couponApplied;
    final summary = _recalculate(
      items: state.items,
      options: state.shippingOptions,
      shippingId: state.selectedShippingId,
      couponApplied: nextCoupon,
    );
    emit(state.copyWith(couponApplied: nextCoupon, summary: summary));
  }

  Future<void> _onSubmitted(
    CheckoutSubmitted event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(state.copyWith(status: CheckoutStatus.submitting));
    final shippingName = state.selectedShipping?.name ?? 'Estándar';
    final result = await _placeOrder(
      PlaceOrderParams(
        items: state.items,
        total: state.summary.total,
        addressDetail: event.addressDetail,
        shippingMethodName: shippingName,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CheckoutStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (order) => emit(
        state.copyWith(
          status: CheckoutStatus.confirmed,
          confirmedOrder: order,
          items: const [],
          summary: CartSummary.empty,
        ),
      ),
    );
  }

  void _onReset(CheckoutReset event, Emitter<CheckoutState> emit) {
    emit(state.copyWith(status: CheckoutStatus.idle));
  }
}
