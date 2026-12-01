import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/features/orders/domain/entities/order_entity.dart';
import 'package:zapas/features/orders/domain/repositories/orders_repository.dart';

abstract class OrdersLocalDataSource {
  Future<List<OrderEntity>> getOrders();

  Future<OrderEntity> createOrder({
    required List<OrderLine> lines,
    required double total,
    required String addressDetail,
    required String shippingMethodName,
  });

  Future<OrderEntity> advanceStage({
    required String orderId,
    required OrderStage stage,
  });
}

@LazySingleton(as: OrdersLocalDataSource)
class OrdersLocalDataSourceImpl implements OrdersLocalDataSource {
  final List<OrderEntity> _orders = [
    OrderEntity(
      id: 'ZP-4799',
      lines: [
        OrderLine(
          productId: 'adidas_samba',
          productName: 'Samba OG',
          colorway:
              CatalogLocalDataSourceImpl.demoColorways['adidas_samba_c3']!,
          size: 42,
          quantity: 1,
          unitPrice: 110,
        ),
      ],
      total: 122,
      stage: OrderStage.delivered,
      addressDetail: 'Av. Pardo 1240, dpto 502 · Miraflores',
      shippingMethodName: 'Estándar',
      dateLabel: '12 nov 2026',
    ),
  ];

  int _createdCount = 0;

  @override
  Future<List<OrderEntity>> getOrders() async => List.unmodifiable(_orders);

  @override
  Future<OrderEntity> createOrder({
    required List<OrderLine> lines,
    required double total,
    required String addressDetail,
    required String shippingMethodName,
  }) async {
    final id = 'ZP-${4820 + _createdCount * 7}';
    _createdCount++;
    final order = OrderEntity(
      id: id,
      lines: lines,
      total: total,
      stage: OrderStage.confirmed,
      addressDetail: addressDetail,
      shippingMethodName: shippingMethodName,
      dateLabel: '22 nov 2026',
    );
    _orders.insert(0, order);
    return order;
  }

  @override
  Future<OrderEntity> advanceStage({
    required String orderId,
    required OrderStage stage,
  }) async {
    final idx = _orders.indexWhere((o) => o.id == orderId);
    if (idx < 0) {
      throw StateError('Pedido no encontrado');
    }
    final current = _orders[idx];
    if (current.stage.stepIndex < stage.stepIndex) {
      _orders[idx] = current.copyWith(stage: stage);
    }
    return _orders[idx];
  }
}

@LazySingleton(as: OrdersRepository)
class OrdersRepositoryImpl implements OrdersRepository {
  OrdersRepositoryImpl(this._localDataSource);

  final OrdersLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, List<OrderEntity>>> getOrders() async {
    try {
      return Right(await _localDataSource.getOrders());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, OrderEntity>> createOrder({
    required List<OrderLine> lines,
    required double total,
    required String addressDetail,
    required String shippingMethodName,
  }) async {
    try {
      final order = await _localDataSource.createOrder(
        lines: lines,
        total: total,
        addressDetail: addressDetail,
        shippingMethodName: shippingMethodName,
      );
      return Right(order);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, OrderEntity>> advanceStage({
    required String orderId,
    required OrderStage stage,
  }) async {
    try {
      final order = await _localDataSource.advanceStage(
        orderId: orderId,
        stage: stage,
      );
      return Right(order);
    } catch (e) {
      return Left(NotFoundFailure(e.toString()));
    }
  }
}
