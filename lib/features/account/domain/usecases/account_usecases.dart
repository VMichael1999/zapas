import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/account/domain/entities/account_entities.dart';
import 'package:zapas/features/account/domain/repositories/account_repository.dart';

@lazySingleton
class GetAccountDataUseCase extends UseCase<AccountData, NoParams> {
  GetAccountDataUseCase(this._repository);

  final AccountRepository _repository;

  @override
  Future<Either<Failure, AccountData>> call(NoParams params) {
    return _repository.getAccountData();
  }
}

@lazySingleton
class UpdateProfileUseCase extends UseCase<AccountData, UserProfile> {
  UpdateProfileUseCase(this._repository);

  final AccountRepository _repository;

  @override
  Future<Either<Failure, AccountData>> call(UserProfile profile) {
    return _repository.updateProfile(profile);
  }
}

class AddAddressParams extends Equatable {
  const AddAddressParams({
    required this.label,
    required this.street,
    required this.apt,
    required this.district,
    required this.makeDefault,
  });

  final String label;
  final String street;
  final String apt;
  final String district;
  final bool makeDefault;

  @override
  List<Object?> get props => [label, street, apt, district, makeDefault];
}

@lazySingleton
class AddAddressUseCase extends UseCase<AccountData, AddAddressParams> {
  AddAddressUseCase(this._repository);

  final AccountRepository _repository;

  @override
  Future<Either<Failure, AccountData>> call(AddAddressParams params) {
    return _repository.addAddress(
      label: params.label,
      street: params.street,
      apt: params.apt,
      district: params.district,
      makeDefault: params.makeDefault,
    );
  }
}

@lazySingleton
class SetDefaultAddressUseCase extends UseCase<AccountData, String> {
  SetDefaultAddressUseCase(this._repository);

  final AccountRepository _repository;

  @override
  Future<Either<Failure, AccountData>> call(String addressId) {
    return _repository.setDefaultAddress(addressId);
  }
}

class AddPaymentMethodParams extends Equatable {
  const AddPaymentMethodParams({
    required this.last4,
    required this.expiry,
  });

  final String last4;
  final String expiry;

  @override
  List<Object?> get props => [last4, expiry];
}

@lazySingleton
class AddPaymentMethodUseCase
    extends UseCase<AccountData, AddPaymentMethodParams> {
  AddPaymentMethodUseCase(this._repository);

  final AccountRepository _repository;

  @override
  Future<Either<Failure, AccountData>> call(AddPaymentMethodParams params) {
    return _repository.addPaymentMethod(
      last4: params.last4,
      expiry: params.expiry,
    );
  }
}

@lazySingleton
class SetDefaultPaymentMethodUseCase extends UseCase<AccountData, String> {
  SetDefaultPaymentMethodUseCase(this._repository);

  final AccountRepository _repository;

  @override
  Future<Either<Failure, AccountData>> call(String paymentMethodId) {
    return _repository.setDefaultPaymentMethod(paymentMethodId);
  }
}
