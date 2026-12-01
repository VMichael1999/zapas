import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/account/domain/entities/account_entities.dart';
import 'package:zapas/features/account/domain/repositories/account_repository.dart';

abstract class AccountLocalDataSource {
  Future<AccountData> getAccountData();
  Future<AccountData> updateProfile(UserProfile profile);
  Future<AccountData> addAddress({
    required String label,
    required String street,
    required String apt,
    required String district,
    required bool makeDefault,
  });
  Future<AccountData> setDefaultAddress(String addressId);
  Future<AccountData> addPaymentMethod({
    required String last4,
    required String expiry,
  });
  Future<AccountData> setDefaultPaymentMethod(String paymentMethodId);
}

@LazySingleton(as: AccountLocalDataSource)
class AccountLocalDataSourceImpl implements AccountLocalDataSource {
  UserProfile _profile = const UserProfile(
    name: 'Michael Dev',
    email: 'michaeldev@gmail.com',
    phone: '+51 987 654 321',
    shoeSizeEu: 42,
    footWidth: 'Estándar',
  );

  final List<ShippingAddress> _addresses = [
    const ShippingAddress(
      id: 'casa',
      label: 'Casa',
      detail: 'Av. Pardo 1240, dpto 502 · Miraflores',
      iconKey: 'pin',
    ),
    const ShippingAddress(
      id: 'ofi',
      label: 'Oficina',
      detail: 'Calle Las Begonias 415, piso 9 · San Isidro',
      iconKey: 'box',
    ),
  ];

  String _defaultAddressId = 'casa';

  final List<PaymentMethod> _paymentMethods = [
    const PaymentMethod(
      id: 'visa',
      title: 'Visa ·· 4417',
      subtitle: 'Vence 08/29',
      iconKey: 'card',
    ),
    const PaymentMethod(
      id: 'mc',
      title: 'Mastercard ·· 9032',
      subtitle: 'Vence 02/28',
      iconKey: 'card',
    ),
    const PaymentMethod(
      id: 'apple',
      title: 'Apple Pay',
      subtitle: 'Toca y paga',
      iconKey: 'apple',
    ),
  ];

  String _defaultPaymentMethodId = 'visa';

  final List<Coupon> _coupons = const [
    Coupon(
      code: 'VERANO10',
      discountLabel: '10%',
      title: 'En toda la tienda',
      subtitle: 'Vence el 30 de noviembre',
      isActive: true,
    ),
    Coupon(
      code: 'ENVIOCERO',
      discountLabel: 'Envío',
      title: 'Envío estándar gratis',
      subtitle: 'Desde \$120 de compra',
      isActive: true,
    ),
    Coupon(
      code: 'PRIMERA15',
      discountLabel: '15%',
      title: 'Tu primera compra',
      subtitle: 'Ya usado el 12 de noviembre',
      isActive: false,
    ),
  ];

  AccountData _snapshot() => AccountData(
        profile: _profile,
        addresses: List.unmodifiable(_addresses),
        defaultAddressId: _defaultAddressId,
        paymentMethods: List.unmodifiable(_paymentMethods),
        defaultPaymentMethodId: _defaultPaymentMethodId,
        coupons: _coupons,
      );

  @override
  Future<AccountData> getAccountData() async => _snapshot();

  @override
  Future<AccountData> updateProfile(UserProfile profile) async {
    _profile = profile;
    return _snapshot();
  }

  @override
  Future<AccountData> addAddress({
    required String label,
    required String street,
    required String apt,
    required String district,
    required bool makeDefault,
  }) async {
    final id = 'dir_${_addresses.length + 1}';
    final aptPart = apt.trim().isNotEmpty ? ', dpto ${apt.trim()}' : '';
    final detail = '${street.trim()}$aptPart · ${district.trim()}';
    _addresses.add(
      ShippingAddress(
        id: id,
        label: label.trim().isEmpty ? 'Dirección' : label.trim(),
        detail: detail,
        iconKey: 'pin',
      ),
    );
    if (makeDefault) {
      _defaultAddressId = id;
    }
    return _snapshot();
  }

  @override
  Future<AccountData> setDefaultAddress(String addressId) async {
    _defaultAddressId = addressId;
    return _snapshot();
  }

  @override
  Future<AccountData> addPaymentMethod({
    required String last4,
    required String expiry,
  }) async {
    final id = 'card_${_paymentMethods.length + 1}';
    _paymentMethods.add(
      PaymentMethod(
        id: id,
        title: 'Visa ·· $last4',
        subtitle: 'Vence ${expiry.trim()}',
        iconKey: 'card',
      ),
    );
    _defaultPaymentMethodId = id;
    return _snapshot();
  }

  @override
  Future<AccountData> setDefaultPaymentMethod(String paymentMethodId) async {
    _defaultPaymentMethodId = paymentMethodId;
    return _snapshot();
  }
}

@LazySingleton(as: AccountRepository)
class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl(this._localDataSource);

  final AccountLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, AccountData>> getAccountData() async {
    try {
      return Right(await _localDataSource.getAccountData());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AccountData>> updateProfile(
    UserProfile profile,
  ) async {
    try {
      return Right(await _localDataSource.updateProfile(profile));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AccountData>> addAddress({
    required String label,
    required String street,
    required String apt,
    required String district,
    required bool makeDefault,
  }) async {
    try {
      return Right(
        await _localDataSource.addAddress(
          label: label,
          street: street,
          apt: apt,
          district: district,
          makeDefault: makeDefault,
        ),
      );
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AccountData>> setDefaultAddress(
    String addressId,
  ) async {
    try {
      return Right(await _localDataSource.setDefaultAddress(addressId));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AccountData>> addPaymentMethod({
    required String last4,
    required String expiry,
  }) async {
    try {
      return Right(
        await _localDataSource.addPaymentMethod(last4: last4, expiry: expiry),
      );
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AccountData>> setDefaultPaymentMethod(
    String paymentMethodId,
  ) async {
    try {
      return Right(
        await _localDataSource.setDefaultPaymentMethod(paymentMethodId),
      );
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
