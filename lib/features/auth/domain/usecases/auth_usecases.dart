import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/auth/domain/entities/auth_user.dart';
import 'package:zapas/features/auth/domain/repositories/auth_repository.dart';

class SignInParams extends Equatable {
  const SignInParams({required this.email, required this.password});

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

@lazySingleton
class SignInUseCase extends UseCase<AuthUser, SignInParams> {
  SignInUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, AuthUser>> call(SignInParams params) {
    return _repository.signIn(email: params.email, password: params.password);
  }
}

class RegisterParams extends Equatable {
  const RegisterParams({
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

@lazySingleton
class RegisterUseCase extends UseCase<AuthUser, RegisterParams> {
  RegisterUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, AuthUser>> call(RegisterParams params) {
    return _repository.register(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

@lazySingleton
class OAuthSignInUseCase extends UseCase<AuthUser, String> {
  OAuthSignInUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, AuthUser>> call(String provider) {
    return _repository.signInWithOAuth(provider);
  }
}

@lazySingleton
class GuestSignInUseCase extends UseCase<AuthUser, NoParams> {
  GuestSignInUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, AuthUser>> call(NoParams params) {
    return _repository.enterAsGuest();
  }
}

@lazySingleton
class SignOutUseCase extends UseCase<Unit, NoParams> {
  SignOutUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return _repository.signOut();
  }
}

@lazySingleton
class ResetPasswordUseCase extends UseCase<Unit, String> {
  ResetPasswordUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String email) {
    return _repository.sendPasswordReset(email);
  }
}
