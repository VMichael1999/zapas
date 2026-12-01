import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/favorites/domain/usecases/get_favorites_usecase.dart';
import 'package:zapas/features/favorites/domain/usecases/toggle_favorite_usecase.dart';

sealed class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => const [];
}

class FavoritesLoaded extends FavoritesEvent {
  const FavoritesLoaded();
}

class FavoriteToggled extends FavoritesEvent {
  const FavoriteToggled(this.productId);
  final String productId;

  @override
  List<Object?> get props => [productId];
}

class FavoritesState extends Equatable {
  const FavoritesState({
    this.favoriteIds = const {},
    this.errorMessage,
  });

  final Set<String> favoriteIds;
  final String? errorMessage;

  bool isFavorite(String productId) => favoriteIds.contains(productId);

  FavoritesState copyWith({
    Set<String>? favoriteIds,
    String? errorMessage,
  }) {
    return FavoritesState(
      favoriteIds: favoriteIds ?? this.favoriteIds,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [favoriteIds, errorMessage];
}

@lazySingleton
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc(this._getFavorites, this._toggleFavorite)
      : super(const FavoritesState()) {
    on<FavoritesLoaded>(_onLoaded);
    on<FavoriteToggled>(_onToggled);
  }

  final GetFavoritesUseCase _getFavorites;
  final ToggleFavoriteUseCase _toggleFavorite;

  Future<void> _onLoaded(
    FavoritesLoaded event,
    Emitter<FavoritesState> emit,
  ) async {
    final result = await _getFavorites(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (ids) => emit(state.copyWith(favoriteIds: ids)),
    );
  }

  Future<void> _onToggled(
    FavoriteToggled event,
    Emitter<FavoritesState> emit,
  ) async {
    final result = await _toggleFavorite(event.productId);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (ids) => emit(state.copyWith(favoriteIds: ids)),
    );
  }
}
