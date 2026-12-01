import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/orders/domain/entities/order_entity.dart';
import 'package:zapas/features/orders/domain/usecases/orders_usecases.dart';

sealed class OrdersEvent extends Equatable {
  const OrdersEvent();

  @override
  List<Object?> get props => const [];
}

class OrdersLoaded extends OrdersEvent {
  const OrdersLoaded();
}

class OrderOpened extends OrdersEvent {
  const OrderOpened(this.orderId);
  final String orderId;

  @override
  List<Object?> get props => [orderId];
}

class OrderRegistered extends OrdersEvent {
  const OrderRegistered(this.order, {this.enableDemoProgression = true});
  final OrderEntity order;
  final bool enableDemoProgression;

  @override
  List<Object?> get props => [order, enableDemoProgression];
}

class OrderStageAdvanced extends OrdersEvent {
  const OrderStageAdvanced({required this.orderId, required this.stage});
  final String orderId;
  final OrderStage stage;

  @override
  List<Object?> get props => [orderId, stage];
}

class OrdersState extends Equatable {
  const OrdersState({
    this.orders = const [],
    this.activeOrder,
    this.errorMessage,
  });

  final List<OrderEntity> orders;
  final OrderEntity? activeOrder;
  final String? errorMessage;

  OrdersState copyWith({
    List<OrderEntity>? orders,
    OrderEntity? activeOrder,
    String? errorMessage,
  }) {
    return OrdersState(
      orders: orders ?? this.orders,
      activeOrder: activeOrder ?? this.activeOrder,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [orders, activeOrder, errorMessage];
}

@lazySingleton
class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc(this._getOrders, this._advanceStage) : super(const OrdersState()) {
    on<OrdersLoaded>(_onLoaded);
    on<OrderOpened>(_onOpened);
    on<OrderRegistered>(_onRegistered);
    on<OrderStageAdvanced>(_onStageAdvanced);
  }

  final GetOrdersUseCase _getOrders;
  final AdvanceOrderStageUseCase _advanceStage;
  final List<Timer> _demoTimers = [];

  Future<void> _onLoaded(
    OrdersLoaded event,
    Emitter<OrdersState> emit,
  ) async {
    final result = await _getOrders(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (orders) => emit(
        state.copyWith(
          orders: orders,
          activeOrder:
              state.activeOrder ?? (orders.isNotEmpty ? orders.first : null),
        ),
      ),
    );
  }

  Future<void> _onOpened(
    OrderOpened event,
    Emitter<OrdersState> emit,
  ) async {
    final result = await _getOrders(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (orders) {
        OrderEntity? match;
        for (final o in orders) {
          if (o.id == event.orderId) {
            match = o;
            break;
          }
        }
        emit(
          state.copyWith(
            orders: orders,
            activeOrder: match ?? (orders.isNotEmpty ? orders.first : null),
          ),
        );
      },
    );
  }

  Future<void> _onRegistered(
    OrderRegistered event,
    Emitter<OrdersState> emit,
  ) async {
    final result = await _getOrders(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (orders) => emit(
        state.copyWith(
          orders: orders,
          activeOrder: event.order,
        ),
      ),
    );

    if (event.enableDemoProgression) {
      _scheduleDemoProgression(event.order.id);
    }
  }

  Future<void> _onStageAdvanced(
    OrderStageAdvanced event,
    Emitter<OrdersState> emit,
  ) async {
    final result = await _advanceStage(
      AdvanceOrderStageParams(orderId: event.orderId, stage: event.stage),
    );
    await result.fold(
      (failure) async => emit(state.copyWith(errorMessage: failure.message)),
      (updated) async {
        final ordersResult = await _getOrders(const NoParams());
        final orders = ordersResult.fold((_) => state.orders, (l) => l);
        final active = state.activeOrder?.id == updated.id
            ? updated
            : state.activeOrder;
        emit(state.copyWith(orders: orders, activeOrder: active));
      },
    );
  }

  void _scheduleDemoProgression(String orderId) {
    _demoTimers.add(
      Timer(const Duration(milliseconds: 3200), () {
        if (!isClosed) {
          add(OrderStageAdvanced(orderId: orderId, stage: OrderStage.packed));
        }
      }),
    );
    _demoTimers.add(
      Timer(const Duration(milliseconds: 7400), () {
        if (!isClosed) {
          add(OrderStageAdvanced(orderId: orderId, stage: OrderStage.onTheWay));
        }
      }),
    );
  }

  @override
  Future<void> close() {
    for (final timer in _demoTimers) {
      timer.cancel();
    }
    _demoTimers.clear();
    return super.close();
  }
}
