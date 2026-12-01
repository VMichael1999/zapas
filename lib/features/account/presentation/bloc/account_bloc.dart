import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/account/domain/entities/account_entities.dart';
import 'package:zapas/features/account/domain/usecases/account_usecases.dart';

sealed class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object?> get props => const [];
}

class AccountLoaded extends AccountEvent {
  const AccountLoaded();
}

class AccountProfileSaved extends AccountEvent {
  const AccountProfileSaved(this.profile);
  final UserProfile profile;

  @override
  List<Object?> get props => [profile];
}

class AccountAddressAdded extends AccountEvent {
  const AccountAddressAdded({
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

class AccountDefaultAddressChanged extends AccountEvent {
  const AccountDefaultAddressChanged(this.addressId);
  final String addressId;

  @override
  List<Object?> get props => [addressId];
}

class AccountPaymentMethodAdded extends AccountEvent {
  const AccountPaymentMethodAdded({
    required this.last4,
    required this.expiry,
  });

  final String last4;
  final String expiry;

  @override
  List<Object?> get props => [last4, expiry];
}

class AccountDefaultPaymentChanged extends AccountEvent {
  const AccountDefaultPaymentChanged(this.paymentMethodId);
  final String paymentMethodId;

  @override
  List<Object?> get props => [paymentMethodId];
}

class AccountState extends Equatable {
  const AccountState({
    this.data,
    this.errorMessage,
  });

  final AccountData? data;
  final String? errorMessage;

  AccountState copyWith({
    AccountData? data,
    String? errorMessage,
  }) {
    return AccountState(
      data: data ?? this.data,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [data, errorMessage];
}

@lazySingleton
class AccountBloc extends Bloc<AccountEvent, AccountState> {
  AccountBloc(
    this._getAccountData,
    this._updateProfile,
    this._addAddress,
    this._setDefaultAddress,
    this._addPaymentMethod,
    this._setDefaultPaymentMethod,
  ) : super(const AccountState()) {
    on<AccountLoaded>(_onLoaded);
    on<AccountProfileSaved>(_onProfileSaved);
    on<AccountAddressAdded>(_onAddressAdded);
    on<AccountDefaultAddressChanged>(_onDefaultAddressChanged);
    on<AccountPaymentMethodAdded>(_onPaymentMethodAdded);
    on<AccountDefaultPaymentChanged>(_onDefaultPaymentChanged);
  }

  final GetAccountDataUseCase _getAccountData;
  final UpdateProfileUseCase _updateProfile;
  final AddAddressUseCase _addAddress;
  final SetDefaultAddressUseCase _setDefaultAddress;
  final AddPaymentMethodUseCase _addPaymentMethod;
  final SetDefaultPaymentMethodUseCase _setDefaultPaymentMethod;

  Future<void> _onLoaded(
    AccountLoaded event,
    Emitter<AccountState> emit,
  ) async {
    final result = await _getAccountData(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (data) => emit(state.copyWith(data: data)),
    );
  }

  Future<void> _onProfileSaved(
    AccountProfileSaved event,
    Emitter<AccountState> emit,
  ) async {
    final result = await _updateProfile(event.profile);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (data) => emit(state.copyWith(data: data)),
    );
  }

  Future<void> _onAddressAdded(
    AccountAddressAdded event,
    Emitter<AccountState> emit,
  ) async {
    final result = await _addAddress(
      AddAddressParams(
        label: event.label,
        street: event.street,
        apt: event.apt,
        district: event.district,
        makeDefault: event.makeDefault,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (data) => emit(state.copyWith(data: data)),
    );
  }

  Future<void> _onDefaultAddressChanged(
    AccountDefaultAddressChanged event,
    Emitter<AccountState> emit,
  ) async {
    final result = await _setDefaultAddress(event.addressId);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (data) => emit(state.copyWith(data: data)),
    );
  }

  Future<void> _onPaymentMethodAdded(
    AccountPaymentMethodAdded event,
    Emitter<AccountState> emit,
  ) async {
    final result = await _addPaymentMethod(
      AddPaymentMethodParams(last4: event.last4, expiry: event.expiry),
    );
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (data) => emit(state.copyWith(data: data)),
    );
  }

  Future<void> _onDefaultPaymentChanged(
    AccountDefaultPaymentChanged event,
    Emitter<AccountState> emit,
  ) async {
    final result = await _setDefaultPaymentMethod(event.paymentMethodId);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (data) => emit(state.copyWith(data: data)),
    );
  }
}
