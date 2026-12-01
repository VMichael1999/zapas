import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/notifications/domain/entities/app_notification.dart';
import 'package:zapas/features/notifications/domain/usecases/notifications_usecases.dart';

sealed class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object?> get props => const [];
}

class NotificationsLoaded extends NotificationsEvent {
  const NotificationsLoaded();
}

class NotificationsAllMarkedRead extends NotificationsEvent {
  const NotificationsAllMarkedRead();
}

class NotificationsState extends Equatable {
  const NotificationsState({
    this.items = const [],
    this.errorMessage,
  });

  final List<AppNotification> items;
  final String? errorMessage;

  int get unreadCount => items.where((n) => n.isUnread).length;

  NotificationsState copyWith({
    List<AppNotification>? items,
    String? errorMessage,
  }) {
    return NotificationsState(
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [items, errorMessage];
}

@lazySingleton
class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc(this._getNotifications, this._markAllRead)
      : super(const NotificationsState()) {
    on<NotificationsLoaded>(_onLoaded);
    on<NotificationsAllMarkedRead>(_onMarkAllRead);
  }

  final GetNotificationsUseCase _getNotifications;
  final MarkAllNotificationsReadUseCase _markAllRead;

  Future<void> _onLoaded(
    NotificationsLoaded event,
    Emitter<NotificationsState> emit,
  ) async {
    final result = await _getNotifications(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (items) => emit(state.copyWith(items: items)),
    );
  }

  Future<void> _onMarkAllRead(
    NotificationsAllMarkedRead event,
    Emitter<NotificationsState> emit,
  ) async {
    final result = await _markAllRead(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (items) => emit(state.copyWith(items: items)),
    );
  }
}
