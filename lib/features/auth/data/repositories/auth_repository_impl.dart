import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/auth/domain/entities/auth_user.dart';
import 'package:zapas/features/auth/domain/repositories/auth_repository.dart';

abstract class AuthLocalDataSource {
  Future<AuthUser> signIn(String email, String password);
  Future<AuthUser> register(String name, String email, String password);
  Future<AuthUser> signInWithOAuth(String provider);
  Future<AuthUser> enterAsGuest();
  Future<void> signOut();
  Future<void> sendPasswordReset(String email);
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthUser _currentUser = AuthUser.demo;

  @override
  Future<AuthUser> signIn(String email, String password) async {
    _currentUser = AuthUser(
      name: _currentUser.name,
      email: email.trim().isEmpty ? AuthUser.demo.email : email.trim(),
      isGuest: false,
    );
    return _currentUser;
  }

  @override
  Future<AuthUser> register(String name, String email, String password) async {
    _currentUser = AuthUser(
      name: name.trim().isEmpty ? AuthUser.demo.name : name.trim(),
      email: email.trim().isEmpty ? AuthUser.demo.email : email.trim(),
      isGuest: false,
    );
    return _currentUser;
  }

  @override
  Future<AuthUser> signInWithOAuth(String provider) async {
    _currentUser = AuthUser.demo;
    return _currentUser;
  }

  @override
  Future<AuthUser> enterAsGuest() async {
    _currentUser = const AuthUser(
      name: 'Michael Dev',
      email: 'michaeldev@gmail.com',
      isGuest: true,
    );
    return _currentUser;
  }

  @override
  Future<void> signOut() async {}

  @override
  Future<void> sendPasswordReset(String email) async {}
}

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._localDataSource);

  final AuthLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, AuthUser>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _localDataSource.signIn(email, password);
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthUser>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final user = await _localDataSource.register(name, email, password);
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthUser>> signInWithOAuth(String provider) async {
    try {
      final user = await _localDataSource.signInWithOAuth(provider);
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthUser>> enterAsGuest() async {
    try {
      final user = await _localDataSource.enterAsGuest();
      return Right(user);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await _localDataSource.signOut();
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> sendPasswordReset(String email) async {
    try {
      await _localDataSource.sendPasswordReset(email);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
