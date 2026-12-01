import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/notifications/domain/entities/app_notification.dart';

abstract class NotificationsRepository {
  Future<Either<Failure, List<AppNotification>>> getNotifications();

  Future<Either<Failure, List<AppNotification>>> markAllAsRead();
}

@lazySingleton
class GetNotificationsUseCase
    extends UseCase<List<AppNotification>, NoParams> {
  GetNotificationsUseCase(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<Either<Failure, List<AppNotification>>> call(NoParams params) {
    return _repository.getNotifications();
  }
}

@lazySingleton
class MarkAllNotificationsReadUseCase
    extends UseCase<List<AppNotification>, NoParams> {
  MarkAllNotificationsReadUseCase(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<Either<Failure, List<AppNotification>>> call(NoParams params) {
    return _repository.markAllAsRead();
  }
}
