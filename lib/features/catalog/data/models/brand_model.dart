import 'package:zapas/features/catalog/domain/entities/brand.dart';

class BrandModel extends Brand {
  const BrandModel({
    required super.id,
    required super.name,
    super.badgeInitial,
    super.isAll,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      id: json['id'] as String,
      name: json['name'] as String,
      badgeInitial: json['badgeInitial'] as String?,
      isAll: json['isAll'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'badgeInitial': badgeInitial,
        'isAll': isAll,
      };
}
