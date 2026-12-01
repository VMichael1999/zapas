import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/notifications/domain/entities/app_notification.dart';
import 'package:zapas/features/notifications/domain/usecases/notifications_usecases.dart';

abstract class NotificationsLocalDataSource {
  Future<List<AppNotification>> getNotifications();
  Future<List<AppNotification>> markAllAsRead();
}

@LazySingleton(as: NotificationsLocalDataSource)
class NotificationsLocalDataSourceImpl implements NotificationsLocalDataSource {
  List<AppNotification> _items = const [
    AppNotification(
      id: 'n1',
      iconKey: 'truck',
      isUnread: true,
      title: 'Tu pedido salió del almacén',
      body: 'ZP-4820 va en camino a Miraflores. Llega hoy entre 5 y 7 p.m.',
      timeAgo: 'ahora',
    ),
    AppNotification(
      id: 'n2',
      iconKey: 'ticket',
      isUnread: true,
      title: 'VERANO10 vence el domingo',
      body: '10% en toda la tienda, sin monto mínimo.',
      timeAgo: '2 h',
    ),
    AppNotification(
      id: 'n3',
      iconKey: 'bell',
      isUnread: true,
      title: 'Volvió tu talla',
      body: 'Las Air Jordan 4 Retro en talla 42 están de nuevo disponibles.',
      timeAgo: 'ayer',
    ),
    AppNotification(
      id: 'n4',
      iconKey: 'box',
      isUnread: false,
      title: 'Entregamos tu pedido ZP-4799',
      body: 'Samba OG, talla 42. Cuéntanos qué tal te fue.',
      timeAgo: '12 nov',
    ),
    AppNotification(
      id: 'n5',
      iconKey: 'heart',
      isUnread: false,
      title: 'Bajó de precio una guardada',
      body: 'Dunk Low Retro pasó de \$145 a \$125.',
      timeAgo: '9 nov',
    ),
  ];

  @override
  Future<List<AppNotification>> getNotifications() async =>
      List.unmodifiable(_items);

  @override
  Future<List<AppNotification>> markAllAsRead() async {
    _items = _items.map((n) => n.copyWith(isUnread: false)).toList();
    return List.unmodifiable(_items);
  }
}

@LazySingleton(as: NotificationsRepository)
class NotificationsRepositoryImpl implements NotificationsRepository {
  NotificationsRepositoryImpl(this._localDataSource);

  final NotificationsLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, List<AppNotification>>> getNotifications() async {
    try {
      return Right(await _localDataSource.getNotifications());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AppNotification>>> markAllAsRead() async {
    try {
      return Right(await _localDataSource.markAllAsRead());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
