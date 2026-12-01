import 'package:zapas/features/catalog/domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.brandId,
    required super.price,
    required super.category,
    required super.rating,
    required super.reviewCount,
    required super.colorwayIds,
    required super.description,
    required super.outOfStockSizes,
    super.oldPrice,
    super.imageUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      brandId: json['brandId'] as String,
      price: (json['price'] as num).toDouble(),
      oldPrice: (json['oldPrice'] as num?)?.toDouble(),
      category: json['category'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      colorwayIds: List<String>.from(json['colorwayIds'] as List),
      description: json['description'] as String,
      outOfStockSizes: List<int>.from(json['outOfStockSizes'] as List),
      imageUrl: json['imageUrl'] as String?,
    );
  }
}
