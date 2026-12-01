import 'package:dartz/dartz.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthUser>> signIn({
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthUser>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthUser>> signInWithOAuth(String provider);

  Future<Either<Failure, AuthUser>> enterAsGuest();

  Future<Either<Failure, Unit>> signOut();

  Future<Either<Failure, Unit>> sendPasswordReset(String email);
}
