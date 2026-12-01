import 'package:dartz/dartz.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/account/domain/entities/account_entities.dart';

abstract class AccountRepository {
  Future<Either<Failure, AccountData>> getAccountData();

  Future<Either<Failure, AccountData>> updateProfile(UserProfile profile);

  Future<Either<Failure, AccountData>> addAddress({
    required String label,
    required String street,
    required String apt,
    required String district,
    required bool makeDefault,
  });

  Future<Either<Failure, AccountData>> setDefaultAddress(String addressId);

  Future<Either<Failure, AccountData>> addPaymentMethod({
    required String last4,
    required String expiry,
  });

  Future<Either<Failure, AccountData>> setDefaultPaymentMethod(
    String paymentMethodId,
  );
}
