import 'package:equatable/equatable.dart';

class ShippingOption extends Equatable {
  const ShippingOption({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.cost,
    required this.qualifiesForFreeOverThreshold,
  });

  final String id;
  final String name;
  final String subtitle;
  final double cost;
  final bool qualifiesForFreeOverThreshold;

  @override
  List<Object?> get props => [
        id,
        name,
        subtitle,
        cost,
        qualifiesForFreeOverThreshold,
      ];
}
