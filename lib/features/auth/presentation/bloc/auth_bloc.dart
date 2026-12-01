import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/auth/domain/entities/auth_user.dart';
import 'package:zapas/features/auth/domain/usecases/auth_usecases.dart';
import 'package:zapas/features/cart/domain/usecases/clear_cart_usecase.dart';
import 'package:zapas/features/favorites/domain/usecases/sync_favorites_usecase.dart';

enum AuthStatus { unauthenticated, loading, authenticated, guest }

enum AuthFormMode { signIn, register }

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => const [];
}

class AuthModeChanged extends AuthEvent {
  const AuthModeChanged(this.mode);
  final AuthFormMode mode;

  @override
  List<Object?> get props => [mode];
}

class AuthSignInRequested extends AuthEvent {
  const AuthSignInRequested({required this.email, required this.password});
  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

class AuthRegisterRequested extends AuthEvent {
  const AuthRegisterRequested({
    required this.name,
    required this.email,
    required this.password,
  });
  final String name;
  final String email;
  final String password;

  @override
  List<Object?> get props => [name, email, password];
}

class AuthOAuthRequested extends AuthEvent {
  const AuthOAuthRequested(this.provider);
  final String provider;

  @override
  List<Object?> get props => [provider];
}

class AuthGuestRequested extends AuthEvent {
  const AuthGuestRequested();
}

class AuthSignOutRequested extends AuthEvent {
  const AuthSignOutRequested();
}

class AuthResetPasswordRequested extends AuthEvent {
  const AuthResetPasswordRequested(this.email);
  final String email;

  @override
  List<Object?> get props => [email];
}

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.unauthenticated,
    this.mode = AuthFormMode.signIn,
    this.user = AuthUser.demo,
    this.errorMessage,
  });

  final AuthStatus status;
  final AuthFormMode mode;
  final AuthUser user;
  final String? errorMessage;

  AuthState copyWith({
    AuthStatus? status,
    AuthFormMode? mode,
    AuthUser? user,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      mode: mode ?? this.mode,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, mode, user, errorMessage];
}

@lazySingleton
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(
    this._signIn,
    this._register,
    this._oauthSignIn,
    this._guestSignIn,
    this._signOut,
    this._resetPassword,
    this._syncCart,
    this._syncFavorites,
  ) : super(const AuthState()) {
    on<AuthModeChanged>(_onModeChanged);
    on<AuthSignInRequested>(_onSignIn);
    on<AuthRegisterRequested>(_onRegister);
    on<AuthOAuthRequested>(_onOAuth);
    on<AuthGuestRequested>(_onGuest);
    on<AuthSignOutRequested>(_onSignOut);
    on<AuthResetPasswordRequested>(_onResetPassword);
  }

  final SignInUseCase _signIn;
  final RegisterUseCase _register;
  final OAuthSignInUseCase _oauthSignIn;
  final GuestSignInUseCase _guestSignIn;
  final SignOutUseCase _signOut;
  final ResetPasswordUseCase _resetPassword;
  final SyncCartUseCase _syncCart;
  final SyncFavoritesUseCase _syncFavorites;

  void _onModeChanged(AuthModeChanged event, Emitter<AuthState> emit) {
    emit(state.copyWith(mode: event.mode));
  }

  Future<void> _onSignIn(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _signIn(
      SignInParams(email: event.email, password: event.password),
    );
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          errorMessage: failure.message,
        ),
      ),
      (user) async {
        await _syncCart(const NoParams());
        await _syncFavorites(const NoParams());
        emit(state.copyWith(status: AuthStatus.authenticated, user: user));
      },
    );
  }

  Future<void> _onRegister(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _register(
      RegisterParams(
        name: event.name,
        email: event.email,
        password: event.password,
      ),
    );
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          errorMessage: failure.message,
        ),
      ),
      (user) async {
        await _syncCart(const NoParams());
        await _syncFavorites(const NoParams());
        emit(state.copyWith(status: AuthStatus.authenticated, user: user));
      },
    );
  }

  Future<void> _onOAuth(
    AuthOAuthRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _oauthSignIn(event.provider);
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          errorMessage: failure.message,
        ),
      ),
      (user) async {
        await _syncCart(const NoParams());
        await _syncFavorites(const NoParams());
        emit(state.copyWith(status: AuthStatus.authenticated, user: user));
      },
    );
  }

  Future<void> _onGuest(
    AuthGuestRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await _guestSignIn(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (user) => emit(state.copyWith(status: AuthStatus.guest, user: user)),
    );
  }

  Future<void> _onSignOut(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _signOut(const NoParams());
    emit(state.copyWith(status: AuthStatus.unauthenticated));
  }

  Future<void> _onResetPassword(
    AuthResetPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _resetPassword(event.email);
  }
}
