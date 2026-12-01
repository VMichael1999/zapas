import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.shoeSizeEu,
    required this.footWidth,
  });

  final String name;
  final String email;
  final String phone;
  final int shoeSizeEu;
  final String footWidth;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty
        ? name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase()
        : 'MD';
  }

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    int? shoeSizeEu,
    String? footWidth,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      shoeSizeEu: shoeSizeEu ?? this.shoeSizeEu,
      footWidth: footWidth ?? this.footWidth,
    );
  }

  @override
  List<Object?> get props => [name, email, phone, shoeSizeEu, footWidth];
}

class ShippingAddress extends Equatable {
  const ShippingAddress({
    required this.id,
    required this.label,
    required this.detail,
    required this.iconKey,
  });

  final String id;
  final String label;
  final String detail;
  final String iconKey;

  String get district {
    final parts = detail.split(' · ');
    return parts.length > 1 ? parts.last : detail;
  }

  @override
  List<Object?> get props => [id, label, detail, iconKey];
}

class PaymentMethod extends Equatable {
  const PaymentMethod({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconKey,
  });

  final String id;
  final String title;
  final String subtitle;
  final String iconKey;

  @override
  List<Object?> get props => [id, title, subtitle, iconKey];
}

class Coupon extends Equatable {
  const Coupon({
    required this.code,
    required this.discountLabel,
    required this.title,
    required this.subtitle,
    required this.isActive,
  });

  final String code;
  final String discountLabel;
  final String title;
  final String subtitle;
  final bool isActive;

  @override
  List<Object?> get props => [code, discountLabel, title, subtitle, isActive];
}

class AccountData extends Equatable {
  const AccountData({
    required this.profile,
    required this.addresses,
    required this.defaultAddressId,
    required this.paymentMethods,
    required this.defaultPaymentMethodId,
    required this.coupons,
  });

  final UserProfile profile;
  final List<ShippingAddress> addresses;
  final String defaultAddressId;
  final List<PaymentMethod> paymentMethods;
  final String defaultPaymentMethodId;
  final List<Coupon> coupons;

  int get activeCouponsCount => coupons.where((c) => c.isActive).length;

  ShippingAddress get defaultAddress => addresses.firstWhere(
        (a) => a.id == defaultAddressId,
        orElse: () => addresses.first,
      );

  PaymentMethod get defaultPaymentMethod => paymentMethods.firstWhere(
        (p) => p.id == defaultPaymentMethodId,
        orElse: () => paymentMethods.first,
      );

  @override
  List<Object?> get props => [
        profile,
        addresses,
        defaultAddressId,
        paymentMethods,
        defaultPaymentMethodId,
        coupons,
      ];
}
